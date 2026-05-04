-- [[
-- NAME: ZombieSprinterAI
-- REVISION: 3.0
-- DATE: 2026-05-04
-- AUTHOR: Gaming4Snacks / SnacksDad (Fixes by Claude)
-- PROJECT: Skatepocalypse
-- TYPE: Sprinter — Fast, glides, scans for IsHuman tag
-- STATS: 50 HP, Speed 30, Damage 2
--
-- 3.0 CHANGES (cap centralization + critical bug fix):
--   - REMOVED local MAX_INFECTED constant
--   - REMOVED local isUnderZombieCAP() function
--   - REMOVED local pre-check before SpawnInfectedClone
--     (ZombieUtils.SpawnInfectedClone now handles the global cap and the
--      infection chance roll internally — single source of truth)
--   - Added "Sprinter" type name to SpawnInfectedClone call so it rolls
--     against SpawnerConfig.INFECTION_CHANCE.Sprinter (set to 0.30 — fast
--     killer with occasional propagation, 70% of kills are clean kills)
--
--   - CRITICAL FIX: 2.9 had isUnderZombieCAP defined AFTER damage()
--     declared it as a local, but damage() was registered to Touched
--     before isUnderZombieCAP existed. Result: every infection attempt
--     threw "attempt to call a nil value" at line 251 in test logs.
--     Removing the function entirely (since cap moved to ZombieUtils)
--     fixes the bug as a free side effect.
--
-- ALL OTHER LOGIC PRESERVED:
--   - 25 stud sight range
--   - WalkSpeed 30 (fastest zombie type)
--   - Player priority over NPCs
--   - Random walk when no target
--   - Obstacle jump/wiggle behavior
--   - Arm-extended infection animation
--   - Stepped-loop running animation with footstep sound
-- ]]

local ZombieUtils = require(game:GetService("ServerScriptService"):WaitForChild("ZombieUtils"))
local RunService  = game:GetService("RunService")

local npc         = script.Parent
local torso       = npc:WaitForChild("Torso", 10)
local head        = npc:WaitForChild("Head", 10)
local npchumanoid = npc:FindFirstChildOfClass("Humanoid")

-- SoundService is always accessible — use it directly for cloned scripts
local zombieSounds = game:GetService("SoundService"):FindFirstChild("ZombieSounds")
if not zombieSounds then
	warn(npc.Name .. ": ZombieSounds folder missing from SoundService!")
	return
end

-- Parts check
if not torso or not head or not npchumanoid then
	warn(npc.Name .. " missing parts — torso:" .. tostring(torso~=nil) .. " head:" .. tostring(head~=nil) .. " hum:" .. tostring(npchumanoid~=nil))
	return
end

-- ============================================================
-- STATS
-- ============================================================
npchumanoid.MaxHealth = 50
npchumanoid.Health    = 50
local sight           = 25
local walkSpeed       = 30
local attackDamage    = 2
local candmg          = true
local isAttacking     = false
local canrandomwalk   = true
local currentTarget   = nil

-- Track already-infected victims to prevent double infection
local infectedVictims = {}

torso.BrickColor = BrickColor.new("Cyan")

local sine = math.random(1, 100)

-- ============================================================
-- SOUND
-- ============================================================
local footstep = zombieSounds:WaitForChild("Running"):Clone()
footstep.Name   = "footstep"
footstep.Parent = head
footstep.Volume = 0
footstep:Play()

-- ============================================================
-- MOTOR6D RIGGING
-- ============================================================
local neck         = torso:FindFirstChild("Neck")
local leftshoulder = torso:FindFirstChild("Left Shoulder")
local rightshoulder= torso:FindFirstChild("Right Shoulder")
local lefthip      = torso:FindFirstChild("Left Hip")
local righthip     = torso:FindFirstChild("Right Hip")

if neck          then neck.C1          = CFrame.new(0,0,0) end
if leftshoulder  then leftshoulder.C1  = CFrame.new(0,0,0) end
if rightshoulder then rightshoulder.C1 = CFrame.new(0,0,0) end
if lefthip       then lefthip.C1       = CFrame.new(0,0,0) end
if righthip      then righthip.C1      = CFrame.new(0,0,0) end

local root
local hrp = npc:FindFirstChild("HumanoidRootPart")
if hrp then
	root = hrp:FindFirstChild("RootJoint") or hrp:FindFirstChild("Root Hip")
	if root then root.C1 = CFrame.new(0,0,0) end
else
	npchumanoid.Health = 0
	return
end

