-- [[
-- NAME: ZombiePatient0AI
-- REVISION: 3.0
-- DATE: 2026-05-04
-- AUTHOR: Gaming4Snacks / SnacksDad (Fixes by Claude)
-- PROJECT: Skatepocalypse
-- TYPE: Boss — Smart, sticky target lock, strong, RELENTLESS
-- STATS: 999 max HP / 250 starting HP, Speed 16, Damage 10
--
-- 3.0 CHANGES (cap centralization):
--   - REMOVED local MAX_INFECTED constant
--   - REMOVED local isUnderZombieCAP() function
--   - REMOVED local pre-check before SpawnInfectedClone
--     (ZombieUtils.SpawnInfectedClone now handles the global cap and the
--      infection chance roll internally — single source of truth)
--   - Added "Patient0" type name to SpawnInfectedClone call so it rolls
--     against SpawnerConfig.INFECTION_CHANCE.Patient0 (set to 1.00 — always
--     infects, true to character)
--
-- ALL OTHER LOGIC PRESERVED:
--   - Sticky target lock on one player until they're out of sight
--   - Sight range 999 (boss-tier scanning)
--   - Player priority over NPCs
--   - Walking animation via Stepped loop
--   - Sound system (footstep, bite, death)
--   - Obstacle jump/wiggle behavior
-- ]]

local ZombieUtils = require(game:GetService("ServerScriptService"):WaitForChild("ZombieUtils"))

local npc          = script.Parent
local torso        = npc:WaitForChild("Torso", 10)
local head         = npc:WaitForChild("Head", 10)
local hrp          = npc:WaitForChild("HumanoidRootPart", 10)
local npchumanoid  = npc:FindFirstChildOfClass("Humanoid")

-- SoundService is always accessible — use it directly for cloned scripts
local zombieSounds = game:GetService("SoundService"):FindFirstChild("ZombieSounds")
if not zombieSounds then
	warn(npc.Name .. ": ZombieSounds folder missing from SoundService!")
	return
end

-- Parts check
if not torso or not head or not npchumanoid then
	warn("PATIENT 0: Fatal — missing body parts.")
	return
end

-- ============================================================
-- STATS
-- ============================================================
npchumanoid.MaxHealth = 999
npchumanoid.Health    = 250
local sightRange      = 999
local walkSpeed       = 16
local attackDamage    = 10
local attackCooldown  = 1.0
local isAttacking     = false
local currentTarget   = nil
local candmg          = true

-- Debounce: track already-infected victims this run
local infectedVictims = {}

-- ============================================================
-- SOUND
-- ============================================================
local footstep = zombieSounds:WaitForChild("Running"):Clone()
footstep.Parent = head
footstep.Volume = 0
footstep:Play()

-- ============================================================
-- RIGGING
-- ============================================================
local neck = torso:WaitForChild("Neck")
local lS   = torso:WaitForChild("Left Shoulder")
local rS   = torso:WaitForChild("Right Shoulder")
local lH   = torso:WaitForChild("Left Hip")
local rH   = torso:WaitForChild("Right Hip")
local root = hrp:WaitForChild("RootJoint")

local function resetJoints()
	neck.C0, neck.C1 = CFrame.new(0, 1, 0),    CFrame.new(0, -0.5, 0)
	lS.C0,   lS.C1   = CFrame.new(-1, 0.5, 0), CFrame.new(0.5, 0.5, 0)
	rS.C0,   rS.C1   = CFrame.new(1, 0.5, 0),  CFrame.new(-0.5, 0.5, 0)
	lH.C0,   lH.C1   = CFrame.new(-0.5, -1, 0),CFrame.new(0, 1, 0)
	rH.C0,   rH.C1   = CFrame.new(0.5, -1, 0), CFrame.new(0, 1, 0)
	root.C0, root.C1 = CFrame.new(0, 0, 0),    CFrame.new(0, 0, 0)
end
resetJoints()

