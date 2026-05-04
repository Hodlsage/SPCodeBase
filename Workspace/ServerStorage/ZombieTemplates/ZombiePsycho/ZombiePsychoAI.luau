-- [[
-- NAME: ZombiePsychoAI
-- REVISION: 3.0
-- DATE: 2026-05-04
-- AUTHOR: Gaming4Snacks / SnacksDad (Fixes by Claude)
-- PROJECT: Skatepocalypse
-- TYPE: Psycho — Crazy, pathfinds everywhere, attacks anything
-- STATS: Random 5-599 HP, Random 10-25 Speed, 10 Damage
--
-- 3.0 CHANGES (cap centralization):
--   - REMOVED local MAX_INFECTED constant (was 55)
--   - REMOVED local isUnderZombieCAP() function
--   - REMOVED local pre-check before SpawnInfectedClone
--     (ZombieUtils.SpawnInfectedClone now handles the global cap and the
--      infection chance roll internally — single source of truth)
--   - Added "Psycho" type name to SpawnInfectedClone call so it rolls
--     against SpawnerConfig.INFECTION_CHANCE.Psycho (set to 0.50 — half
--     of Psycho kills produce clones, half are clean kills)
--
-- ALL OTHER LOGIC PRESERVED:
--   - Random max HP (5-599) and random walk speed (10-25) per spawn
--   - 90 stud sight range
--   - PathfindingService chase with agent params
--   - Wide random walk (-60 to 60 stud range)
--   - Score submission via _G.SubmitSurvivalScore
--   - Heavy transformation animation (arm welds + HRP slam)
--   - Stepped-loop chaotic animation
-- ]]

local ZombieUtils        = require(game:GetService("ServerScriptService"):WaitForChild("ZombieUtils"))
local PathfindingService = game:GetService("PathfindingService")
local RunService         = game:GetService("RunService")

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
local sine    = math.random(1, 100)
local candmg  = true
npchumanoid.MaxHealth = math.random(5, 599)
npchumanoid.Health    = npchumanoid.MaxHealth
local sight       = 90
local walkSpeed   = math.random(10, 25)
local attacking   = false
local canrandomwalk = true
local walking     = false

-- Debounce: track already-infected victims this run
local infectedVictims = {}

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

npchumanoid.Running:Connect(function(spd) walking = spd > 2 end)

-- ============================================================
-- PATHFIND TO POSITION
-- ============================================================
local function pathTo(goal)
	local path = PathfindingService:CreatePath({
		AgentHeight = 5,
		AgentRadius = 2,
		AgentCanJump = true,
		Costs = {Water = 100}
	})
	path:ComputeAsync(torso.Position, goal)
	if path.Status == Enum.PathStatus.Success then
		for _, wp in ipairs(path:GetWaypoints()) do
			if not npc.Parent or npchumanoid.Health <= 0 then break end
			npchumanoid:MoveTo(wp.Position)
			local allow = 0
			while (torso.Position - wp.Position).Magnitude > 4
				and allow < 25 do
				allow = allow + 1
				task.wait()
			end
			if wp.Action == Enum.PathWaypointAction.Jump then
				npchumanoid.Jump = true
			end
		end
	else
		npchumanoid:MoveTo(goal)
	end
end

-- ============================================================
-- RANDOM WALK — psycho wanders far and wide
-- ============================================================
local function walkRandomly()
	while npc.Parent ~= nil and npchumanoid.Health > 0 do
		task.wait(math.random(3, 6))
		if not walking and canrandomwalk then
			npchumanoid.WalkSpeed = 10
			local goal = torso.Position + Vector3.new(
				math.random(-60, 60), 0, math.random(-60, 60))
			pathTo(goal)
		end
	end
end

