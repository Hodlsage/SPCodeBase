--Made by Luckymaxer

Players = game:GetService("Players")
Debris = game:GetService("Debris")
RunService = game:GetService("RunService")
InsertService = game:GetService("InsertService")

Contents = {}
ContentsTable = script:GetChildren()
for i, v in pairs(ContentsTable) do
	Contents[v.Name] = v:Clone()
end

BaseUrl = "http://www.roblox.com/asset/?id="

SkateboardEquipped = Instance.new("BoolValue")
SkateboardEquipped.Value = false

Skateboards = {
}

BaseSkateboard = {
	Grip = CFrame.new(0.600000024, -0.200000003, 0, -0.000408172607, 0.408248276, 0.912870824, -0.894345462, 0.408248276, -0.1829741, -0.447376817, -0.816496551, 0.364948362),
	MeshId = (BaseUrl .. "5008760007"),--change
	Scale = Vector3.new(1.15, 1.15, 1.15),
	Offset = Vector3.new(),
	PoseOffset = Vector3.new(0, 0, 0),--was -0.25 in y
 	Permissions = {},
}

Functions = {
	RayCast = (function(Position, Direction, MaxDistance, IgnoreList)
		local MaxDistance = (MaxDistance or 5000)
		local NewRay = Ray.new(Position, (Direction.Unit * MaxDistance))
		return game:GetService("Workspace"):FindPartOnRayWithIgnoreList(NewRay, IgnoreList)
	end),
	FindPartsInRegion = (function(Position, Range, IgnoreList, MaxParts)
		local Region = Region3.new((Position - Range.Min), (Position + Range.Max))
		local MaxParts = (MaxParts or 100)
		return game:GetService("Workspace"):FindPartsInRegion3WithIgnoreList(Region, IgnoreList, MaxParts)
	end),
	RegionEmpty = (function(Position, Range, IgnoreList)
		local Region = Region3.new((Position - Range.Min), (Position + Range.Max))
		return game:GetService("Workspace"):IsRegion3EmptyWithIgnoreList(Region, IgnoreList)
	end),
	TransformModel = (function(Objects, Center, NewCFrame, Recurse)
		local Objects = ((type(Objects) ~= "table" and {Objects}) or Objects)
		for i, v in pairs(Objects) do
			if v:IsA("BasePart") then
				v.CFrame = NewCFrame:toWorldSpace(Center:toObjectSpace(v.CFrame))
			end
			if Recurse then
				Functions.TransformModel(v:GetChildren(), Center, NewCFrame, true)
			end
		end
	end),
	IsFlipped = (function(Object)
		local Vector1 = Object.CFrame:vectorToWorldSpace(Vector3.FromNormalId(Enum.NormalId.Top))
		local Vector2 = Vector3.new(0, 1, 0)
		local Angle = math.acos(Vector1:Dot(Vector2))
		return (Angle > 1)
	end),
	GetIndexFromTable = (function(Table, Index)
		for i, v in pairs(Table) do
			if i == Index then
				return v
			end
		end
		return nil
	end),
	InsertAsset = (function(AssetId)
		local AssetModel = InsertService:LoadAsset(AssetId)
		local Asset = AssetModel:GetChildren()[1]:Clone()
		if AssetModel and AssetModel.Parent then
			AssetModel:Destroy()
		end
		return Asset
	end),
	PositionPart = (function(cframe, x, y, z)
		local PartCloneY = cframe
		PartCloneY = cframe * CFrame.Angles(-math.rad(90), 0, 0)
		PartCloneY = PartCloneY - PartCloneY.lookVector * y
		local PartCloneZ = PartCloneY + cframe.lookVector * z
		local PartCloneX = PartCloneZ * CFrame.Angles(0, math.rad(90), 0)
		PartCloneX = PartCloneX - PartCloneX.lookVector * x
		return PartCloneX * CFrame.Angles((math.pi / 2), 0, (math.pi / 2))
	end),
}