-- ============================================================
-- TARGETING — sticky lock on one player
-- ============================================================
local function findTarget()
	if not npc.Parent then return nil end

	-- Keep current target if still valid
	if currentTarget and currentTarget.Parent then
		local h = currentTarget:FindFirstChildOfClass("Humanoid")
		if h and h.Health > 0
			and not currentTarget:FindFirstChild("Zombie AI")
			and currentTarget.PrimaryPart
			and (currentTarget.PrimaryPart.Position - hrp.Position).Magnitude < sightRange
		then
			return currentTarget
		end
	end

	local closestDist = sightRange
	local best        = nil

	-- Priority 1: Players
	for _, p in ipairs(game.Players:GetPlayers()) do
		local char = p.Character
		if char and char.Parent and char:FindFirstChild("HumanoidRootPart")
			and not char:FindFirstChild("Zombie AI") then
			local h = char:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 then
				local d = (char.HumanoidRootPart.Position - hrp.Position).Magnitude
				if d < closestDist then
					closestDist = d
					best = char
				end
			end
		end
	end

	-- Priority 2: NPCs in workspace.NPC
	if not best then
		local npcFolder = workspace:FindFirstChild("NPC")
		if npcFolder then
			for _, v in ipairs(npcFolder:GetDescendants()) do
				if v:IsA("Model") and v:FindFirstChild("IsHuman")
					and not v:FindFirstChild("Zombie AI") then
					local h = v:FindFirstChildOfClass("Humanoid")
					if h and h.Health > 0 and v.PrimaryPart then
						local d = (v.PrimaryPart.Position - hrp.Position).Magnitude
						if d < closestDist then
							closestDist = d
							best = v
						end
					end
				end
			end
		end
	end

	return best
end

-- ============================================================
-- AI LOOP
-- ============================================================
local function aiLoop()
	while npc.Parent ~= nil and npchumanoid.Health > 0 do
		task.wait(0.1)
		if isAttacking then
			npchumanoid:MoveTo(torso.Position)
			continue
		end

		local target = findTarget()
		currentTarget = target

		if target and target.PrimaryPart then
			npchumanoid.WalkSpeed = walkSpeed
			npchumanoid:MoveTo(target.PrimaryPart.Position)

			-- Modern raycast obstacle check
			local obstacle = ZombieUtils.CheckObstacles(npc, torso, npchumanoid)
			if obstacle == "jump" then
				npchumanoid.Jump = true
			elseif obstacle == "wiggle" then
				local forward = torso.CFrame.LookVector
				npchumanoid:MoveTo(torso.Position - (forward * 5))
				task.wait(0.2)
				local side = math.random(1,2) == 1 and torso.CFrame.RightVector or -torso.CFrame.RightVector
				npchumanoid:MoveTo(torso.Position + (side * 10))
				npchumanoid.Jump = true
				task.wait(0.4)
			end
		else
			npchumanoid.WalkSpeed = 9
			if math.random(1, 10) == 1 then
				npchumanoid:MoveTo(torso.Position + Vector3.new(
					math.random(-50, 50), 0, math.random(-50, 50)))
			end
		end
	end
end

