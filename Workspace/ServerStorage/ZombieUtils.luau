-- [[
-- NAME: ZombieUtils (ModuleScript)
-- REVISION: 2.2
-- DATE: 2026-05-04
-- AUTHOR: Gaming4Snacks / SnacksDad (Claude)
-- LOCATION: ServerScriptService > ZombieUtils
-- PROJECT: Skatepocalypse
--
-- 2.2 CHANGES:
--   - GLOBAL CAP: SpawnInfectedClone now reads SpawnerConfig.ABSOLUTE_MAX_ZOMBIES
--     and refuses to spawn if at cap. Single source of truth — no more
--     per-script MAX_INFECTED chaos.
--   - INFECTION CHANCE: SpawnInfectedClone now takes a zombieTypeName param
--     ("Sprinter", "Psycho", "Tank", "Patient0") and rolls against
--     SpawnerConfig.INFECTION_CHANCE[type] before spawning. Patient0 always
--     infects (1.0), others roll lower.
--   - Backward compatible: if zombieTypeName is nil, defaults to 1.0 chance.
--
-- 2.1 CHANGES (preserved):
--   - INFECTION_DELAY: wait before spawning clone so attackers disperse
--   - SPAWN_OFFSET_RADIUS: relocate clone if zombies are still nearby
--
-- PURPOSE: Shared utilities used by ALL 4 zombie AI scripts.
--   Centralizes infection, ragdoll, and clone logic so each
--   zombie script doesn't duplicate 60+ lines of identical code.
-- ]]

local ZombieUtils = {}

-- ============================================================
-- TUNING CONSTANTS — adjust to taste
-- ============================================================
ZombieUtils.INFECTION_DELAY     = 8   -- seconds before infected clone spawns
ZombieUtils.SPAWN_OFFSET_RADIUS = 10  -- studs — clone moves away if zombies within this radius

local Debris       = game:GetService("Debris")
local Players      = game:GetService("Players")
local RunService   = game:GetService("RunService")
local SoundService = game:GetService("SoundService")

-- Lazy-load SpawnerConfig — needs to be optional so this module still
-- works if SpawnerConfig isn't deployed yet (avoids hard crash)
local SpawnerConfig = nil
local function getSpawnerConfig()
	if SpawnerConfig then return SpawnerConfig end
	local sss = game:GetService("ServerScriptService")
	local module = sss:FindFirstChild("SpawnerConfig")
	if module then
		SpawnerConfig = require(module)
	end
	return SpawnerConfig
end

-- Cache ZombieSounds reference — available immediately since it lives in SoundService
local zombieSoundsCache = nil
local function getZombieSounds()
	if zombieSoundsCache and zombieSoundsCache.Parent then
		return zombieSoundsCache
	end
	zombieSoundsCache = SoundService:FindFirstChild("ZombieSounds")
		or SoundService:WaitForChild("ZombieSounds", 30)
	return zombieSoundsCache
end

-- Export for zombie scripts to use
ZombieUtils.GetZombieSounds = getZombieSounds

-- Where infected clones go — must match your workspace structure
local ZOMBIE_FOLDER_PATH = {"Zombie"} -- workspace.Zombie

local function getZombieFolder()
	local folder = workspace
	for _, name in ipairs(ZOMBIE_FOLDER_PATH) do
		folder = folder:FindFirstChild(name)
		if not folder then
			warn("ZombieUtils: Could not find folder: " .. name)
			return nil
		end
	end
	return folder
end

-- ============================================================
-- COUNT ALIVE ZOMBIES — used for global cap enforcement
-- ============================================================
local function countAliveZombies()
	local folder = getZombieFolder()
	if not folder then return 0 end
	local count = 0
	for _, child in ipairs(folder:GetChildren()) do
		if child:IsA("Model") then
			local hum = child:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 then
				count += 1
			end
		end
	end
	return count
end

-- Export so zombie scripts can pre-check before doing expensive infection work
ZombieUtils.CountAliveZombies = countAliveZombies

-- ============================================================
-- APPLY ZOMBIE COLORS TO A CLONE
-- torsoColor: the unique torso color per zombie type
-- ============================================================
function ZombieUtils.ApplyZombieColors(clone, torsoColor)
	for _, p in ipairs(clone:GetDescendants()) do
		if p:IsA("BasePart") then
			p.BrickColor = BrickColor.new("Forest green")
		elseif p:IsA("BodyColors") then
			p.HeadColor      = BrickColor.new("Forest green")
			p.TorsoColor     = torsoColor or BrickColor.new("Neon orange")
			p.LeftArmColor   = BrickColor.new("Forest green")
			p.RightArmColor  = BrickColor.new("Forest green")
			p.LeftLegColor   = BrickColor.new("Forest green")
			p.RightLegColor  = BrickColor.new("Forest green")
		end
	end
	-- Force torso color directly too
	local cloneTorso = clone:FindFirstChild("Torso")
	if cloneTorso then
		cloneTorso.BrickColor = torsoColor or BrickColor.new("Neon orange")
	end