SkateboardFunctions = {
	DisableSeat = (function(skateboardplatform, Duration)
		for i, v in pairs(skateboardplatform:GetChildren()) do
			if v:IsA("Motor6D") and v.Name == "PlatformMotor6D" then
				v:Destroy()
			end
		end
		if Duration and Duration > 0 then
			local PlatformMotor6D = Instance.new("Motor6D")
			PlatformMotor6D.Name = "PlatformMotor6D"
			Debris:AddItem(PlatformMotor6D, Duration)
			PlatformMotor6D.Parent = skateboardplatform
		end
	end),
	GetSkateboard = (function(Version)
		local SkateboardVersion = (Skateboards[Version] or Skateboards.Classic)
		local SkateboardModel = SkateboardVersion.Skateboard
		if type(SkateboardModel) == "number" then
			return Functions.InsertAsset(SkateboardVersion.Skateboard)
		elseif type(SkateboardModel) == "userdata" then
			return SkateboardModel:Clone()
		end
	end),
	GetSkateboardPlatform = (function(skateboard)
		if skateboard then
			for i, v in pairs(skateboard:GetChildren()) do
				if v:IsA("SkateboardPlatform") then
					return v
				end
			end
		end
		return nil
	end),
	SpawnSkateboard = (function(skateboard, DesiredCFrame)
		local skateboardplatform = SkateboardFunctions.GetSkateboardPlatform(skateboard)
		for i, v in pairs(skateboard:GetChildren()) do
			if v:IsA("BasePart") then
				v.Anchored = true
			end
		end	
		
		SkateboardFunctions.DisableSeat(skateboardplatform, 0.1)
		skateboard.Parent = game:GetService("Workspace")
		Functions.TransformModel(skateboard, skateboard:GetModelCFrame(), DesiredCFrame, true)
		skateboard:MakeJoints()
		wait(0.25)
		for i, v in pairs(skateboard:GetChildren()) do
			if v:IsA("BasePart") then
				v.Velocity = Vector3.new(0, 0, 0)
				v.RotVelocity = Vector3.new(0, 0, 0)
				v.Anchored = false
			end
		end
	end),
	DisplayInstructionsGui = (function(player, Table)
		if not player then
			return
		end
		local PlayerGui = player:FindFirstChild("PlayerGui")
		if not PlayerGui then
			return
		end
		--if Table.Permissions["PickUp"] then
		--end

		return
	end),
	CreateConfiguration = (function(tool, skateboard)
		local skateboardplatform = SkateboardFunctions.GetSkateboardPlatform(skateboard)
		if not skateboardplatform then
			return
		end
		local handle = tool:WaitForChild("Handle")
		if not handle then
			return
		end
		local mesh = handle:FindFirstChild("Mesh")
		if not mesh then
			return
		end
		for i, v in pairs(skateboard:GetChildren()) do
			if v.Name == "Configuration" then
				v:Destroy()
			end
		end
		local Configuration = Instance.new("Folder")
		Configuration.Name = "Configuration"
		
		local AddOns = tool:FindFirstChild("AddOns")
		local PlugIns = tool:FindFirstChild("PlugIns")
		for i, v in pairs({AddOns, PlugIns}) do
			if v then
				local Bin = v:Clone()
				Bin.Parent = skateboardplatform
			end
		end
		if AddOns then
			for i, v in pairs(AddOns:GetChildren()) do
				local Object = v:Clone()
				if Object:IsA("BaseScript") then
					Object.Disabled = false
				end
				Object.Parent = skateboardplatform
			end
		end
		Configuration:ClearAllChildren()
		local ToolData = {
			{Name = "Name", Class = "StringValue", Value = tool.Name},
			{Name = "Grip", Class = "CFrameValue", Value = tool.Grip},
			{Name = "MeshId", Class = "StringValue", Value = mesh.MeshId},
			{Name = "TextureId", Class = "StringValue", Value = mesh.TextureId},
			{Name = "Scale", Class = "Vector3Value", Value = mesh.Scale},
			{Name = "Offset", Class = "Vector3Value", Value = mesh.Offset},
			{Name = "ToolTip", Class = "StringValue", Value = tool.ToolTip},
			{Name = "Icon", Class = "StringValue", Value = tool.TextureId}
		}
		for i, v in pairs(ToolData) do
			pcall(function()
				local Value = Instance.new(v.Class)
				Value.Name = v.Name
				Value.Value = v.Value
				Value.Parent = Configuration
			end)
		end
		Configuration.Parent = skateboardplatform
	end),
	ConfigureSkateboard = (function(skateboard)
		if not skateboard then
			return
		end
		local skateboardplatform = SkateboardFunctions.GetSkateboardPlatform(skateboard)
		if not skateboardplatform then
			return
		end
		local Configuration = skateboardplatform:FindFirstChild("Configuration")
		if not Configuration then
			return
		end
		local mesh = skateboardplatform:FindFirstChild("Mesh")
		if not mesh then
			return
		end
		local Configurations = {}
		if Configuration then
			for i, v in pairs({"MeshId", "TextureId", "Scale", "Offset"}) do
				Configurations[v] = ((Configuration:FindFirstChild(v) and Configuration:FindFirstChild(v).Value) or "")
			end
			if BaseSkateboard.TextureId ~= "" then
				mesh.MeshId = ((Configurations.MeshId == "" and BaseSkateboard.MeshId) or Configurations.MeshId)
				mesh.TextureId = Configurations.TextureId
			end
			mesh.Scale = ((Configurations.MeshId == "" and BaseSkateboard.Scale) or Configurations.Scale)
			mesh.Offset = ((Configurations.MeshId == "" and BaseSkateboard.Offset) or Configurations.Offset)
		end
		
		local ModuleReturn = nil
		local PlugIns = skateboardplatform:FindFirstChild("PlugIns")
		if PlugIns then
			for i, v in pairs(PlugIns:GetChildren()) do
				if v:IsA("ModuleScript") then
					if v.Name == "Configuration" then
						pcall(function()
							ModuleReturn = require(v)
						end)
					end
				end
			end
		end
		if ModuleReturn then
			return ModuleReturn
		else
			return Configurations
		end
	end),
	ConfigureSkateboardTool = (function(skateboard, tool)
		if not skateboard then
			return
		end
		local skateboardplatform = SkateboardFunctions.GetSkateboardPlatform(skateboard)
		if not skateboardplatform then
			return
		end
		local Configuration = skateboardplatform:FindFirstChild("Configuration")
		if not Configuration then
			return
		end
		local handle = tool:FindFirstChild("Handle")
		if not handle then
			return
		end
		local mesh = handle:FindFirstChild("Mesh")
		if not mesh then
			return
		end
		local AddOns = skateboardplatform:FindFirstChild("AddOns")
		local PlugIns = skateboardplatform:FindFirstChild("PlugIns")
		for i, v in pairs({AddOns, PlugIns}) do
			if v then
				local Bin = v:Clone()
				Bin.Parent = tool
			end
		end
		local Configurations = {}
		if Configuration then
			for i, v in pairs({"Name", "Grip", "MeshId", "TextureId", "Scale", "ToolTip", "Icon"}) do
				Configurations[v] = ((Configuration:FindFirstChild(v) and Configuration:FindFirstChild(v).Value) or "")
			end
			tool.Name = Configurations.Name
			tool.TextureId = Configurations.Icon
			tool.Grip = ((Configurations.Grip == "" and BaseSkateboard.Grip) or Configurations.Grip)
			tool.ToolTip = Configurations.ToolTip
			mesh.MeshId = ((Configurations.MeshId == "" and BaseSkateboard.MeshId) or Configurations.MeshId)
			mesh.TextureId = Configurations.TextureId
			mesh.Scale = ((Configurations.MeshId == "" and BaseSkateboard.Scale) or Configurations.Scale)
		end
	end),
	PickUpSkateboard = (function(player, skateboard, tool)
		if not player or not skateboard or not tool then
			return
		end
		local Backpack = player:FindFirstChild("Backpack")
		if not Backpack then
			return
		end
		local SkateboardToolClone = tool:Clone()
		SkateboardToolClone.Parent = Backpack
		Debris:AddItem(skateboard, 0)
	end),
}