-- ============================================================
-- TARGETING — only searches workspace.NPC and Players
-- (not workspace:GetDescendants() — that was scanning thousands of instances)
-- ============================================================
local function findNearestTarget()
	local closestDist = sight
	local newTarget   = nil

	-- Check players first
	for _, p in ipairs(game.Players:GetPlayers()) do
		local char = p.Character
		if char and char.Parent and not char:FindFirstChild("Zombie AI") then
			local h    = char:FindFirstChildOfClass("Humanoid")
			local hd   = char:FindFirstChild("Head")
			if h and hd and h.Health > 0 then
				local dist = (hd.Position - head.Position).Magnitude
				if dist < closestDist then
					closestDist = dist
					newTarget   = char
				end
			end
		end
	end

	-- Check NPC folder
	local npcFolder = workspace:FindFirstChild("NPC")
	if npcFolder then
		for _, v in ipairs(npcFolder:GetDescendants()) do
			if v:IsA("Model") and v:FindFirstChild("IsHuman")
				and not v:FindFirstChild("Zombie AI") then
				local h  = v:FindFirstChildOfClass("Humanoid")
				local hd = v:FindFirstChild("Head")
				if h and hd and h.Health > 0 then
					local dist = (hd.Position - head.Position).Magnitude
					if dist < closestDist then
						closestDist = dist
						newTarget   = v
					end
				end
			end
		end
	end

	return newTarget
end

-- ============================================================
-- CHASE LOOP
-- ============================================================
local function chase()
	while npc.Parent ~= nil and npchumanoid.Health > 0 do
		task.wait(0.1)
		if isAttacking then
			npchumanoid:MoveTo(torso.Position)
			continue
		end

		local found = findNearestTarget()
		if found then
			currentTarget   = found
			canrandomwalk   = false
			npchumanoid.WalkSpeed = walkSpeed

			local targetHead = found:FindFirstChild("Head")
			if targetHead then
				local offset = Vector3.new(math.random(-3,3), 0, math.random(-3,3))
				npchumanoid:MoveTo(targetHead.Position + offset, targetHead)

				local obstacle = ZombieUtils.CheckObstacles(npc, torso, npchumanoid)
				if obstacle == "jump" then
					npchumanoid.Jump = true
				elseif obstacle == "wiggle" then
					local forward = torso.CFrame.LookVector
					npchumanoid:MoveTo(torso.Position - (forward * 5))
					task.wait(0.2)
					local side = math.random(1,2) == 1
						and torso.CFrame.RightVector or -torso.CFrame.RightVector
					npchumanoid:MoveTo(torso.Position + (side * 10))
					npchumanoid.Jump = true
					task.wait(0.4)
				end
			end
		else
			currentTarget = nil
			canrandomwalk = true
		end
	end
end

-- ============================================================
-- RANDOM WALK
-- ============================================================
local function walkRandomly()
	while npc.Parent ~= nil and npchumanoid.Health > 0 do
		task.wait(math.random(2, 4))
		if canrandomwalk and not currentTarget and not isAttacking then
			npchumanoid.WalkSpeed = 12
			npchumanoid:MoveTo(torso.Position + Vector3.new(
				math.random(-60, 60), 0, math.random(-60, 60)))
		end
	end
end

-- ============================================================
-- DAMAGE / INFECTION
-- ============================================================
local function damage(part)
	if not part or not part.Parent or not candmg or isAttacking
		or npchumanoid.Health <= 0 then return end

	local victim    = part.Parent
	local victimHum = victim:FindFirstChildOfClass("Humanoid")

	-- IsZombie tag is set IMMEDIATELY when a clone spawns (before Zombie AI script enables)
	-- This prevents the 0.3s replication window race condition
	if not victimHum or victim:FindFirstChild("Zombie AI")
		or victim:FindFirstChild("IsZombie")
		or victimHum.Health <= 0 then return end

	print("[SPRINTER] Touching:", victim.Name, "HP:", victimHum.Health, "AttackDmg:", attackDamage)

	if victimHum.Health <= attackDamage then
		-- Prevent double infection of same victim
		if infectedVictims[victim] then
			return
		end
		infectedVictims[victim] = true

		isAttacking = true

		local bS = zombieSounds.Bite:Clone()
		bS.Parent = head; bS:Play()
		game.Debris:AddItem(bS, 2)

		if victim:FindFirstChild("IsHuman") then
			victim.IsHuman:Destroy()
		end

		victimHum.WalkSpeed = 0
		victimHum.JumpPower = 0

		-- Clone victim BEFORE weld animation so parts are intact
		victim.Archivable = true
		local earlyClone = victim:Clone()

		-- Arm weld animation on ORIGINAL (clone is already saved)
		local vTorso = victim:FindFirstChild("Torso")
		local rw, lw
		if vTorso then
			if victim:FindFirstChild("Right Arm") then
				rw = Instance.new("Weld", vTorso)
				rw.Part0, rw.Part1, rw.C0 = vTorso, victim["Right Arm"], CFrame.new(1.5,0,0)
			end
			if victim:FindFirstChild("Left Arm") then
				lw = Instance.new("Weld", vTorso)
				lw.Part0, lw.Part1, lw.C0 = vTorso, victim["Left Arm"], CFrame.new(-1.5,0,0)
			end
			for i = 0, 1, 0.02 do
				if rw then rw.C0 = rw.C0:lerp(CFrame.new(1.64, 0.2, 0, 0.94, -0.34, 0, 0.34, 0.94, 0, 0, 0, 1), i) end
				if lw then lw.C0 = lw.C0:lerp(CFrame.new(-1.98, 0.59, 0, 0.34, 0.94, 0, -0.94, 0.34, 0, 0, 0, 1), i) end
				RunService.Heartbeat:Wait()
			end
		end
		task.wait(0.5)

		-- ============================================================
		-- SPAWN INFECTED CLONE (3.0: cap & chance handled by ZombieUtils)
		-- The "Sprinter" type name triggers the 0.30 infection chance —
		-- only ~30% of Sprinter kills produce clones, the rest are clean
		-- kills. Keeps Sprinter feeling like swarm-that-kills not virus.
		-- Global cap is enforced inside SpawnInfectedClone.
		-- ============================================================
		ZombieUtils.SpawnInfectedClone(earlyClone, script, "Infected Sprinter", {
			maxHealth  = 125,
			walkSpeed  = walkSpeed,
			torsoColor = BrickColor.new("Neon orange"),
		}, "Sprinter")

		local player = game.Players:GetPlayerFromCharacter(victim)
		if player then
			victimHum.Health = 0
		else
			victim:Destroy()
		end

		isAttacking = false
	else
		victimHum:TakeDamage(attackDamage)
	end