end

-- ============================================================
-- FIX LIZARD GLITCH
-- Removes transformation welds and resets RootJoint on clone
-- so infected NPCs/players don't spawn as a twisted lizard pose
-- ============================================================
function ZombieUtils.FixLizardGlitch(clone)
	local cRoot = clone:FindFirstChild("HumanoidRootPart")
	if not cRoot then return end
	for _, child in ipairs(cRoot:GetChildren()) do
		if child:IsA("Weld") or child.Name == "HumanoidRootPartWeld" then
			child:Destroy()
		end
	end
	local cJoint = cRoot:FindFirstChild("RootJoint")
		or cRoot:FindFirstChild("Root Hip")
	if cJoint then
		cJoint.C0 = CFrame.new(0, 0, 0)
		cJoint.C1 = CFrame.new(0, 0, 0)
	end
end

-- ============================================================
-- SPAWN INFECTED CLONE
-- victim          = the character being infected (or pre-made clone)
-- aiScript        = the zombie AI script to clone into the new zombie
-- cloneName       = name for the new zombie model
-- stats           = { maxHealth, walkSpeed, torsoColor }
-- zombieTypeName  = NEW in 2.2: "Sprinter"/"Psycho"/"Tank"/"Patient0"
--                   used to roll against SpawnerConfig.INFECTION_CHANCE
--                   pass nil for 100% chance (legacy behavior)
-- ============================================================
function ZombieUtils.SpawnInfectedClone(victim, aiScript, cloneName, stats, zombieTypeName)
	-- Safety check — victim must exist
	if not victim then
		warn("ZombieUtils: SpawnInfectedClone called with nil victim!")
		return
	end

	-- ============================================================
	-- GLOBAL CAP CHECK (NEW in 2.2)
	-- Before any expensive work, verify we're under the absolute max.
	-- Single source of truth — replaces per-script MAX_INFECTED chaos.
	-- ============================================================
	local config = getSpawnerConfig()
	if config and config.ABSOLUTE_MAX_ZOMBIES then
		local alive = countAliveZombies()
		if alive >= config.ABSOLUTE_MAX_ZOMBIES then
			-- At cap — silently skip. Don't warn since this fires often
			-- and would spam the logs in heavy combat.
			return
		end
	end

	-- ============================================================
	-- INFECTION CHANCE ROLL (NEW in 2.2)
	-- Each zombie type has its own chance of producing a clone on kill.
	-- Patient0 = 1.0 (always), others lower for balance.
	-- ============================================================
	if zombieTypeName and config and config.INFECTION_CHANCE then
		local chance = config.INFECTION_CHANCE[zombieTypeName]
		if chance ~= nil then
			if math.random() > chance then
				-- Roll failed — kill victim normally without spawning clone
				return
			end
		end
	end

	-- CRITICAL: Do not infect other zombies.
	-- Three reliable checks — in order from cheapest to most thorough.

	-- 1. Block if victim is parented inside the Zombie folder already
	local zombieFolder = getZombieFolder()
	if zombieFolder and victim.Parent == zombieFolder then
		warn("ZombieUtils: Victim is already in Zombie folder - skipping:", victim.Name)
		return
	end

	-- 2. Block if victim already has an IsZombie tag
	if victim:FindFirstChild("IsZombie") then
		warn("ZombieUtils: Victim already has IsZombie tag - skipping:", victim.Name)
		return
	end

	-- 3. Block if victim has a running Zombie AI script (belt-and-suspenders)
	if victim:FindFirstChild("Zombie AI") then
		warn("ZombieUtils: Victim already has Zombie AI script - skipping:", victim.Name)
		return
	end

	local clone
	-- If victim is already a clean clone (has no parent or is in nil space) use it directly
	-- Otherwise clone it now
	if victim.Parent == nil then
		-- Already a pre-made clone with no parent
		clone = victim
	else
		-- Clone the victim directly
		victim.Archivable = true
		local success
		success, clone = pcall(function() return victim:Clone() end)
		if not success or not clone then
			warn("ZombieUtils: Failed to clone victim " .. tostring(victim.Name))
			return
		end
	end

	clone.Name = cloneName

	-- TAG THE CLONE AS A ZOMBIE IMMEDIATELY — before any task.wait()
	-- This is the critical fix for zombie-on-zombie infection during the
	-- 0.3s replication window before the Zombie AI script enables.
	-- All damage() functions check for this tag before dealing damage.
	local zombieTag = Instance.new("BoolValue")
	zombieTag.Name  = "IsZombie"
	zombieTag.Value = true
	zombieTag.Parent = clone

	-- Remove ALL existing scripts AND sounds from the clone
	for _, item in ipairs(clone:GetDescendants()) do
		if item:IsA("Script") or item:IsA("LocalScript") or item:IsA("ModuleScript") then
			item:Destroy()
		elseif item:IsA("Sound") then
			item:Destroy()
		end
	end

	-- Remove accessories and clothes to keep clone visually clean
	for _, item in ipairs(clone:GetChildren()) do
		if item:IsA("Accessory") or item:IsA("Shirt") or item:IsA("Pants") then
			item:Destroy()
		end
	end

	-- Fix lizard glitch
	ZombieUtils.FixLizardGlitch(clone)

	-- Apply zombie colors
	local torsoColor = stats and stats.torsoColor or BrickColor.new("Neon orange")
	ZombieUtils.ApplyZombieColors(clone, torsoColor)

	-- Set stats
	local cHum = clone:FindFirstChildOfClass("Humanoid")
	if cHum then
		cHum.MaxHealth = stats and stats.maxHealth or 125
		cHum.Health    = cHum.MaxHealth
		if stats and stats.walkSpeed then
			cHum.WalkSpeed = stats.walkSpeed
		end
		cHum:ChangeState(Enum.HumanoidStateType.GettingUp)
	end

	-- ============================================================
	-- INFECTION DELAY — wait so attacking zombies can disperse
	-- During this delay the clone is fully prepared but hidden (no parent).
	-- IsZombie tag was set above so other zombies won't try to infect it again.
	-- ============================================================
	if ZombieUtils.INFECTION_DELAY > 0 then
		task.wait(ZombieUtils.INFECTION_DELAY)
	end

	-- ============================================================
	-- SPAWN POSITION CHECK — relocate if zombies are still clustered
	-- After the delay, if zombies are still on the death spot, offset the
	-- clone so it doesn't spawn directly under their feet and get insta-mobbed.
	-- ============================================================
	local cloneTorso = clone:FindFirstChild("Torso") or clone:FindFirstChild("HumanoidRootPart")
	if cloneTorso and zombieFolder then
		local spawnPos = cloneTorso.Position
		local nearestZombieDist = math.huge
		local awayDirection = Vector3.zero
		local nearbyCount = 0

		for _, z in ipairs(zombieFolder:GetChildren()) do
			local zTorso = z:FindFirstChild("Torso") or z:FindFirstChild("HumanoidRootPart")
			local zHum   = z:FindFirstChildOfClass("Humanoid")
			if zTorso and zHum and zHum.Health > 0 then
				local dist = (zTorso.Position - spawnPos).Magnitude
				if dist < ZombieUtils.SPAWN_OFFSET_RADIUS then
					nearbyCount += 1
					local awayVec = (spawnPos - zTorso.Position)
					if awayVec.Magnitude > 0.1 then
						awayDirection += awayVec.Unit
					end
				end
				if dist < nearestZombieDist then
					nearestZombieDist = dist
				end
			end
		end

		if nearbyCount > 0 and awayDirection.Magnitude > 0.1 then
			local offset = awayDirection.Unit * ZombieUtils.SPAWN_OFFSET_RADIUS
			offset = Vector3.new(offset.X, 0, offset.Z)
			cloneTorso.CFrame = cloneTorso.CFrame + offset
			print(string.format("ZombieUtils: %d zombie(s) within %d studs of clone — relocating",
				nearbyCount, ZombieUtils.SPAWN_OFFSET_RADIUS))
		end
	end

	clone.Parent = zombieFolder or workspace

	-- Add script DISABLED so it does not run before parts are ready
	local scriptClone = aiScript:Clone()
	scriptClone.Disabled = true
	scriptClone.Parent = clone

	-- Wait for Roblox to fully replicate the clone
	task.wait(0.3)

	-- NOW enable the script — parts are guaranteed accessible
	scriptClone.Disabled = false

	return clone