SkateboardEvents = {
	SetUpBoardDestroyedMonitor = (function(skateboard) --Monitors for when the skateboard is broken.
		if not skateboard then
			return
		end
		local skateboardplatform = SkateboardFunctions.GetSkateboardPlatform(skateboard)
		if not skateboardplatform then
			return
		end
		local ModelParts = {}
		for i, v in pairs(skateboard:GetChildren()) do
			if v:IsA("BasePart") and v.Shape == Enum.PartType.Ball and v ~= skateboardplatform then
				table.insert(ModelParts, {Part = v, Magnitude = (v.Position - skateboardplatform.Position).Magnitude})
			end
		end
		local SkateboardDestroyed
		SkateboardDestroyed = RunService.Stepped:connect(function()
			local RemoveBoard = false
			for i, v in pairs(ModelParts) do
				--if not skateboard.Parent or not skateboardplatform.Parent or not v.Part or not v.Part.Parent or math.abs(v.Magnitude - (skateboardplatform.Position - v.Part.Position).Magnitude) >= 0.75 then
				--	RemoveBoard = true
				--end
			end
			if RemoveBoard then
				if SkateboardDestroyed then
					SkateboardDestroyed:disconnect()
				end
				--skateboard:BreakJoints()
				--Debris:AddItem(skateboard, 1)
			end
		end)
	end),
	SkateboardFlipped = (function(skateboard) --When the skateboard is flipped over, it is fixed upon use.
		if not skateboard then
			return
		end
		local skateboardplatform = SkateboardFunctions.GetSkateboardPlatform(skateboard)
		if not skateboardplatform then
			return
		end
		local FlipDebounce = false
		local function Touched(Hit)
			if not Hit or not Hit.Parent or FlipDebounce or not Functions.IsFlipped(skateboardplatform) then
				return
			end
			
		--	local Player = Players:GetPlayerFromCharacter(Hit.Parent)
			--local Humanoid = Character:FindFirstChildOfClass("Humanoid")
		
	
			local character = Hit.Parent
			local humanoid = character:FindFirstChild("Humanoid")

			if not humanoid or humanoid.Health == 0 or skateboardplatform.Controller or skateboardplatform.ControllingHumanoid then
				return
			end
			local RayHit, RayPos = Functions.RayCast(skateboardplatform.Position, Vector3.new(0, -1, 0), skateboard:GetModelSize().Y, {skateboard})
			if not RayHit or not RayHit.Parent then
				return
			end
			FlipDebounce = true
			skateboardplatform.StickyWheels = false
			skateboardplatform.Velocity = Vector3.new(0, 0, 0)
			skateboardplatform.RotVelocity = Vector3.new(0, 0, 0)
			SkateboardFunctions.DisableSeat(skateboardplatform, 0.1)
			for i, v in pairs(skateboard:GetChildren()) do
				if v:IsA("BasePart") then
					v.Anchored = true
				end
			end
			local SkateSkateboardPlatformCFrame = skateboard:GetModelCFrame()
			local SkateSkateboardPlatformAngle = CFrame.Angles(0, 0, math.pi)
			Functions.TransformModel(skateboard, SkateSkateboardPlatformCFrame, (SkateSkateboardPlatformCFrame * SkateSkateboardPlatformAngle), true)
			wait(1)
			for i, v in pairs(skateboard:GetChildren()) do
				if v:IsA("BasePart") then
					v.Anchored = false
				end
			end		
			wait(1)
			skateboardplatform.StickyWheels = true
			skateboardplatform.Velocity = Vector3.new(0, 0, 0)
			skateboardplatform.RotVelocity = Vector3.new(0, 0, 0)
			wait(1)
			FlipDebounce = false
		end
		SkateboardFunctions.DisableSeat(skateboardplatform, nil)
		skateboardplatform.Touched:connect(Touched)
	end),
	IdleRemoveSkateboard = (function(skateboard) --When the skateboard isn't being used, it is destroyed.
		if not skateboard then
			return
		end
		local skateboardplatform = SkateboardFunctions.GetSkateboardPlatform(skateboard)
		if not skateboardplatform then
			return
		end
		spawn(function()
			local function SkateboardIdle()
				local CanRemove = true
				if SkateboardEquipped.Value then
					CanRemove = false
				end
				local EquippedConnection = SkateboardEquipped.Changed:connect(function()
					if SkateboardEquipped.Value then
						CanRemove = false
					end
				end)
				wait(30)
				if EquippedConnection then
					EquippedConnection:disconnect()
				end
				for i, v in pairs(Players:GetChildren()) do
					if v:IsA("Player") and v.Character then
						local Torso = v.Character:FindFirstChild("HumanoidRootPart")
						if Torso and (skateboardplatform.Position - Torso.Position).magnitude <= 20 then
							CanRemove = false
						end
					end
				end
				if CanRemove then
					skateboard:Destroy()
				else
					SkateboardIdle()
				end
			end
			SkateboardIdle()
		end)
	end),
}

