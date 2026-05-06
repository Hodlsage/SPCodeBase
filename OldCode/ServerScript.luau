--[[Made by Luckymaxer, fixed by JOKERRlUM]]																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																																															

--putting this at the start bc it wont work for some reason

local function trick(player,tricktype)
	if tricktype == "heelflip" then
		script.Parent.Transparency = 1
		script.Parent.Parent.TrickBoard.Transparency = 0
		local lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
		local leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
		local righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
		local rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
		local rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
		local rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
		local leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
		local leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
		local neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
		local head = script.Parent.Parent.Parent:findFirstChild("Head")
		local Board = script.Parent.Parent.SkateboardPlatform
		lefthip.Part1 = nil
		righthip.Part1 = nil
		rightshoulder.Part1 = nil
		leftshoulder.Part1 = nil
		neck.Part1 = nil
		local headweld = Instance.new("Weld")
		local leftweld = Instance.new("Weld")
		local rightweld = Instance.new("Weld")
		local leftarmweld = Instance.new("Weld")
		local rightarmweld = Instance.new("Weld")
		local neckweld = Instance.new("Weld")
		leftarmweld.Parent = leftshoulder.Parent
		rightarmweld.Parent = rightshoulder.Parent
		leftweld.Parent = lefthip.Parent
		rightweld.Parent = righthip.Parent
		neckweld.Parent = neck.Parent
		leftarmweld.Part0 = rightarmweld.Parent
		rightarmweld.Part0 = rightarmweld.Parent
		leftweld.Part0 = leftweld.Parent
		rightweld.Part0 = rightweld.Parent
		neckweld.Part0 = neckweld.Parent
		leftarmweld.Part1 = leftarm
		rightarmweld.Part1 = rightarm
		leftweld.Part1 = leftleg
		rightweld.Part1 = rightleg
		neckweld.Part1 = head
		leftarmweld.Name = "Trick Arm Weld Left"
		rightarmweld.Name = "Trick Arm Weld Right"
		leftweld.Name = "Trick Weld Left"
		rightweld.Name = "Trick Weld Right"
		neckweld.Name = "Trick Head Weld"
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-45),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,2,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(30),0,0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-35),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,math.rad(10))
		rightweld.C1 = CFrame.new(-0.5,1.5,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(40),0,math.rad(-50))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.1) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(-25),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-30),0,math.rad(30))
		rightweld.C1 = CFrame.new(-0.5,1,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(40),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,math.rad(-100))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.2) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(-15),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.65,0.85,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,math.rad(50))
		rightweld.C1 = CFrame.new(-0.5,0.75,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(30),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-150))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.45,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-10),0,math.rad(25))
		rightweld.C1 = CFrame.new(-0.5,0.5,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-200))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.55,0.1) * CFrame.fromEulerAnglesXYZ(math.rad(-5),0,0)
		rightweld.C1 = CFrame.new(-0.5,0.6,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(5),0,math.rad(-250))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(25),math.rad(-20),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,0.95,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-300))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-40),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,1.65,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1.85,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-350))
		wait(0.0125)
		Board.tw.C0 = CFrame.new(0,0,0)
		Board.tw.C1 = CFrame.new(0,0,0)
		neckweld:remove()
		leftarmweld:remove()
		rightarmweld:remove()
		leftweld:remove()
		rightweld:remove()
		neck.Part1 = head
		rightshoulder.Part1 = rightarm
		leftshoulder.Part1 = leftarm
		lefthip.Part1 = leftleg
		righthip.Part1 = rightleg
		Board.Transparency = 0
		Board.Parent.TrickBoard.Transparency = 1
	elseif tricktype == "backshuv" then
		script.Parent.Transparency = 1
		script.Parent.Parent.TrickBoard.Transparency = 0
		local lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
		local leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
		local righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
		local rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
		local rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
		local rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
		local leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
		local leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
		local neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
		local head = script.Parent.Parent.Parent:findFirstChild("Head")
		lefthip.Part1 = nil
		righthip.Part1 = nil
		rightshoulder.Part1 = nil
		leftshoulder.Part1 = nil
		neck.Part1 = nil
		local headweld = Instance.new("Weld")
		local leftweld = Instance.new("Weld")
		local rightweld = Instance.new("Weld")
		local leftarmweld = Instance.new("Weld")
		local rightarmweld = Instance.new("Weld")
		local neckweld = Instance.new("Weld")
		leftarmweld.Parent = leftshoulder.Parent
		rightarmweld.Parent = rightshoulder.Parent
		leftweld.Parent = lefthip.Parent
		rightweld.Parent = righthip.Parent
		neckweld.Parent = neck.Parent
		leftarmweld.Part0 = rightarmweld.Parent
		rightarmweld.Part0 = rightarmweld.Parent
		leftweld.Part0 = leftweld.Parent
		rightweld.Part0 = rightweld.Parent
		neckweld.Part0 = neckweld.Parent
		leftarmweld.Part1 = leftarm
		rightarmweld.Part1 = rightarm
		leftweld.Part1 = leftleg
		rightweld.Part1 = rightleg
		neckweld.Part1 = head
		leftarmweld.Name = "Trick Arm Weld Left"
		rightarmweld.Name = "Trick Arm Weld Right"
		leftweld.Name = "Trick Weld Left"
		rightweld.Name = "Trick Weld Right"
		neckweld.Name = "Trick Head Weld"
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-45),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,2,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(-25),0)
		--hi11
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-35),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,1.8,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,math.rad(7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(40),math.rad(-50),0)
		--hi11
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.1) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(-25),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,1,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(40),0,math.rad(7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(-75),0)
		--hi11
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.2) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(-15),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.65,0.85,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,0.75,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(30),0,math.rad(7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-100),0)
		--hi11
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.45,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-5))
		rightweld.C1 = CFrame.new(-0.5,0.5,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(10),math.rad(-125),0)
		--hi11
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.55,0.1) * CFrame.fromEulerAnglesXYZ(math.rad(5),0,0)
		rightweld.C1 = CFrame.new(-0.5,0.6,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(5),math.rad(-150),0)
		--hi11
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(25),math.rad(-20),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,0.95,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,0.5,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-175),0)
		--hi11
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-40),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,1.65,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1.85,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,0,0)
		wait(0.0125)
		Board.tw.C0 = CFrame.new(0,0,0)
		Board.tw.C1 = CFrame.new(0,0,0)
		neckweld:remove()
		leftarmweld:remove()
		rightarmweld:remove()
		leftweld:remove()
		rightweld:remove()
		neck.Part1 = head
		rightshoulder.Part1 = rightarm
		leftshoulder.Part1 = leftarm
		lefthip.Part1 = leftleg
		righthip.Part1 = rightleg
		script.Parent.Transparency = 0
		script.Parent.Parent.TrickBoard.Transparency = 1
	elseif tricktype == "kickflip" then
		script.Parent.Transparency = 1
		script.Parent.Parent.TrickBoard.Transparency = 0
		local lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
		local leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
		local righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
		local rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
		local rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
		local rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
		local leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
		local leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
		local neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
		local head = script.Parent.Parent.Parent:findFirstChild("Head")
		local Board = script.Parent.Parent.SkateboardPlatform
		lefthip.Part1 = nil
		righthip.Part1 = nil
		rightshoulder.Part1 = nil
		leftshoulder.Part1 = nil
		neck.Part1 = nil
		local headweld = Instance.new("Weld")
		local leftweld = Instance.new("Weld")
		local rightweld = Instance.new("Weld")
		local leftarmweld = Instance.new("Weld")
		local rightarmweld = Instance.new("Weld")
		local neckweld = Instance.new("Weld")
		leftarmweld.Parent = leftshoulder.Parent
		rightarmweld.Parent = rightshoulder.Parent
		leftweld.Parent = lefthip.Parent
		rightweld.Parent = righthip.Parent
		neckweld.Parent = neck.Parent
		leftarmweld.Part0 = rightarmweld.Parent
		rightarmweld.Part0 = rightarmweld.Parent
		leftweld.Part0 = leftweld.Parent
		rightweld.Part0 = rightweld.Parent
		neckweld.Part0 = neckweld.Parent
		leftarmweld.Part1 = leftarm
		rightarmweld.Part1 = rightarm
		leftweld.Part1 = leftleg
		rightweld.Part1 = rightleg
		neckweld.Part1 = head
		leftarmweld.Name = "Trick Arm Weld Left"
		rightarmweld.Name = "Trick Arm Weld Right"
		leftweld.Name = "Trick Weld Left"
		rightweld.Name = "Trick Weld Right"
		neckweld.Name = "Trick Head Weld"
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-45),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,2,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(30),0,0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-35),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,math.rad(10))
		rightweld.C1 = CFrame.new(-0.5,1.5,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(40),0,math.rad(50))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.1) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(-25),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(30),0,math.rad(30))
		rightweld.C1 = CFrame.new(-0.5,1,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(40),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,math.rad(100))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.2) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(-15),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.65,0.85,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,math.rad(50))
		rightweld.C1 = CFrame.new(-0.5,0.75,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(30),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(150))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.45,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(25))
		rightweld.C1 = CFrame.new(-0.5,0.5,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(200))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.55,0.1) * CFrame.fromEulerAnglesXYZ(math.rad(-5),0,0)
		rightweld.C1 = CFrame.new(-0.5,0.6,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(5),0,math.rad(250))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(25),math.rad(-20),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,0.95,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(300))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-10),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,1.65,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1.85,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(350))
		wait(0.0125)
		Board.tw.C0 = CFrame.new(0,0,0)
		Board.tw.C1 = CFrame.new(0,0,0)
		neckweld:remove()
		leftarmweld:remove()
		rightarmweld:remove()
		leftweld:remove()
		rightweld:remove()
		neck.Part1 = head
		rightshoulder.Part1 = rightarm
		leftshoulder.Part1 = leftarm
		lefthip.Part1 = leftleg
		righthip.Part1 = rightleg
		script.Parent.Transparency = 0
		script.Parent.Parent.TrickBoard.Transparency = 1
	elseif tricktype == "kickunder" then
		script.Parent.Transparency = 1
		script.Parent.Parent.TrickBoard.Transparency = 0
		local lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
		local leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
		local righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
		local rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
		local rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
		local rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
		local leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
		local leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
		local neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
		local head = script.Parent.Parent.Parent:findFirstChild("Head")
		local Board = script.Parent.Parent.SkateboardPlatform
		lefthip.Part1 = nil
		righthip.Part1 = nil
		rightshoulder.Part1 = nil
		leftshoulder.Part1 = nil
		neck.Part1 = nil
		local headweld = Instance.new("Weld")
		local leftweld = Instance.new("Weld")
		local rightweld = Instance.new("Weld")
		local leftarmweld = Instance.new("Weld")
		local rightarmweld = Instance.new("Weld")
		local neckweld = Instance.new("Weld")
		leftarmweld.Parent = leftshoulder.Parent
		rightarmweld.Parent = rightshoulder.Parent
		leftweld.Parent = lefthip.Parent
		rightweld.Parent = righthip.Parent
		neckweld.Parent = neck.Parent
		leftarmweld.Part0 = rightarmweld.Parent
		rightarmweld.Part0 = rightarmweld.Parent
		leftweld.Part0 = leftweld.Parent
		rightweld.Part0 = rightweld.Parent
		neckweld.Part0 = neckweld.Parent
		leftarmweld.Part1 = leftarm
		rightarmweld.Part1 = rightarm
		leftweld.Part1 = leftleg
		rightweld.Part1 = rightleg
		neckweld.Part1 = head
		leftarmweld.Name = "Trick Arm Weld Left"
		rightarmweld.Name = "Trick Arm Weld Right"
		leftweld.Name = "Trick Weld Left"
		rightweld.Name = "Trick Weld Right"
		neckweld.Name = "Trick Head Weld"
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-45),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,2,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(-25),math.rad(-50))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-35),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,math.rad(10))
		rightweld.C1 = CFrame.new(-0.5,1.8,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(40),math.rad(-50),math.rad(-100))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.1) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(-25),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-30),0,math.rad(30))
		rightweld.C1 = CFrame.new(-0.5,1,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(60),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(-75),math.rad(-150))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.2) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(-15),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.65,0.85,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,math.rad(50))
		rightweld.C1 = CFrame.new(-0.5,0.75,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(30),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-100),math.rad(-200))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.45,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-10),0,math.rad(25))
		rightweld.C1 = CFrame.new(-0.5,0.5,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(5),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(10),math.rad(-125),math.rad(-250))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.55,0.1) * CFrame.fromEulerAnglesXYZ(math.rad(5),0,0)
		rightweld.C1 = CFrame.new(-0.5,0.6,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(5),math.rad(-150),math.rad(-300))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(25),math.rad(-20),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,0.95,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-175),math.rad(-350))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-40),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,1.65,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1.85,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,0,0)
		wait(0.0125)
		Board.tw.C0 = CFrame.new(0,0,0)
		Board.tw.C1 = CFrame.new(0,0,0)
		neckweld:remove()
		leftarmweld:remove()
		rightarmweld:remove()
		leftweld:remove()
		rightweld:remove()
		neck.Part1 = head
		rightshoulder.Part1 = rightarm
		leftshoulder.Part1 = leftarm
		lefthip.Part1 = leftleg
		righthip.Part1 = rightleg
		script.Parent.Transparency = 0
		script.Parent.Parent.TrickBoard.Transparency = 1
	elseif tricktype == "heelunder" then
		script.Parent.Transparency = 1
		script.Parent.Parent.TrickBoard.Transparency = 0
		local lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
		local leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
		local righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
		local rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
		local rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
		local rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
		local leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
		local leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
		local neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
		local head = script.Parent.Parent.Parent:findFirstChild("Head")
		local Board = script.Parent.Parent.SkateboardPlatform
		lefthip.Part1 = nil
		righthip.Part1 = nil
		rightshoulder.Part1 = nil
		leftshoulder.Part1 = nil
		neck.Part1 = nil
		local headweld = Instance.new("Weld")
		local leftweld = Instance.new("Weld")
		local rightweld = Instance.new("Weld")
		local leftarmweld = Instance.new("Weld")
		local rightarmweld = Instance.new("Weld")
		local neckweld = Instance.new("Weld")
		leftarmweld.Parent = leftshoulder.Parent
		rightarmweld.Parent = rightshoulder.Parent
		leftweld.Parent = lefthip.Parent
		rightweld.Parent = righthip.Parent
		neckweld.Parent = neck.Parent
		leftarmweld.Part0 = rightarmweld.Parent
		rightarmweld.Part0 = rightarmweld.Parent
		leftweld.Part0 = leftweld.Parent
		rightweld.Part0 = rightweld.Parent
		neckweld.Part0 = neckweld.Parent
		leftarmweld.Part1 = leftarm
		rightarmweld.Part1 = rightarm
		leftweld.Part1 = leftleg
		rightweld.Part1 = rightleg
		neckweld.Part1 = head
		leftarmweld.Name = "Trick Arm Weld Left"
		rightarmweld.Name = "Trick Arm Weld Right"
		leftweld.Name = "Trick Weld Left"
		rightweld.Name = "Trick Weld Right"
		neckweld.Name = "Trick Head Weld"
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-45),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,2,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-7.5))
		Board.tw.C0 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(25),math.rad(50))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-35),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,math.rad(10))
		rightweld.C1 = CFrame.new(-0.5,1.8,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-40),0,math.rad(-7.5))
		Board.tw.C0 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(40),math.rad(50),math.rad(100))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.1) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(-25),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(30),0,math.rad(30))
		rightweld.C1 = CFrame.new(-0.5,1,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-50),0,math.rad(-7.5))
		Board.tw.C0 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(75),math.rad(150))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.2) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(-15),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.65,0.85,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,math.rad(50))
		rightweld.C1 = CFrame.new(-0.5,0.75,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-30),0,math.rad(-7.5))
		Board.tw.C0 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(100),math.rad(200))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.45,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(25))
		rightweld.C1 = CFrame.new(-0.5,0.5,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,0)
		Board.tw.C0 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(10),math.rad(125),math.rad(250))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.55,0.1) * CFrame.fromEulerAnglesXYZ(math.rad(5),0,0)
		rightweld.C1 = CFrame.new(-0.5,0.6,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,0)
		Board.tw.C0 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(5),math.rad(150),math.rad(300))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(25),math.rad(-20),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,0.95,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C0 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(175),math.rad(350))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-40),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,1.65,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1.85,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C0 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,0,0)
		wait(0.0125)
		Board.tw.C0 = CFrame.new(0,0,0)
		Board.tw.C1 = CFrame.new(0,0,0)
		neckweld:remove()
		leftarmweld:remove()
		rightarmweld:remove()
		leftweld:remove()
		rightweld:remove()
		neck.Part1 = head
		rightshoulder.Part1 = rightarm
		leftshoulder.Part1 = leftarm
		lefthip.Part1 = leftleg
		righthip.Part1 = rightleg
		script.Parent.Transparency = 0
		script.Parent.Parent.TrickBoard.Transparency = 1
	elseif tricktype == "laserflip" then
		script.Parent.Transparency = 1
		script.Parent.Parent.TrickBoard.Transparency = 0
		local lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
		local leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
		local righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
		local rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
		local rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
		local rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
		local leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
		local leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
		local neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
		local head = script.Parent.Parent.Parent:findFirstChild("Head")
		local Board = script.Parent.Parent.SkateboardPlatform
		lefthip.Part1 = nil
		righthip.Part1 = nil
		rightshoulder.Part1 = nil
		leftshoulder.Part1 = nil
		neck.Part1 = nil
		local headweld = Instance.new("Weld")
		local leftweld = Instance.new("Weld")
		local rightweld = Instance.new("Weld")
		local leftarmweld = Instance.new("Weld")
		local rightarmweld = Instance.new("Weld")
		local neckweld = Instance.new("Weld")
		leftarmweld.Parent = leftshoulder.Parent
		rightarmweld.Parent = rightshoulder.Parent
		leftweld.Parent = lefthip.Parent
		rightweld.Parent = righthip.Parent
		neckweld.Parent = neck.Parent
		leftarmweld.Part0 = rightarmweld.Parent
		rightarmweld.Part0 = rightarmweld.Parent
		leftweld.Part0 = leftweld.Parent
		rightweld.Part0 = rightweld.Parent
		neckweld.Part0 = neckweld.Parent
		leftarmweld.Part1 = leftarm
		rightarmweld.Part1 = rightarm
		leftweld.Part1 = leftleg
		rightweld.Part1 = rightleg
		neckweld.Part1 = head
		leftarmweld.Name = "Trick Arm Weld Left"
		rightarmweld.Name = "Trick Arm Weld Right"
		leftweld.Name = "Trick Weld Left"
		rightweld.Name = "Trick Weld Right"
		neckweld.Name = "Trick Head Weld"
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-45),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-10),0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,2,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(50),math.rad(50))
		wait(0.0125)
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(7.5),math.rad(-40),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(5),0,0)
		rightweld.C1 = CFrame.new(-0.5,1.9,0.125) * CFrame.fromEulerAnglesXYZ(math.rad(-12.5),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(35),math.rad(75),math.rad(75))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-35),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,math.rad(10))
		rightweld.C1 = CFrame.new(-0.5,1.8,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-25),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(40),math.rad(100),math.rad(100))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.05) * CFrame.fromEulerAnglesXYZ(math.rad(17.5),math.rad(-30),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.775,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-47.5))
		leftarmweld.C1 = CFrame.new(1.5,0.775,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(47.5))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(25),0,math.rad(20))
		rightweld.C1 = CFrame.new(-0.5,1.8,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-37.5),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(-125),math.rad(-125))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.1) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(-25),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(30),0,math.rad(30))
		rightweld.C1 = CFrame.new(-0.5,1,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-50),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(150),math.rad(150))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.15) * CFrame.fromEulerAnglesXYZ(math.rad(25),math.rad(-20),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(25),0,math.rad(39.5))
		rightweld.C1 = CFrame.new(-0.5,1,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-37.5),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(17.5),math.rad(175),math.rad(175))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.2) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(-15),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.65,0.85,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,math.rad(50))
		rightweld.C1 = CFrame.new(-0.5,0.75,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(200),math.rad(200))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.25) * CFrame.fromEulerAnglesXYZ(math.rad(32.5),math.rad(-7.5),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.825,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-52.5))
		leftarmweld.C1 = CFrame.new(1.5,0.825,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(52.5))
		leftweld.C1 = CFrame.new(0.6,0.65,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(37.5))
		rightweld.C1 = CFrame.new(-0.5,0.625,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(-3.75))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(225),math.rad(225))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.45,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(25))
		rightweld.C1 = CFrame.new(-0.5,0.5,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(10),math.rad(250),math.rad(250))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.55,0.1) * CFrame.fromEulerAnglesXYZ(math.rad(5),0,0)
		rightweld.C1 = CFrame.new(-0.5,0.6,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-5),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(5),math.rad(300),math.rad(300))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(25),math.rad(-20),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,0.95,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(350),math.rad(350))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-40),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,1.65,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1.85,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,0,0)
		wait(0.0125)
		Board.tw.C0 = CFrame.new(0,0,0)
		Board.tw.C1 = CFrame.new(0,0,0)
		neckweld:remove()
		leftarmweld:remove()
		rightarmweld:remove()
		leftweld:remove()
		rightweld:remove()
		neck.Part1 = head
		rightshoulder.Part1 = rightarm
		leftshoulder.Part1 = leftarm
		lefthip.Part1 = leftleg
		righthip.Part1 = rightleg
		script.Parent.Transparency = 0
		script.Parent.Parent.TrickBoard.Transparency = 1
	elseif tricktype == "shuvit" then
		script.Parent.Transparency = 1
		script.Parent.Parent.TrickBoard.Transparency = 0
		local lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
		local leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
		local righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
		local rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
		local rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
		local rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
		local leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
		local leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
		local neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
		local head = script.Parent.Parent.Parent:findFirstChild("Head")
		local Board = script.Parent.Parent.SkateboardPlatform
		lefthip.Part1 = nil
		righthip.Part1 = nil
		rightshoulder.Part1 = nil
		leftshoulder.Part1 = nil
		neck.Part1 = nil
		local headweld = Instance.new("Weld")
		local leftweld = Instance.new("Weld")
		local rightweld = Instance.new("Weld")
		local leftarmweld = Instance.new("Weld")
		local rightarmweld = Instance.new("Weld")
		local neckweld = Instance.new("Weld")
		leftarmweld.Parent = leftshoulder.Parent
		rightarmweld.Parent = rightshoulder.Parent
		leftweld.Parent = lefthip.Parent
		rightweld.Parent = righthip.Parent
		neckweld.Parent = neck.Parent
		leftarmweld.Part0 = rightarmweld.Parent
		rightarmweld.Part0 = rightarmweld.Parent
		leftweld.Part0 = leftweld.Parent
		rightweld.Part0 = rightweld.Parent
		neckweld.Part0 = neckweld.Parent
		leftarmweld.Part1 = leftarm
		rightarmweld.Part1 = rightarm
		leftweld.Part1 = leftleg
		rightweld.Part1 = rightleg
		neckweld.Part1 = head
		leftarmweld.Name = "Trick Arm Weld Left"
		rightarmweld.Name = "Trick Arm Weld Right"
		leftweld.Name = "Trick Weld Left"
		rightweld.Name = "Trick Weld Right"
		neckweld.Name = "Trick Head Weld"
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-45),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,2,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(25),0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-35),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,1.8,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(40),math.rad(50),0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.1) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(-25),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,1,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-40),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(75),0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.2) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(-15),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.65,0.85,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,0.75,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-30),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(100),0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.45,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-5))
		rightweld.C1 = CFrame.new(-0.5,0.5,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(10),math.rad(125),0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.55,0.1) * CFrame.fromEulerAnglesXYZ(math.rad(5),0,0)
		rightweld.C1 = CFrame.new(-0.5,0.6,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-10),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(5),math.rad(150),0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(25),math.rad(-20),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,0.95,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,0.5,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(175),0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-40),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,1.65,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1.85,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,0,0)
		wait(0.0125)
		Board.tw.C0 = CFrame.new(0,0,0)
		Board.tw.C1 = CFrame.new(0,0,0)
		neckweld:remove()
		leftarmweld:remove()
		rightarmweld:remove()
		leftweld:remove()
		rightweld:remove()
		neck.Part1 = head
		rightshoulder.Part1 = rightarm
		leftshoulder.Part1 = leftarm
		lefthip.Part1 = leftleg
		righthip.Part1 = rightleg
		script.Parent.Transparency = 0
		script.Parent.Parent.TrickBoard.Transparency = 1
	elseif tricktype == "impossible" then
		script.Parent.Transparency = 1
		script.Parent.Parent.TrickBoard.Transparency = 0
		local lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
		local leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
		local righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
		local rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
		local rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
		local rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
		local leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
		local leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
		local neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
		local head = script.Parent.Parent.Parent:findFirstChild("Head")
		local Board = script.Parent.Parent.SkateboardPlatform
		lefthip.Part1 = nil
		righthip.Part1 = nil
		rightshoulder.Part1 = nil
		leftshoulder.Part1 = nil
		neck.Part1 = nil
		local headweld = Instance.new("Weld")
		local leftweld = Instance.new("Weld")
		local rightweld = Instance.new("Weld")
		local leftarmweld = Instance.new("Weld")
		local rightarmweld = Instance.new("Weld")
		local neckweld = Instance.new("Weld")
		leftarmweld.Parent = leftshoulder.Parent
		rightarmweld.Parent = rightshoulder.Parent
		leftweld.Parent = lefthip.Parent
		rightweld.Parent = righthip.Parent
		neckweld.Parent = neck.Parent
		leftarmweld.Part0 = rightarmweld.Parent
		rightarmweld.Part0 = rightarmweld.Parent
		leftweld.Part0 = leftweld.Parent
		rightweld.Part0 = rightweld.Parent
		neckweld.Part0 = neckweld.Parent
		leftarmweld.Part1 = leftarm
		rightarmweld.Part1 = rightarm
		leftweld.Part1 = leftleg
		rightweld.Part1 = rightleg
		neckweld.Part1 = head
		leftarmweld.Name = "Trick Arm Weld Left"
		rightarmweld.Name = "Trick Arm Weld Right"
		leftweld.Name = "Trick Weld Left"
		rightweld.Name = "Trick Weld Right"
		neckweld.Name = "Trick Head Weld"
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-45),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,2,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(40),0,0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-35),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(10))
		rightweld.C1 = CFrame.new(-0.5,1.5,0.25) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-20))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(50),0,0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.1) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(-25),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.75,1.25,0.1) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(10))
		rightweld.C1 = CFrame.new(-0.5,1,0.5) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(100),0,0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.2) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(-15),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.65,1.15,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(10))
		rightweld.C1 = CFrame.new(-0.5,0.75,0.5) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-35))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(150),0,0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.45,0.2) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,0.5,0.5) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-25))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(200),0,0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.55,0.1) * CFrame.fromEulerAnglesXYZ(math.rad(-5),0,0)
		rightweld.C1 = CFrame.new(-0.5,0.6,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-10),0,math.rad(-15))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(250),0,0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(25),math.rad(-20),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,0.95,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1,0.1) * CFrame.fromEulerAnglesXYZ(math.rad(-5),0,math.rad(-10))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(300),0,0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-40),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,1.65,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1.85,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(350),0,0)
		wait(0.0125)
		Board.tw.C0 = CFrame.new(0,0,0)
		Board.tw.C1 = CFrame.new(0,0,0)
		neckweld:remove()
		leftarmweld:remove()
		rightarmweld:remove()
		leftweld:remove()
		rightweld:remove()
		neck.Part1 = head
		rightshoulder.Part1 = rightarm
		leftshoulder.Part1 = leftarm
		lefthip.Part1 = leftleg
		righthip.Part1 = rightleg
		script.Parent.Transparency = 0
		script.Parent.Parent.TrickBoard.Transparency = 1	
	elseif tricktype == "hardflip" then
		script.Parent.Transparency = 1
		script.Parent.Parent.TrickBoard.Transparency = 0
		local lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
		local leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
		local righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
		local rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
		local rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
		local rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
		local leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
		local leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
		local neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
		local head = script.Parent.Parent.Parent:findFirstChild("Head")
		local Board = script.Parent.Parent.SkateboardPlatform
		lefthip.Part1 = nil
		righthip.Part1 = nil
		rightshoulder.Part1 = nil
		leftshoulder.Part1 = nil
		neck.Part1 = nil
		local headweld = Instance.new("Weld")
		local leftweld = Instance.new("Weld")
		local rightweld = Instance.new("Weld")
		local leftarmweld = Instance.new("Weld")
		local rightarmweld = Instance.new("Weld")
		local neckweld = Instance.new("Weld")
		leftarmweld.Parent = leftshoulder.Parent
		rightarmweld.Parent = rightshoulder.Parent
		leftweld.Parent = lefthip.Parent
		rightweld.Parent = righthip.Parent
		neckweld.Parent = neck.Parent
		leftarmweld.Part0 = rightarmweld.Parent
		rightarmweld.Part0 = rightarmweld.Parent
		leftweld.Part0 = leftweld.Parent
		rightweld.Part0 = rightweld.Parent
		neckweld.Part0 = neckweld.Parent
		leftarmweld.Part1 = leftarm
		rightarmweld.Part1 = rightarm
		leftweld.Part1 = leftleg
		rightweld.Part1 = rightleg
		neckweld.Part1 = head
		leftarmweld.Name = "Trick Arm Weld Left"
		rightarmweld.Name = "Trick Arm Weld Right"
		leftweld.Name = "Trick Weld Left"
		rightweld.Name = "Trick Weld Right"
		neckweld.Name = "Trick Head Weld"
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-45),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,2,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(30),0,0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-35),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,math.rad(10))
		rightweld.C1 = CFrame.new(-0.5,1.5,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(50),0,math.rad(-50))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(17.5),math.rad(-30),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-47.5))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(47.5))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-25),0,math.rad(20))
		rightweld.C1 = CFrame.new(-0.5,1.25,0.375) * CFrame.fromEulerAnglesXYZ(math.rad(30),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.3,0) * CFrame.fromEulerAnglesXYZ(math.rad(75),0,math.rad(-75))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.1) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(-25),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-30),0,math.rad(30))
		rightweld.C1 = CFrame.new(-0.5,1,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(40),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.4,0) * CFrame.fromEulerAnglesXYZ(math.rad(100),0,math.rad(-100))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.2) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(-15),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.65,0.85,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,math.rad(50))
		rightweld.C1 = CFrame.new(-0.5,0.75,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(30),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.6,0) * CFrame.fromEulerAnglesXYZ(math.rad(150),0,math.rad(-150))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.1) * CFrame.fromEulerAnglesXYZ(math.rad(27.5),math.rad(-7.5),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.65,1.05,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,math.rad(30))
		rightweld.C1 = CFrame.new(-0.5,0.75,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(30),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.7,0) * CFrame.fromEulerAnglesXYZ(math.rad(175),0,math.rad(-175))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.45,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-10),0,math.rad(25))
		rightweld.C1 = CFrame.new(-0.5,0.5,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,0)
		Board.tw.C1 = CFrame.new(0,0.8,0) * CFrame.fromEulerAnglesXYZ(math.rad(200),0,math.rad(-200))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(25),math.rad(-20),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,0.95,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,0)
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-40),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,1.65,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1.85,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,0,0)
		wait(0.0125)
		Board.tw.C0 = CFrame.new(0,0,0)
		Board.tw.C1 = CFrame.new(0,0,0)
		neckweld:remove()
		leftarmweld:remove()
		rightarmweld:remove()
		leftweld:remove()
		rightweld:remove()
		neck.Part1 = head
		rightshoulder.Part1 = rightarm
		leftshoulder.Part1 = leftarm
		lefthip.Part1 = leftleg
		righthip.Part1 = rightleg
		script.Parent.Transparency = 0
		script.Parent.Parent.TrickBoard.Transparency = 1	
	elseif tricktype == "360flip" then
		script.Parent.Transparency = 1
		script.Parent.Parent.TrickBoard.Transparency = 0
		local lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
		local leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
		local righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
		local rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
		local rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
		local rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
		local leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
		local leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
		local neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
		local head = script.Parent.Parent.Parent:findFirstChild("Head")
		local Board = script.Parent.Parent.SkateboardPlatform
		lefthip.Part1 = nil
		righthip.Part1 = nil
		rightshoulder.Part1 = nil
		leftshoulder.Part1 = nil
		neck.Part1 = nil
		local headweld = Instance.new("Weld")
		local leftweld = Instance.new("Weld")
		local rightweld = Instance.new("Weld")
		local leftarmweld = Instance.new("Weld")
		local rightarmweld = Instance.new("Weld")
		local neckweld = Instance.new("Weld")
		leftarmweld.Parent = leftshoulder.Parent
		rightarmweld.Parent = rightshoulder.Parent
		leftweld.Parent = lefthip.Parent
		rightweld.Parent = righthip.Parent
		neckweld.Parent = neck.Parent
		leftarmweld.Part0 = rightarmweld.Parent
		rightarmweld.Part0 = rightarmweld.Parent
		leftweld.Part0 = leftweld.Parent
		rightweld.Part0 = rightweld.Parent
		neckweld.Part0 = neckweld.Parent
		leftarmweld.Part1 = leftarm
		rightarmweld.Part1 = rightarm
		leftweld.Part1 = leftleg
		rightweld.Part1 = rightleg
		neckweld.Part1 = head
		leftarmweld.Name = "Trick Arm Weld Left"
		rightarmweld.Name = "Trick Arm Weld Right"
		leftweld.Name = "Trick Weld Left"
		rightweld.Name = "Trick Weld Right"
		neckweld.Name = "Trick Head Weld"
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-45),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,math.rad(-10))
		rightweld.C1 = CFrame.new(-0.5,2,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(-50),math.rad(-50))
		wait(0.0125)
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(7.5),math.rad(-40),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-5),0,0)
		rightweld.C1 = CFrame.new(-0.5,1.9,0.125) * CFrame.fromEulerAnglesXYZ(math.rad(12.5),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(35),math.rad(-75),math.rad(-75))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-35),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-45))
		leftarmweld.C1 = CFrame.new(1.5,0.75,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(45))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,math.rad(10))
		rightweld.C1 = CFrame.new(-0.5,1.8,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(25),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(40),math.rad(-100),math.rad(-100))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.05) * CFrame.fromEulerAnglesXYZ(math.rad(17.5),math.rad(-30),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.775,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-47.5))
		leftarmweld.C1 = CFrame.new(1.5,0.775,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(47.5))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-25),0,math.rad(20))
		rightweld.C1 = CFrame.new(-0.5,1.8,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(37.5),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(-125),math.rad(-125))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.1) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(-25),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-30),0,math.rad(30))
		rightweld.C1 = CFrame.new(-0.5,1,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(50),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(-150),math.rad(-150))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.15) * CFrame.fromEulerAnglesXYZ(math.rad(25),math.rad(-20),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.75,1.25,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-25),0,math.rad(39.5))
		rightweld.C1 = CFrame.new(-0.5,1,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(37.5),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(17.5),math.rad(-175),math.rad(-175))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.2) * CFrame.fromEulerAnglesXYZ(math.rad(30),math.rad(-15),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-50))
		leftarmweld.C1 = CFrame.new(1.5,0.8,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(50))
		leftweld.C1 = CFrame.new(0.65,0.85,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,math.rad(50))
		rightweld.C1 = CFrame.new(-0.5,0.75,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(20),0,math.rad(-7.5))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-200),math.rad(-200))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.25) * CFrame.fromEulerAnglesXYZ(math.rad(32.5),math.rad(-7.5),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.825,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-52.5))
		leftarmweld.C1 = CFrame.new(1.5,0.825,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(52.5))
		leftweld.C1 = CFrame.new(0.6,0.65,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(37.5))
		rightweld.C1 = CFrame.new(-0.5,0.625,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-3.75))
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-225),math.rad(-225))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.45,0.2) * CFrame.fromEulerAnglesXYZ(math.rad(-10),0,math.rad(25))
		rightweld.C1 = CFrame.new(-0.5,0.5,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(10),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(10),math.rad(-250),math.rad(-250))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(35),0,0)
		rightarmweld.C1 = CFrame.new(-1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-55))
		leftarmweld.C1 = CFrame.new(1.5,0.85,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(55))
		leftweld.C1 = CFrame.new(0.55,0.55,0.1) * CFrame.fromEulerAnglesXYZ(math.rad(5),0,0)
		rightweld.C1 = CFrame.new(-0.5,0.6,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(5),0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(math.rad(5),math.rad(-300),math.rad(-300))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(25),math.rad(-20),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,0.95,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-350),math.rad(-350))
		wait(0.0125)
		neckweld.C1 = CFrame.new(0,-1.5,-0.3) * CFrame.fromEulerAnglesXYZ(math.rad(15),math.rad(-40),0)
		rightarmweld.C1 = CFrame.new(-1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-60))
		leftarmweld.C1 = CFrame.new(1.5,0.9,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(60))
		leftweld.C1 = CFrame.new(0.55,1.65,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		rightweld.C1 = CFrame.new(-0.5,1.85,0.1) * CFrame.fromEulerAnglesXYZ(0,0,0)
		Board.tw.C1 = CFrame.new(0,0.2,0) * CFrame.fromEulerAnglesXYZ(0,0,0)
		wait(0.0125)
		Board.tw.C0 = CFrame.new(0,0,0)
		Board.tw.C1 = CFrame.new(0,0,0)	
		neckweld:Destroy()
		leftarmweld:Destroy()
		rightarmweld:Destroy()
		leftweld:Destroy()
		rightweld:Destroy()
		neck.Part1 = head
		rightshoulder.Part1 = rightarm
		leftshoulder.Part1 = leftarm
		lefthip.Part1 = leftleg
		righthip.Part1 = rightleg
		script.Parent.Transparency = 0
		script.Parent.Parent.TrickBoard.Transparency = 1
	end
end
script.Parent.Remotes.Trick.OnServerEvent:Connect(trick)

local function grab(player,grabtype,mode)
	if grabtype == "bs" then
		if mode == true then
			script.Parent.Transparency = 1
			script.Parent.Parent.TrickBoard.Transparency = 0
			lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
			leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
			righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
			rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
			rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
			rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
			leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
			leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
			neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
			head = script.Parent.Parent.Parent:findFirstChild("Head")
			Board = script.Parent.Parent.SkateboardPlatform
			lefthip.Part1 = nil
			righthip.Part1 = nil
			rightshoulder.Part1 = nil
			leftweld = Instance.new("Weld")
			rightweld = Instance.new("Weld")
			rightarmweld = Instance.new("Weld")
			rightarmweld.Parent = rightshoulder.Parent
			leftweld.Parent = lefthip.Parent
			rightweld.Parent = righthip.Parent
			rightarmweld.Part0 = rightarmweld.Parent
			leftweld.Part0 = leftweld.Parent
			rightweld.Part0 = rightweld.Parent
			rightarmweld.Part1 = rightarm
			leftweld.Part1 = leftleg
			rightweld.Part1 = rightleg
			rightarmweld.Name = "Trick Arm Weld Right"
			leftweld.Name = "Trick Weld Left"
			rightweld.Name = "Trick Weld Right"
			rightarmweld.C1 = CFrame.new(-1.25,0.125,0) * CFrame.fromEulerAnglesXYZ(math.rad(25),0,0)
			leftweld.C1 = CFrame.new(0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,-0.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(7.5),0)
			wait()
			rightarmweld.C1 = CFrame.new(-1,0,-0.5) * CFrame.fromEulerAnglesXYZ(math.rad(30),0,math.rad(30))
			leftweld.C1 = CFrame.new(0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			rightweld.C1 = CFrame.new(-0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			Board.tw.C0 = CFrame.new(0,-1.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(15),0)
		else
			leftweld = lefthip.Parent:FindFirstChild("Trick Weld Left")
			rightweld = lefthip.Parent:FindFirstChild("Trick Weld Right")
			rightarmweld = lefthip.Parent:FindFirstChild("Trick Arm Weld Right")
			rightarmweld.C1 = CFrame.new(-1.25,0,0) * CFrame.fromEulerAnglesXYZ(math.rad(25),0,0)
			leftweld.C1 = CFrame.new(0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,0.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(7.5),0)
			wait()
			rightarmweld.C1 = CFrame.new(-1.5,0,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			leftweld.C1 = CFrame.new(0.5,2,0) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,2,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,0,0) * CFrame.fromEulerAnglesXYZ(0,0,0)
			wait()
			Board.tw.C0 = CFrame.new(0,0,0)
			Board.tw.C1 = CFrame.new(0,0,0)
			rightarmweld:remove()
			leftweld:remove()
			rightweld:remove()
			rightshoulder.Part1 = rightarm
			lefthip.Part1 = leftleg
			righthip.Part1 = rightleg
			script.Parent.Transparency = 0
			script.Parent.Parent.TrickBoard.Transparency = 1
		end
	elseif grabtype == "fs" then
		if mode == true then
			lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
			leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
			righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
			rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
			rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
			rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
			leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
			leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
			neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
			head = script.Parent.Parent.Parent:findFirstChild("Head")
			Board = script.Parent.Parent.SkateboardPlatform
			lefthip.Part1 = nil
			righthip.Part1 = nil
			rightshoulder.Part1 = nil
			local leftweld = Instance.new("Weld")
			local rightweld = Instance.new("Weld")
			local rightarmweld = Instance.new("Weld")
			rightarmweld.Parent = rightshoulder.Parent
			leftweld.Parent = lefthip.Parent
			rightweld.Parent = righthip.Parent
			rightarmweld.Part0 = rightarmweld.Parent
			leftweld.Part0 = leftweld.Parent
			rightweld.Part0 = rightweld.Parent
			rightarmweld.Part1 = rightarm
			leftweld.Part1 = leftleg
			rightweld.Part1 = rightleg
			rightarmweld.Name = "Trick Arm Weld Right"
			leftweld.Name = "Trick Weld Left"
			rightweld.Name = "Trick Weld Right"
			rightarmweld.C1 = CFrame.new(-1.25,0.125,0) * CFrame.fromEulerAnglesXYZ(math.rad(-25),0,0)
			leftweld.C1 = CFrame.new(0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,-0.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(7.5),0)
			wait(0.0125)
			rightarmweld.C1 = CFrame.new(-1,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-30),0,math.rad(30))
			leftweld.C1 = CFrame.new(0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			rightweld.C1 = CFrame.new(-0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			Board.tw.C0 = CFrame.new(0,-1.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(15),0)
			script.Parent.Transparency = 1
			script.Parent.Parent.TrickBoard.Transparency = 0
		else
			leftweld = lefthip.Parent:FindFirstChild("Trick Weld Left")
			rightweld = lefthip.Parent:FindFirstChild("Trick Weld Right")
			rightarmweld = lefthip.Parent:FindFirstChild("Trick Arm Weld Right")
			rightarmweld.C1 = CFrame.new(-1.25,0.125,0) * CFrame.fromEulerAnglesXYZ(math.rad(-25),0,0)
			leftweld.C1 = CFrame.new(0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,0.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(7.5),0)
			wait(0.0125)
			rightarmweld.C1 = CFrame.new(-1.5,0,0) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,0)
			leftweld.C1 = CFrame.new(0.5,2,0) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,2,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,0,0) * CFrame.fromEulerAnglesXYZ(0,0,0)
			wait()
			Board.tw.C0 = CFrame.new(0,0,0)
			Board.tw.C1 = CFrame.new(0,0,0)	
			rightarmweld:remove()
			leftweld:remove()
			rightweld:remove()
			rightshoulder.Part1 = rightarm
			lefthip.Part1 = leftleg
			righthip.Part1 = rightleg
			script.Parent.Transparency = 0
			script.Parent.Parent.TrickBoard.Transparency = 1
		end
	elseif grabtype == "crossbone" then
		if mode == true then
			script.Parent.Transparency = 1
			script.Parent.Parent.TrickBoard.Transparency = 0
			lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
			leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
			righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
			rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
			rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
			rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
			leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
			leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
			neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
			head = script.Parent.Parent.Parent:findFirstChild("Head")
			Board = script.Parent.Parent.SkateboardPlatform
			lefthip.Part1 = nil
			righthip.Part1 = nil
			rightshoulder.Part1 = nil
			local leftweld = Instance.new("Weld")
			local rightweld = Instance.new("Weld")
			local rightarmweld = Instance.new("Weld")
			rightarmweld.Parent = rightshoulder.Parent
			leftweld.Parent = lefthip.Parent
			rightweld.Parent = righthip.Parent
			rightarmweld.Part0 = rightarmweld.Parent
			leftweld.Part0 = leftweld.Parent
			rightweld.Part0 = rightweld.Parent
			rightarmweld.Part1 = rightarm
			leftweld.Part1 = leftleg
			rightweld.Part1 = rightleg
			rightarmweld.Name = "Trick Arm Weld Right"
			leftweld.Name = "Trick Weld Left"
			rightweld.Name = "Trick Weld Right"
			rightarmweld.C1 = CFrame.new(-1.25,0.125,0) * CFrame.fromEulerAnglesXYZ(math.rad(-7.5),0,0)
			leftweld.C1 = CFrame.new(0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,0.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-7.5),0)
			wait(0.0125)
			rightarmweld.C1 = CFrame.new(-1,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(5))
			leftweld.C1 = CFrame.new(0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			rightweld.C1 = CFrame.new(-0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			Board.tw.C0 = CFrame.new(0,-0.73,0) * CFrame.fromEulerAnglesXYZ(math.rad(10),math.rad(-15),0)
			wait(0.0125)
			rightarmweld.C1 = CFrame.new(-0.5,0.5,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,math.rad(10))
			leftweld.C1 = CFrame.new(0.85,1.05,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-15))
			rightweld.C1 = CFrame.new(-0.5,0.425,0.5) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(-35))
			Board.tw.C0 = CFrame.new(0,-0.73,-0.75) * CFrame.fromEulerAnglesXYZ(math.rad(25),math.rad(-22.5),0)
			wait(0.0125)
			rightarmweld.C1 = CFrame.new(-0.5,0.5,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,math.rad(10))
			leftweld.C1 = CFrame.new(0.45,1.85,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(5),0,math.rad(15))
			rightweld.C1 = CFrame.new(-0.35,0.55,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(-35))
			Board.tw.C0 = CFrame.new(-0.65,-0.73,-0.75) * CFrame.fromEulerAnglesXYZ(math.rad(40),math.rad(-30),0)
		else
			leftweld = lefthip.Parent:FindFirstChild("Trick Weld Left")
			rightweld = lefthip.Parent:FindFirstChild("Trick Weld Right")
			rightarmweld = lefthip.Parent:FindFirstChild("Trick Arm Weld Right")
			rightarmweld.C1 = CFrame.new(-1,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(5))
			leftweld.C1 = CFrame.new(0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			rightweld.C1 = CFrame.new(-0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			Board.tw.C0 = CFrame.new(0,-1.75,0) * CFrame.fromEulerAnglesXYZ(math.rad(-10),math.rad(15),0)
			wait(0.0125)
			rightarmweld.C1 = CFrame.new(-1.25,0.125,0) * CFrame.fromEulerAnglesXYZ(math.rad(-7.5),0,0)
			leftweld.C1 = CFrame.new(0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,-0.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(7.5),0)
			wait(0.0125)
			Board.tw.C0 = CFrame.new(0,0,0)
			Board.tw.C1 = CFrame.new(0,0,0)	
			rightarmweld:remove()
			leftweld:remove()
			rightweld:remove()
			rightshoulder.Part1 = rightarm
			lefthip.Part1 = leftleg
			righthip.Part1 = rightleg
			script.Parent.Transparency = 0
			script.Parent.Parent.TrickBoard.Transparency = 1
		end
	elseif grabtype == "japan" then
		if mode == true then 
			lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
			leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
			righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
			rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
			rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
			rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
			leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
			leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
			neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
			head = script.Parent.Parent.Parent:findFirstChild("Head")
			Board = script.Parent.Parent.SkateboardPlatform
			script.Parent.Transparency = 1
			script.Parent.Parent.TrickBoard.Transparency = 0
			lefthip.Part1 = nil
			righthip.Part1 = nil
			rightshoulder.Part1 = nil
			local leftweld = Instance.new("Weld")
			local rightweld = Instance.new("Weld")
			local rightarmweld = Instance.new("Weld")
			rightarmweld.Parent = rightshoulder.Parent
			leftweld.Parent = lefthip.Parent
			rightweld.Parent = righthip.Parent
			rightarmweld.Part0 = rightarmweld.Parent
			leftweld.Part0 = leftweld.Parent
			rightweld.Part0 = rightweld.Parent
			rightarmweld.Part1 = rightarm
			leftweld.Part1 = leftleg
			rightweld.Part1 = rightleg
			rightarmweld.Name = "Trick Arm Weld Right"
			leftweld.Name = "Trick Weld Left"
			rightweld.Name = "Trick Weld Right"
			rightarmweld.C1 = CFrame.new(-1.25,0.125,0) * CFrame.fromEulerAnglesXYZ(math.rad(-7.5),0,0)
			leftweld.C1 = CFrame.new(0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,-0.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(7.5),0)
			wait()
			rightarmweld.C1 = CFrame.new(-1,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(5))
			leftweld.C1 = CFrame.new(0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			rightweld.C1 = CFrame.new(-0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			Board.tw.C0 = CFrame.new(0,-1.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(-10),math.rad(15),0)
			wait()
			rightarmweld.C1 = CFrame.new(-0.5,0.5,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,math.rad(10))
			leftweld.C1 = CFrame.new(0.85,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-15))
			rightweld.C1 = CFrame.new(-0.5,0.3,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-35))
			Board.tw.C0 = CFrame.new(0,-1.5,-0.75) * CFrame.fromEulerAnglesXYZ(math.rad(20),math.rad(-30),0)
		else
			leftweld = lefthip.Parent:FindFirstChild("Trick Weld Left")
			rightweld = lefthip.Parent:FindFirstChild("Trick Weld Right")
			rightarmweld = lefthip.Parent:FindFirstChild("Trick Arm Weld Right")
			rightarmweld.C1 = CFrame.new(-1,-0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(5))
			leftweld.C1 = CFrame.new(0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			rightweld.C1 = CFrame.new(-0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			Board.tw.C0 = CFrame.new(0,-1.75,0) * CFrame.fromEulerAnglesXYZ(math.rad(-10),math.rad(15),0)
			wait()
			rightarmweld.C1 = CFrame.new(-1.25,0.125,0) * CFrame.fromEulerAnglesXYZ(math.rad(-7.5),0,0)
			leftweld.C1 = CFrame.new(0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,-0.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(7.5),0)
			wait()
			Board.tw.C0 = CFrame.new(0,0,0)
			Board.tw.C1 = CFrame.new(0,0,0)	
			rightarmweld:remove()
			leftweld:remove()
			rightweld:remove()
			rightshoulder.Part1 = rightarm
			lefthip.Part1 = leftleg
			righthip.Part1 = rightleg
			script.Parent.Transparency = 0
			script.Parent.Parent.TrickBoard.Transparency = 1
		end
	elseif grabtype == "melon" then
		if mode == true then
			script.Parent.Transparency = 1
			script.Parent.Parent.TrickBoard.Transparency = 0
			lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
			leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
			righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
			rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
			rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
			rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
			leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
			leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
			neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
			head = script.Parent.Parent.Parent:findFirstChild("Head")
			Board = script.Parent.Parent.SkateboardPlatform
			lefthip.Part1 = nil
			righthip.Part1 = nil
			rightshoulder.Part1 = nil
			local leftweld = Instance.new("Weld")
			local rightweld = Instance.new("Weld")
			local rightarmweld = Instance.new("Weld")
			rightarmweld.Parent = rightshoulder.Parent
			leftweld.Parent = lefthip.Parent
			rightweld.Parent = righthip.Parent
			rightarmweld.Part0 = rightarmweld.Parent
			leftweld.Part0 = leftweld.Parent
			rightweld.Part0 = rightweld.Parent
			rightarmweld.Part1 = rightarm
			leftweld.Part1 = leftleg
			rightweld.Part1 = rightleg
			rightarmweld.Name = "Trick Arm Weld Right"
			leftweld.Name = "Trick Weld Left"
			rightweld.Name = "Trick Weld Right"
			rightarmweld.C1 = CFrame.new(-1.25,0.125,0) * CFrame.fromEulerAnglesXYZ(math.rad(-7.5),0,0)
			leftweld.C1 = CFrame.new(0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,-0.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-7.5),0)
			wait()
			rightarmweld.C1 = CFrame.new(-1,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(5))
			leftweld.C1 = CFrame.new(0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			rightweld.C1 = CFrame.new(-0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			Board.tw.C0 = CFrame.new(0,-1.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(-15),0)
			wait()
			rightarmweld.C1 = CFrame.new(-0.5,0.5,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-20),0,math.rad(10))
			leftweld.C1 = CFrame.new(-0.25,1.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(75))
			rightweld.C1 = CFrame.new(-0.75,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(35))
			Board.tw.C0 = CFrame.new(0,-1.75,1) * CFrame.fromEulerAnglesXYZ(math.rad(-5),math.rad(-15),0)
		else
			leftweld = lefthip.Parent:FindFirstChild("Trick Weld Left")
			rightweld = lefthip.Parent:FindFirstChild("Trick Weld Right")
			rightarmweld = lefthip.Parent:FindFirstChild("Trick Arm Weld Right")
			rightarmweld.C1 = CFrame.new(-1.25,0.125,0) * CFrame.fromEulerAnglesXYZ(math.rad(-25),0,0)
			leftweld.C1 = CFrame.new(0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,-0.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(7.5),0)
			wait()
			rightarmweld.C1 = CFrame.new(-1.5,0,0) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,0)
			leftweld.C1 = CFrame.new(0.5,2,0) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,2,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,0,0) * CFrame.fromEulerAnglesXYZ(0,0,0)
			wait()
			Board.tw.C0 = CFrame.new(0,0,0)
			Board.tw.C1 = CFrame.new(0,0,0)	
			rightarmweld:remove()
			leftweld:remove()
			rightweld:remove()
			rightshoulder.Part1 = rightarm
			lefthip.Part1 = leftleg
			righthip.Part1 = rightleg
			script.Parent.Transparency = 0
			script.Parent.Parent.TrickBoard.Transparency = 1
		end
	elseif grabtype == "method" then
		if mode == true then
			script.Parent.Transparency = 1
			script.Parent.Parent.TrickBoard.Transparency = 0
			lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
			leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
			righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
			rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
			rightshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Right Shoulder")
			rightarm = script.Parent.Parent.Parent:findFirstChild("Right Arm")
			leftshoulder = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
			leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
			neck = script.Parent.Parent.Parent.Torso:findFirstChild("Neck")
			head = script.Parent.Parent.Parent:findFirstChild("Head")
			Board = script.Parent.Parent.SkateboardPlatform
			lefthip.Part1 = nil
			righthip.Part1 = nil
			rightshoulder.Part1 = nil
			local leftweld = Instance.new("Weld")
			local rightweld = Instance.new("Weld")
			local rightarmweld = Instance.new("Weld")
			rightarmweld.Parent = rightshoulder.Parent
			leftweld.Parent = lefthip.Parent
			rightweld.Parent = righthip.Parent
			rightarmweld.Part0 = rightarmweld.Parent
			leftweld.Part0 = leftweld.Parent
			rightweld.Part0 = rightweld.Parent
			rightarmweld.Part1 = rightarm
			leftweld.Part1 = leftleg
			rightweld.Part1 = rightleg
			rightarmweld.Name = "Trick Arm Weld Right"
			leftweld.Name = "Trick Weld Left"
			rightweld.Name = "Trick Weld Right"
			rightarmweld.C1 = CFrame.new(-1.25,0.125,0) * CFrame.fromEulerAnglesXYZ(math.rad(25),0,0)
			leftweld.C1 = CFrame.new(0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,-0.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(7.5),0)
			wait()
			rightarmweld.C1 = CFrame.new(-1,0,-0.5) * CFrame.fromEulerAnglesXYZ(math.rad(30),0,math.rad(30))
			leftweld.C1 = CFrame.new(0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			rightweld.C1 = CFrame.new(-0.5,0.25,0.5) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			Board.tw.C0 = CFrame.new(0,-1.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(15),0)
			wait()
			rightarmweld.C1 = CFrame.new(-1,0.5,-0.75) * CFrame.fromEulerAnglesXYZ(math.rad(50),math.rad(20),math.rad(30))
			leftweld.C1 = CFrame.new(0.35, 0.25,0.75) * CFrame.fromEulerAnglesXYZ(math.rad(65),0,0)
			rightweld.C1 = CFrame.new(-0.35,0.25,0.75) * CFrame.fromEulerAnglesXYZ(math.rad(65),0,0)
			Board.tw.C0 = CFrame.new(-0.65,-1.35,0.5) * CFrame.fromEulerAnglesXYZ(0,math.rad(15),math.rad(-65))
		else
			leftweld = lefthip.Parent:FindFirstChild("Trick Weld Left")
			rightweld = lefthip.Parent:FindFirstChild("Trick Weld Right")
			rightarmweld = lefthip.Parent:FindFirstChild("Trick Arm Weld Right")
			rightarmweld.C1 = CFrame.new(-1.25,0,0) * CFrame.fromEulerAnglesXYZ(math.rad(25),0,0)
			leftweld.C1 = CFrame.new(0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,0.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,-0.75,0) * CFrame.fromEulerAnglesXYZ(0,math.rad(7.5),0)
			wait()
			rightarmweld.C1 = CFrame.new(-1.5,0,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			leftweld.C1 = CFrame.new(0.5,2,0) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,2,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,0,0) * CFrame.fromEulerAnglesXYZ(0,0,0)
			wait()
			Board.tw.C0 = CFrame.new(0,0,0)
			Board.tw.C1 = CFrame.new(0,0,0)	
			rightarmweld:remove()
			leftweld:remove()
			rightweld:remove()
			rightshoulder.Part1 = rightarm
			lefthip.Part1 = leftleg
			righthip.Part1 = rightleg
			script.Parent.Transparency = 0
			script.Parent.Parent.TrickBoard.Transparency = 1
		end
	elseif grabtype == "nofoot" then
		if mode == true then
			script.Parent.Transparency = 1
			script.Parent.Parent.TrickBoard.Transparency = 0
			leftarm = script.Parent.Parent.Parent:findFirstChild("Left Arm")
			leftsh = script.Parent.Parent.Parent.Torso:findFirstChild("Left Shoulder")
			lefthip = script.Parent.Parent.Parent.Torso:findFirstChild("Left Hip")
			leftleg = script.Parent.Parent.Parent:findFirstChild("Left Leg")
			righthip = script.Parent.Parent.Parent.Torso:findFirstChild("Right Hip")
			rightleg = script.Parent.Parent.Parent:findFirstChild("Right Leg")
			Board = script.Parent.Parent.SkateboardPlatform
			leftaw = Instance.new("Weld")
			leftweld = Instance.new("Weld")
			rightweld = Instance.new("Weld")
			leftsh.Part1 = nil	
			lefthip.Part1 = nil
			righthip.Part1 = nil	
			leftweld.Parent = lefthip.Parent
			leftaw.Parent = leftsh.Parent
			rightweld.Parent = righthip.Parent
			leftweld.Part0 = leftweld.Parent
			leftaw.Part0 = leftaw.Parent
			rightweld.Part0 = rightweld.Parent
			leftweld.Part1 = leftleg
			leftaw.Part1 = leftarm
			rightweld.Part1 = rightleg
			leftweld.Name = "Trick Weld Left"
			rightweld.Name = "Trick Weld Right"
			leftaw.Name = "Trick Arm Weld Left"
			leftaw.C1 = CFrame.new(0.75,1,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(30))
			leftweld.C1 = CFrame.new(0.5,1.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,0.45,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,-0.75,0) * CFrame.fromEulerAnglesXYZ(math.rad(-10),math.rad(7.5),0)
			wait()
			leftaw.C1 = CFrame.new(0.5,2,0) * CFrame.fromEulerAnglesXYZ(0,0,math.rad(90))
			leftweld.C1 = CFrame.new(0.5,1.9,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			rightweld.C1 = CFrame.new(-0.5,1.85,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,0)
			Board.tw.C0 = CFrame.new(3.725,-3.25,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(115),0,math.rad(90))
		else
			leftweld = lefthip.Parent:FindFirstChild("Trick Weld Left")
			rightweld = lefthip.Parent:FindFirstChild("Trick Weld Right")
			leftaw = lefthip.Parent:FindFirstChild("Trick Arm Weld Left")
			leftaw.C1 = CFrame.new(1.25,0,0.1) * CFrame.fromEulerAnglesXYZ(math.rad(-10),0,math.rad(-30))
			leftweld.C1 = CFrame.new(0.5,1.75,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,0.45,0.25) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,-0.75,0) * CFrame.fromEulerAnglesXYZ(math.rad(-10),math.rad(7.5),0)
			wait()
			leftweld.C1 = CFrame.new(0.5,2,0) * CFrame.fromEulerAnglesXYZ(math.rad(-15),0,math.rad(1))
			rightweld.C1 = CFrame.new(-0.5,2,0) * CFrame.fromEulerAnglesXYZ(math.rad(15),0,math.rad(-1))
			Board.tw.C0 = CFrame.new(0,0,0) * CFrame.fromEulerAnglesXYZ(0,0,0)
			wait()
			leftaw:remove()
			leftsh.Part1 = leftarm
			leftweld:remove()
			rightweld:remove()
			lefthip.Part1 = leftleg
			righthip.Part1 = rightleg
			script.Parent.Transparency = 0
			script.Parent.Parent.TrickBoard.Transparency = 1
		end
	end
end
script.Parent.Remotes.Grab.OnServerEvent:Connect(grab)

local function texid(player,id)
	script.Parent.SkateboardMesh.TextureId = id
	script.Parent.Parent.TrickBoard.Mesh.TextureId = id
	local texname = player.Name.."Tex"
	if game.ReplicatedStorage:FindFirstChild(texname) then
		game.ReplicatedStorage:WaitForChild(texname).Value = id
	else
		local texv = Instance.new("StringValue",game.ReplicatedStorage)
		texv.Name = texname
		texv.Value = id
	end
end
script.Parent.Remotes.Texture.OnServerEvent:Connect(texid)

local function sound(player,mode)
	if mode == "ollie1" then
		script.Parent.CruiseLoop:Stop()
		script.Parent.BoardOllie:Play()
	elseif mode == "ollie2" then
		script.Parent.BoardDrop:Play()
	elseif mode == "cruise1" then
		script.Parent.CruiseLoop:Play()
	elseif mode == "cruise2" then
		script.Parent.CruiseLoop:Stop()
	elseif mode == "stop1" then
		local v = Board.Velocity.magnitude
		local Slowest = 10
		local LowV = 0.05
		local TopV = 0.8
		if (v < Slowest) then
			return
		end
		script.Parent.BoardStop.Volume = math.min((((TopV - LowV) * (v / (40 - Slowest))) + LowV), 1)
		script.Parent.BoardStop:Play()
	end
end
script.Parent.Remotes.Sound.OnServerEvent:Connect(sound)

local function CruiseModify()
	local Velocity = Board.Velocity.magnitude
	local LowPitch = 0.85
	local TopPitch = 1.1
	local LowV = 0.1
	local TopV = 1
	if Velocity < 1 then
		script.Parent.CruiseLoop.Volume = 0
		return
	end
	script.Parent.CruiseLoop.Volume = math.min((((TopV - LowV) * (Velocity / 40)) + LowV), 1)
	script.Parent.CruiseLoop.Pitch = (((TopPitch - LowPitch) * (Velocity / 40)) + LowPitch)
end

game:GetService("RunService").Heartbeat:Connect(function()
	CruiseModify()
end)

Board = script.Parent
Model = Board.Parent

Players = game:GetService("Players")
Debris = game:GetService("Debris")

Remotes = Board:WaitForChild("Remotes")
ServerControl = Remotes:WaitForChild("Server")
ClientControl = Remotes:WaitForChild("Client")

SkateboardModule = require(script.Parent.MainModule)

Board:SetNetworkOwner(game.Players:GetPlayerFromCharacter(Model.Parent))--set network priority to player

local Character
local Player
local Humanoid

local SkateboardFunctions = SkateboardModule.ProgramSkateboard(
	{
		Skateboard = Model,
		Version = "Classic"
	}
)

ServerControl.OnServerInvoke = (function(player, Mode, Value)
	if Mode == "Equipped" then
		spawn(function() Equipped(Value) end)
	elseif Mode == "Unequipped" then
		spawn(function() Unequipped() end)
	elseif Mode == "KeyPress" then
		spawn(function()
			local Key = Value.Key
			local Down = Value.Down
			SkateboardFunctions.KeyPress(Key, Down)			
		end)
	end
	
	return true
end)



function InvokeClient(Mode, Value)
	local ClientReturn = nil
	pcall(function()
		ClientReturn = ClientControl:InvokeClient(Player, Mode, Value)
	end)
	return ClientReturn
end


function CheckIfAlive()
	return true -- (((Player and Player.Parent and Humanoid and Humanoid.Parent and Humanoid.Health > 0) and true) or false)
end

function Equipped(character)
	Character = character
	Player = Players:GetPlayerFromCharacter(Character)
	Humanoid = Character:FindFirstChildOfClass("Humanoid")
	
	
	SkateboardEquipped = true	
end

function Unequipped()
	Board.Velocity = Vector3.new(0, 0, 0)
	Board.RotVelocity = Vector3.new(0, 0, 0)
	SkateboardEquipped = false
end