end

-- ============================================================
-- DEATH
-- ============================================================
local function death()
	candmg = false
	ZombieUtils.RagdollDeath(npc, zombieSounds, 20)
end

-- ============================================================
-- CONNECTIONS
-- ============================================================
torso.Touched:Connect(damage)
npchumanoid.Died:Connect(death)
task.spawn(walkRandomly)
task.spawn(chase)

-- ============================================================
-- ANIMATION LOOP — disconnects on death
-- ============================================================
local steppedConn
steppedConn = RunService.Stepped:Connect(function()
	if not npc or not npc.Parent or npchumanoid.Health <= 0 then
		steppedConn:Disconnect()
		return
	end

	sine = sine + 1
	local isMoving = npchumanoid.MoveDirection.Magnitude > 0.1
	footstep.Volume = isMoving and 0.5 or 0

	if not isMoving then
		if neck then neck.C0 = neck.C0:lerp(CFrame.new(0,1.2,0) * CFrame.Angles(math.sin(sine/30)/10,0,0) * CFrame.new(0,0.25,0), 0.1) end
		if root then root.C0 = root.C0:lerp(CFrame.new(0,math.cos(sine/30)/15,0) * CFrame.Angles(math.rad(-10+(2*math.sin(sine/30))),0,math.sin(sine/60)/15), 0.1) end
		if rightshoulder then rightshoulder.C0 = rightshoulder.C0:lerp(CFrame.new(1.5,0.5,0) * CFrame.Angles(math.rad(20)+math.rad(5*math.sin(sine/30)),0,math.rad(5*math.cos(sine/30)/2)) * CFrame.new(0,-0.5,0), 0.1) end
		if leftshoulder  then leftshoulder.C0  = leftshoulder.C0:lerp(CFrame.new(-1.5,0.5,0) * CFrame.Angles(math.rad(20)-math.rad(5*math.sin(sine/30)),0,-math.rad(5*math.cos(sine/30)/2)) * CFrame.new(0,-0.5,0), 0.1) end
	else
		if leftshoulder  then leftshoulder.C0  = leftshoulder.C0:lerp(CFrame.new(-1.5,0.5,0) * CFrame.Angles(math.rad(100-math.cos(sine/3)*15),0,math.rad(math.sin(sine/6)*15)) * CFrame.new(0,-0.5,0), 0.1) end
		if rightshoulder then rightshoulder.C0 = rightshoulder.C0:lerp(CFrame.new(1.5,0.5,0) * CFrame.Angles(math.rad(100-math.cos(sine/3)*15),0,math.rad(math.sin(sine/6)*15)) * CFrame.new(0,-0.5,0), 0.1) end
		if neck then neck.C0 = neck.C0:lerp(CFrame.new(0,1.2,0) * CFrame.Angles(math.rad(10+math.cos(sine/3)*8),0,0) * CFrame.new(0,0.25,0), 0.1) end
		if root then root.C0 = root.C0:lerp(CFrame.new(0,math.sin(sine/3)/7,0) * CFrame.Angles(math.rad(-20),0,math.cos(sine/6)/4), 0.1) end
		if righthip then righthip.C0 = righthip.C0:lerp(CFrame.new(0.5,-1+math.cos(sine/6)/3,-math.cos(sine/6)/3) * CFrame.Angles(math.sin(sine/6),0,0) * CFrame.new(0,-1,0), 0.1) end
		if lefthip  then lefthip.C0  = lefthip.C0:lerp(CFrame.new(-0.5,-1-math.cos(sine/6)/3,math.cos(sine/6)/3) * CFrame.Angles(-math.sin(sine/6),0,0) * CFrame.new(0,-1,0), 0.1) end
	end
end)