function ProgramSkateboard(Table)	
	local Skateboard = Table.Skateboard
	if not Skateboard then
		script.Parent.Parent:Destroy()
		return
	end
	
	local SkateboardPlatform = SkateboardFunctions.GetSkateboardPlatform(Skateboard)
	
	if not SkateboardPlatform then
		--print("No platform")
		return
	end
	
	local SkateboardVersion = Skateboards[Table.Version]
	local SkateboardConfiguration = SkateboardFunctions.ConfigureSkateboard(Skateboard)
	if SkateboardConfiguration and SkateboardVersion then
		for i, v in pairs(SkateboardConfiguration) do
			--if SkateboardVersion == nil then break end
			if SkateboardVersion[i] then
				SkateboardVersion[i] = v
			end
		end
	end
	
	local Keys = {}
	local Permissions = {}
	
	local permissions = ((Table.Permissions and Table.Permissions) or ((SkateboardVersion and SkateboardVersion.Permissions) and SkateboardVersion.Permissions) or BaseSkateboard.Permissions)
	local PoseOffset = ((Table.PoseOffset and Table.PoseOffset) or ((SkateboardVersion and SkateboardVersion.PoseOffset) and SkateboardVersion.PoseOffset) or BaseSkateboard.PoseOffset)
	local SkateboardModel = ((SkateboardVersion and SkateboardVersion) or Skateboards.Classic)

	for i, v in pairs(permissions) do
		Permissions[v] = true
	end

	local Player = nil
	local PlatformMotor6D = nil
	
	local InstructionsGui = nil
	

	local function UnequipSkateboard()
		SkateboardEquipped.Value = false
		if InstructionsGui and InstructionsGui.Parent then
			InstructionsGui:Destroy()
		end
	end
	
	local function KeyPress(Key, Down)		
		if Down then
			-- WASD CONTROLS?