-- ============================================================
-- INFECTION / DAMAGE
-- ============================================================
local function handleTouch(hit)
	if not hit or not hit.Parent or isAttacking or not candmg
		or npchumanoid.Health <= 0 then return end

	local victim = hit.Parent
	local vHum   = victim:FindFirstChildOfClass("Humanoid")

	-- IsZombie tag is set IMMEDIATELY when a clone spawns (before Zombie AI script enables)
	-- This prevents the 0.3s replication window race condition
	if not vHum or victim:FindFirstChild("Zombie AI") or victim:FindFirstChild("IsZombie")
		or vHum.Health <= 0 then return end

	print("[PATIENT0] Touching:", victim.Name, "HP:", vHum.Health)

	if vHum.Health <= attackDamage then
		-- Prevent double infection within this script's lifetime
		if infectedVictims[victim] then
			return
		end
		infectedVictims[victim] = true

		isAttacking = true

		-- Bite sound
		local bS = zombieSounds.Bite:Clone()
		bS.Parent = head; bS:Play()
		game.Debris:AddItem(bS, 2)

		-- Freeze victim briefly
		vHum.WalkSpeed = 0
		vHum.JumpPower = 0

		-- Clone victim BEFORE weld animation — earlyClone was missing (nil victim bug)
		victim.Archivable = true
		local earlyClone = victim:Clone()

		-- Simple tilt animation for NPCs
		local vTorso = victim:FindFirstChild("Torso")
		if vTorso and not game.Players:GetPlayerFromCharacter(victim) then
			local rw = Instance.new("Weld", vTorso)
			rw.Part0, rw.Part1, rw.C0 = vTorso, victim:FindFirstChild("Right Arm"),
			CFrame.new(1.5, 0.5, 0)
			for i = 0, 1, 0.1 do
				rw.C0 = rw.C0:lerp(
					CFrame.new(1.5, 0.5, 0) * CFrame.Angles(math.rad(90), 0, 0), i)
				task.wait()
			end
		end
		task.wait(0.3)

		-- ============================================================
		-- SPAWN INFECTED CLONE (3.0: cap & chance handled by ZombieUtils)
		-- The "Patient0" type name triggers the 1.00 infection chance
		-- (always infects). ZombieUtils also enforces the global zombie cap
		-- internally — no per-script cap check needed anymore.
		-- ============================================================
		ZombieUtils.SpawnInfectedClone(earlyClone, script, "Infected Patient", {
			maxHealth  = 500,
			walkSpeed  = walkSpeed,
			torsoColor = BrickColor.new("Neon orange"),
		}, "Patient0")

		-- Kill or respawn victim
		local player = game.Players:GetPlayerFromCharacter(victim)
		if player then
			vHum.Health = 0
		else
			victim:Destroy()
		end

		currentTarget = nil
		task.wait(0.5)
	else
		vHum:TakeDamage(attackDamage)
		task.wait(attackCooldown)
	end
	isAttacking = false
end

-- ============================================================
-- DEATH
-- ============================================================
local function onDeath()
	candmg = false
	ZombieUtils.RagdollDeath(npc, zombieSounds, 20)
end

-- ============================================================
-- CONNECTIONS
-- ============================================================
torso.Touched:Connect(handleTouch)
npchumanoid.Died:Connect(onDeath)
task.spawn(aiLoop)

-- ============================================================
-- ANIMATION LOOP
-- ============================================================
local sine = math.random(1, 100)
local RunService = game:GetService("RunService")
local steppedConn

steppedConn = RunService.Stepped:Connect(function()
	if not npc or not npc.Parent or npchumanoid.Health <= 0 then
		steppedConn:Disconnect()
		return
	end

	sine = sine + 1
	local moving = npchumanoid.MoveDirection.Magnitude > 0.1
	footstep.Volume = moving and 0.5 or 0

	if moving then
		local ws = math.sin(sine / 5)
		if rH then rH.C0 = rH.C0:lerp(CFrame.new(0.5, -1, 0) * CFrame.Angles(ws * 1.5, 0, 0), 0.2) end
		if lH then lH.C0 = lH.C0:lerp(CFrame.new(-0.5, -1, 0) * CFrame.Angles(-ws * 1.5, 0, 0), 0.2) end
		if root then root.C0 = root.C0:lerp(CFrame.new(0, ws/10, 0) * CFrame.Angles(math.rad(-20), 0, 0), 0.2) end
		if rS then rS.C0 = rS.C0:lerp(CFrame.new(1, 0.5, -0.5) * CFrame.Angles(math.rad(100), 0, 0), 0.2) end
		if lS then lS.C0 = lS.C0:lerp(CFrame.new(-1, 0.5, -0.5) * CFrame.Angles(math.rad(100), 0, 0), 0.2) end
	else
		if rS then rS.C0 = rS.C0:lerp(CFrame.new(1, 0.5, 0) * CFrame.Angles(math.rad(20), 0, 0), 0.1) end
		if lS then lS.C0 = lS.C0:lerp(CFrame.new(-1, 0.5, 0) * CFrame.Angles(math.rad(20), 0, 0), 0.1) end
		if rH then rH.C0 = rH.C0:lerp(CFrame.new(0.5, -1, 0), 0.1) end
		if lH then lH.C0 = lH.C0:lerp(CFrame.new(-0.5, -1, 0), 0.1) end
		if root then root.C0 = root.C0:lerp(CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(-5), 0, 0), 0.1) end
	end
end)