-- ============================================================
-- CHASE — searches NPC folder and Players
-- ============================================================
local function chase()
	while npc.Parent ~= nil and npchumanoid.Health > 0 do
		task.wait(0.5)
		if walking then continue end

		local found    = nil
		local bestDist = sight

		-- Check players
		for _, p in ipairs(game.Players:GetPlayers()) do
			local char = p.Character
			if char and char.Parent and not char:FindFirstChild("Zombie AI") then
				local h  = char:FindFirstChildOfClass("Humanoid")
				local hd = char:FindFirstChild("Head")
				if h and hd and h.Health > 0 then
					local d = (hd.Position - head.Position).Magnitude
					if d < bestDist then bestDist = d; found = char end
				end
			end
		end

		-- Check NPC folder
		if not found then
			local npcFolder = workspace:FindFirstChild("NPC")
			if npcFolder then
				for _, v in ipairs(npcFolder:GetDescendants()) do
					if v:IsA("Model") and not v:FindFirstChild("Zombie AI") then
						local h  = v:FindFirstChildOfClass("Humanoid")
						local hd = v:FindFirstChild("Head")
						if h and hd and h.Health > 0 and v ~= npc then
							local d = (hd.Position - head.Position).Magnitude
							if d < bestDist then bestDist = d; found = v end
						end
					end
				end
			end
		end

		if found then
			canrandomwalk = false
			npchumanoid.WalkSpeed = walkSpeed
			local targetHead = found:FindFirstChild("Head")
			if targetHead then
				pathTo(targetHead.Position)
			end
			canrandomwalk = true
		end
	end
end