end

-- ============================================================
-- RAGDOLL DEATH
-- Creates a ragdoll corpse, auto-cleans after delay
-- ============================================================
function ZombieUtils.RagdollDeath(npc, zombieSounds, corpseLifetime)
	corpseLifetime = corpseLifetime or 20

	-- Play death sound
	if zombieSounds and zombieSounds:FindFirstChild("Died") then
		local dS = zombieSounds.Died:Clone()
		local torso = npc:FindFirstChild("Torso")
		dS.Parent = torso or workspace
		dS:Play()
		Debris:AddItem(dS, 3)
	end

	-- Clone corpse
	npc.Archivable = true
	local corpse = npc:Clone()

	-- Clean corpse scripts so it doesn't keep running AI
	for _, s in ipairs(corpse:GetDescendants()) do
		if s:IsA("Script") or s:IsA("LocalScript") then
			s:Destroy()
		end
	end

	-- Kill and break joints for ragdoll
	local corpseHum = corpse:FindFirstChildOfClass("Humanoid")
	if corpseHum then
		corpseHum.Health = 0
		corpseHum.PlatformStand = true
	end
	corpse:BreakJoints()

	-- Destroy original
	npc:Destroy()

	-- Parent corpse to workspace
	corpse.Parent = workspace
	Debris:AddItem(corpse, corpseLifetime)

	-- Setup BallSocket ragdoll constraints
	local cTorso = corpse:FindFirstChild("Torso")
	if not cTorso then return end

	-- Remove remaining joints
	for _, v in ipairs(cTorso:GetChildren()) do
		if v:IsA("Motor6D") or v:IsA("Weld") then
			v:Destroy()
		end
	end

	local function makeSocket(limb, att0, att1, angle)
		if not (limb and att0 and att1) then return end
		local con = Instance.new("BallSocketConstraint", limb)
		con.LimitsEnabled = true
		con.Attachment0   = att0
		con.Attachment1   = att1
		con.UpperAngle    = angle or 70
	end

	-- Arms
	local rArm = corpse:FindFirstChild("Right Arm")
	if rArm and rArm:FindFirstChild("RightShoulderAttachment")
		and cTorso:FindFirstChild("RightCollarAttachment") then
		makeSocket(rArm, rArm.RightShoulderAttachment, cTorso.RightCollarAttachment)
	end

	local lArm = corpse:FindFirstChild("Left Arm")
	if lArm and lArm:FindFirstChild("LeftShoulderAttachment")
		and cTorso:FindFirstChild("LeftCollarAttachment") then
		makeSocket(lArm, lArm.LeftShoulderAttachment, cTorso.LeftCollarAttachment)
	end

	-- Legs (create attachments since R6 doesn't have leg attachments by default)
	local rLeg = corpse:FindFirstChild("Right Leg")
	if rLeg then
		local a0 = Instance.new("Attachment", rLeg);   a0.Position = Vector3.new(0, 1, 0)
		local a1 = Instance.new("Attachment", cTorso); a1.Position = Vector3.new(0.5, -1, 0)
		makeSocket(rLeg, a0, a1)
	end

	local lLeg = corpse:FindFirstChild("Left Leg")
	if lLeg then
		local a0 = Instance.new("Attachment", lLeg);   a0.Position = Vector3.new(0, 1, 0)
		local a1 = Instance.new("Attachment", cTorso); a1.Position = Vector3.new(-0.5, -1, 0)
		makeSocket(lLeg, a0, a1)
	end
end

-- ============================================================
-- OBSTACLE CHECK (shared raycast logic)
-- Checks 5 studs ahead for low/high obstacles
-- Returns "jump", "wiggle", or nil
-- ============================================================
function ZombieUtils.CheckObstacles(npc, torso, npchumanoid)
	local rayParam = RaycastParams.new()
	rayParam.FilterDescendantsInstances = {npc}
	rayParam.FilterType = Enum.RaycastFilterType.Exclude

	-- Also exclude the Boards folder so skateboards don't confuse zombies
	local boardsFolder = workspace:FindFirstChild("Boards")
	if boardsFolder then
		rayParam.FilterDescendantsInstances = {npc, boardsFolder}
	end

	local forward  = torso.CFrame.LookVector
	local lowRay   = workspace:Raycast(torso.Position - Vector3.new(0, 1.2, 0), forward * 5, rayParam)
	local highRay  = workspace:Raycast(torso.Position + Vector3.new(0, 1.5, 0), forward * 5, rayParam)

	if lowRay and not highRay then
		return "jump"
	elseif highRay and torso.AssemblyLinearVelocity.Magnitude < 2 then
		return "wiggle"
	end
	return nil
end

return ZombieUtils