--			if Key == Enum.KeyCode.Up then
--				script.Parent.Throttle = Down and 1 or 0;
--			end
--			
--			if Key == Enum.KeyCode.Left or Key == Enum.KeyCode.Right then
--				if Down then
--					script.Parent.Steer = Enum.KeyCode.Left and -1 or 1;
--				else
--					script.Parent.Steer = 0;
--				end
--			end
			
			
			-- WHAT EVEN IS THIS
			local Key = tostring(Key)
			
			Keys[Key] = {Time = time()}
		else
			for i, v in pairs(Keys) do
				if i == tostring(Key) then
					Keys[i] = nil
				end
			end
		end
	end
	
--	game:GetService('RunService').Heartbeat:Connect(function()
--		local pressingThrottle = false
--		for k, v in pairs({{Enum.KeyCode.Up, "Throttle", 1}, {Enum.KeyCode.Down, "Throttle", -1}, {Enum.KeyCode.Left, "Steer", 1}, {Enum.KeyCode.Right, "Steer", -1}}) do
--			if Keys[tostring(v[1])] then
--				if v[2] == "Throttle" then
--					script.Parent.Throttle = v[3]
--				end
--				
--				if v[2] == "Steer" then
--					script.Parent.Steer = v[3]
--				end
--			end
--		end
--	end)
	
	local function GetCharacterHeight(Character)
		if not Character then return end 
		local Humanoid = Character:FindFirstChildOfClass("Humanoid") 
		if not Humanoid then return end
		local RootPart = Character:FindFirstChild("HumanoidRootPart")
		if not RootPart then return end
		
		local Height = 0		
		
		for _, Part in next, {"LowerTorso", "RightFoot", "RightLowerLeg", "RightUpperLeg"} do
			if Character:FindFirstChild(Part) then
				Height = Height + Character:FindFirstChild(Part).Size.Y
			end
		end
		
		Height = Height * 0.61
		
		return Height
	end
	
	local function HandleEquipState()
		
		PlatformMotor6D = nil
		local SkateboardEquippedConnection, SkateboardUnequippedConnection
		local function CheckEquipped(Object)
			if Object:IsA("Motor6D") and Object.Name == "PlatformMotor6D" then
				if Object.Part0 == SkateboardPlatform and Object.Part1 and Object.Part1.Parent then
					local torso = Object.Part1
					local character = torso.Parent
					if not character then
						return
					end
					local humanoid = character:FindFirstChild("Humanoid")
					local player = Players:GetPlayerFromCharacter(character)
					
					local Height = GetCharacterHeight(player.Character)
					PlatformMotor6D = Object
					if Height and Height > 0 and humanoid.RigType == Enum.HumanoidRigType.R15 then
						
						PlatformMotor6D.Part0 = SkateboardPlatform
						PlatformMotor6D.Part1 = torso	
						PlatformMotor6D.C0 = CFrame.new(0, SkateboardPlatform.Size.Y * 0.5, 0) + PoseOffset
					else
						local X, Y, Z, R00, R01, R02, R10, R11, R12, R20, R21, R22 = PlatformMotor6D.C0:components()
						PlatformMotor6D.C0 = ((PoseOffset and CFrame.new(PoseOffset.X, PoseOffset.Y, PoseOffset.Z, R00, R01, R02, R10, R11, R12, R20, R21, R22)) or PlatformMotor6D.C0)
					end					
					Player = player
				end
			end
		end
		for i, v in pairs(SkateboardPlatform:GetChildren()) do
			CheckEquipped(v)
		end
		for i, v in pairs({SkateboardEquippedConnection, SkateboardUnequippedConnection}) do
			if v then
			--	v:disconnect()
			end
		end
		SkateboardEquippedConnection = SkateboardPlatform.ChildAdded:connect(function(Child)
			CheckEquipped(Child)
		end)	
		SkateboardUnequippedConnection = SkateboardPlatform.ChildRemoved:connect(function(Child)
			if Child == PlatformMotor6D then
				PlatformMotor6D = nil
				UnequipSkateboard()
			end
		end)
	end
	
	SkateboardEvents.SetUpBoardDestroyedMonitor(Skateboard)
	SkateboardEvents.SkateboardFlipped(Skateboard)
	SkateboardEvents.IdleRemoveSkateboard(Skateboard)
	HandleEquipState()
	
	return {
		KeyPress = KeyPress
	}
	
end

return {
	Skateboards = Skateboards,
	Functions = Functions,
	SkateboardFunctions = SkateboardFunctions,
	ProgramSkateboard = ProgramSkateboard,
	Contents = Contents,
}