-- ============================================================
-- DAMAGE / INFECTION
-- ============================================================
local function damage(part)
	if not part or not part.Parent or not candmg or attacking
		or npchumanoid.Health <= 0 then return end

	local victim = part.Parent
	local vHum   = victim:FindFirstChildOfClass("Humanoid")

	-- IsZombie tag is set IMMEDIATELY when a clone spawns (before Zombie AI script enables)
	-- This prevents the 0.3s replication window race condition
	if not vHum or victim:FindFirstChild("Zombie AI") or victim:FindFirstChild("IsZombie")
		or vHum.Health <= 0 then return end

	if vHum.Health <= 10 then
		-- Prevent double infection of same victim
		if infectedVictims[victim] then
			return
		end
		infectedVictims[victim] = true

		attacking = true

		-- Score submission for player kills
		local player = game.Players:GetPlayerFromCharacter(victim)
		if player then
			local startTime = player:GetAttribute("SessionStart") or os.time()
			if _G.SubmitSurvivalScore then
				_G.SubmitSurvivalScore(player, os.time() - startTime)
			end
		end

		local bS = zombieSounds.Bite:Clone()
		bS.Parent = victim:FindFirstChild("Head") or torso
		bS:Play()
		game.Debris:AddItem(bS, 2)

		vHum.WalkSpeed = 0
		vHum.JumpPower = 0

		-- Clone victim BEFORE transformation welds so parts are intact
		victim.Archivable = true
		local earlyClone = victim:Clone()

		-- Transformation welds
		local vTorso = victim:FindFirstChild("Torso")
		local vHRP   = victim:FindFirstChild("HumanoidRootPart")
		local rw, lw, hrpw
		if vTorso and vHRP then
			if victim:FindFirstChild("Right Arm") then
				rw = Instance.new("Weld", vTorso)
				rw.Part0, rw.Part1, rw.C0 = vTorso, victim["Right Arm"], CFrame.new(1.5,0,0)
			end
			if victim:FindFirstChild("Left Arm") then
				lw = Instance.new("Weld", vTorso)
				lw.Part0, lw.Part1, lw.C0 = vTorso, victim["Left Arm"], CFrame.new(-1.5,0,0)
			end
			hrpw = Instance.new("Weld", vHRP)
			hrpw.Part0, hrpw.Part1, hrpw.Name = vHRP, vTorso, "HumanoidRootPartWeld"
			for i = 0, 1, 0.05 do
				if rw  then rw.C0  = rw.C0:lerp(CFrame.new(1.6, 0.2, 0) * CFrame.Angles(math.rad(90),0,0), i) end
				if lw  then lw.C0  = lw.C0:lerp(CFrame.new(-1.9, 0.5, 0) * CFrame.Angles(math.rad(90),0,0), i) end
				hrpw.C0 = hrpw.C0:lerp(CFrame.new(0, -2.6, 1.2) * CFrame.Angles(math.rad(-90),0,0), i)
				RunService.Heartbeat:Wait()
			end
		end
		task.wait(0.5)

		-- ============================================================
		-- SPAWN INFECTED CLONE (3.0: cap & chance handled by ZombieUtils)
		-- The "Psycho" type name triggers the 0.50 infection chance —
		-- half of Psycho kills produce a chaotic clone, half are clean kills.
		-- Global cap is enforced inside SpawnInfectedClone.
		-- ============================================================
		ZombieUtils.SpawnInfectedClone(earlyClone, script, "Crazy Infected", {
			maxHealth  = npchumanoid.MaxHealth,
			walkSpeed  = walkSpeed,
			torsoColor = BrickColor.new("Neon orange"),
		}, "Psycho")

		if player then
			vHum.Health = 0
		else
			victim:Destroy()
		end
		attacking = false
	else
		vHum:TakeDamage(10)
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
	footstep.Volume = walking and 0.5 or 0

	if not walking then
		if neck then neck.C0 = neck.C0:lerp(CFrame.new(0,1.2,0) * CFrame.Angles(math.sin(sine/30)/10,0,0) * CFrame.new(0,0.25,0), 0.1) end
		if root then root.C0 = root.C0:lerp(CFrame.new(0,math.cos(sine/30)/15,0) * CFrame.Angles(math.rad(-10+(2*math.sin(sine/30))),0,math.sin(sine/60)/15), 0.1) end
		if rightshoulder then rightshoulder.C0 = rightshoulder.C0:lerp(CFrame.new(1.5,0.5,0) * CFrame.Angles(math.rad(20)+math.rad(5*math.sin(sine/30)),0,math.rad(5*math.cos(sine/30)/2)) * CFrame.new(0,-0.5,0), 0.1) end
		if leftshoulder  then leftshoulder.C0  = leftshoulder.C0:lerp(CFrame.new(-1.5,0.5,0) * CFrame.Angles(math.rad(20)-math.rad(5*math.sin(sine/30)),0,-math.rad(5*math.cos(sine/30)/2)) * CFrame.new(0,-0.5,0), 0.1) end
	else
		if leftshoulder  then leftshoulder.C0  = leftshoulder.C0:lerp(CFrame.new(-1.5,0.5,0) * CFrame.Angles(math.rad(100-math.cos(sine/5)*10),0,math.rad(math.sin(sine/10)*10)) * CFrame.new(0,-0.5,0), 0.1) end
		if rightshoulder then rightshoulder.C0 = rightshoulder.C0:lerp(CFrame.new(1.5,0.5,0) * CFrame.Angles(math.rad(100-math.cos(sine/5)*10),0,math.rad(math.sin(sine/10)*10)) * CFrame.new(0,-0.5,0), 0.1) end
		if neck then neck.C0 = neck.C0:lerp(CFrame.new(0,1.2,0) * CFrame.Angles(math.rad(10+math.cos(sine/5)*6),0,0) * CFrame.new(0,0.25,0), 0.1) end
		if root then root.C0 = root.C0:lerp(CFrame.new(0,math.sin(sine/5)/9,0) * CFrame.Angles(math.rad(-15),0,math.cos(sine/10)/6), 0.1) end
		if righthip then righthip.C0 = righthip.C0:lerp(CFrame.new(0.5,-1+math.cos(sine/10)/3,-math.cos(sine/10)/3) * CFrame.Angles(math.sin(sine/10),0,0) * CFrame.new(0,-1,0), 0.1) end
		if lefthip  then lefthip.C0  = lefthip.C0:lerp(CFrame.new(-0.5,-1-math.cos(sine/10)/3,math.cos(sine/10)/3) * CFrame.Angles(-math.sin(sine/10),0,0) * CFrame.new(0,-1,0), 0.1) end
	end
end)
