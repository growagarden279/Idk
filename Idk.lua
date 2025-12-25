-- Bauser Script | FULL FINAL FIXED FLY (X = GUI, Q = FLY)

-- ===== Services =====
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local RS = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

-- ===== GUI Parent =====
local parentGui
pcall(function() parentGui = gethui() end)
if not parentGui then parentGui = player:WaitForChild("PlayerGui") end

pcall(function()
	if parentGui:FindFirstChild("BauserGui") then
		parentGui.BauserGui:Destroy()
	end
end)

-- ===== ScreenGui =====
local gui = Instance.new("ScreenGui")
gui.Name = "BauserGui"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.Parent = parentGui
pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)

-- ===== Avatar opener =====
local avatarBtn = Instance.new("ImageButton", gui)
avatarBtn.Size = UDim2.fromOffset(52,52)
avatarBtn.Position = UDim2.new(0,16,0.5,-26)
avatarBtn.BackgroundTransparency = 1
avatarBtn.Image = Players:GetUserThumbnailAsync(
	player.UserId,
	Enum.ThumbnailType.HeadShot,
	Enum.ThumbnailSize.Size420x420
)
Instance.new("UICorner", avatarBtn).CornerRadius = UDim.new(1,0)

-- ===== Main Frame =====
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.fromOffset(420,280)
frame.Position = UDim2.new(0.5,-210,0.5,-140)
frame.BackgroundColor3 = Color3.fromRGB(18,18,32)
frame.Visible = false
frame.Active = true
Instance.new("UICorner", frame).CornerRadius = UDim.new(0,16)

-- ===== Drag =====
do
	local dragging, dragStart, startPos
	frame.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			dragStart = i.Position
			startPos = frame.Position
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
	end)
	UIS.InputChanged:Connect(function(i)
		if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
			local d = i.Position - dragStart
			frame.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + d.X,
				startPos.Y.Scale, startPos.Y.Offset + d.Y
			)
		end
	end)
end

-- ===== Top Bar =====
local top = Instance.new("Frame", frame)
top.Size = UDim2.fromOffset(420,36)
top.BackgroundColor3 = Color3.fromRGB(28,28,55)
Instance.new("UICorner", top).CornerRadius = UDim.new(0,16)

local title = Instance.new("TextLabel", top)
title.Size = UDim2.new(1,-60,1,0)
title.Position = UDim2.fromOffset(14,0)
title.BackgroundTransparency = 1
title.Text = "Bauser Script"
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextColor3 = Color3.new(1,1,1)
title.TextXAlignment = Enum.TextXAlignment.Left

local close = Instance.new("TextButton", top)
close.Size = UDim2.fromOffset(30,30)
close.Position = UDim2.new(1,-38,0,3)
close.Text = "✕"
close.Font = Enum.Font.GothamBold
close.TextSize = 18
close.BackgroundColor3 = Color3.fromRGB(180,60,60)
close.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", close).CornerRadius = UDim.new(1,0)

-- ===== Tabs =====
local tabs = Instance.new("Frame", frame)
tabs.Size = UDim2.fromOffset(420,30)
tabs.Position = UDim2.fromOffset(0,36)
tabs.BackgroundTransparency = 1

local function tabBtn(text,x)
	local b = Instance.new("TextButton", tabs)
	b.Size = UDim2.fromOffset(120,26)
	b.Position = UDim2.fromOffset(x,2)
	b.Text = text
	b.Font = Enum.Font.GothamBold
	b.TextSize = 14
	b.BackgroundColor3 = Color3.fromRGB(45,45,85)
	b.TextColor3 = Color3.new(1,1,1)
	Instance.new("UICorner", b)
	return b
end

local playerTab = tabBtn("Player",20)
local rttdTab   = tabBtn("RTTD",160)

-- ===== Pages =====
local function makePage()
	local f = Instance.new("ScrollingFrame", frame)
	f.Size = UDim2.new(1,0,1,-66)
	f.Position = UDim2.fromOffset(0,66)
	f.CanvasSize = UDim2.new(0,0,0,0)
	f.ScrollBarImageTransparency = 0.3
	f.BackgroundTransparency = 1

	local l = Instance.new("UIListLayout", f)
	l.Padding = UDim.new(0,10)
	l.HorizontalAlignment = Enum.HorizontalAlignment.Center
	l:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		f.CanvasSize = UDim2.new(0,0,0,l.AbsoluteContentSize.Y+10)
	end)

	return f
end

local playerPage = makePage()
local rttdPage   = makePage()
rttdPage.Visible = false

playerTab.MouseButton1Click:Connect(function()
	playerPage.Visible = true
	rttdPage.Visible = false
end)
rttdTab.MouseButton1Click:Connect(function()
	playerPage.Visible = false
	rttdPage.Visible = true
end)

-- ===== UI helpers =====
local function btn(parent,text)
	local b = Instance.new("TextButton", parent)
	b.Size = UDim2.fromOffset(360,36)
	b.Text = text
	b.Font = Enum.Font.GothamBold
	b.TextSize = 15
	b.BackgroundColor3 = Color3.fromRGB(55,55,100)
	b.TextColor3 = Color3.new(1,1,1)
	Instance.new("UICorner", b)
	return b
end

local function box(parent,ph)
	local b = Instance.new("TextBox", parent)
	b.Size = UDim2.fromOffset(360,36)
	b.PlaceholderText = ph
	b.Text = ""
	b.Font = Enum.Font.Gotham
	b.TextSize = 15
	b.BackgroundColor3 = Color3.fromRGB(35,35,70)
	b.TextColor3 = Color3.new(1,1,1)
	Instance.new("UICorner", b)
	return b
end

-- ================= PLAYER PAGE =================
local flyBtn = btn(playerPage,"Fly: OFF")
local flySpeedBox = box(playerPage,"Fly Speed")
local flySpeedBtn = btn(playerPage,"Apply Fly Speed")
local speedBox = box(playerPage,"WalkSpeed")
local speedBtn = btn(playerPage,"Apply Speed")
local jumpBox = box(playerPage,"JumpPower")
local jumpBtn = btn(playerPage,"Apply Jump")
local gravBox = box(playerPage,"Gravity")
local gravBtn = btn(playerPage,"Apply Gravity")
local camBtn = btn(playerPage,"Camera → Me")

-- ===== FIXED FLY =====
local flyOn = false
local flySpeed = 60
local bv, bg, conn

local function startFly()
	local c = player.Character
	if not c then return end
	local h = c:FindFirstChildOfClass("Humanoid")
	local r = c:FindFirstChild("HumanoidRootPart")
	if not h or not r then return end

	h.PlatformStand = true

	bv = Instance.new("BodyVelocity", r)
	bv.MaxForce = Vector3.new(1e9,1e9,1e9)

	bg = Instance.new("BodyGyro", r)
	bg.MaxTorque = Vector3.new(1e9,1e9,1e9)
	bg.P = 90000

	conn = RunService.RenderStepped:Connect(function()
		local move = h.MoveDirection
		if move.Magnitude > 0 then
			local look = camera.CFrame.LookVector
			local y = 0
			if math.abs(look.Y) > 0.15 then
				y = look.Y
			end
			local dir = Vector3.new(move.X, y, move.Z)
			bv.Velocity = dir.Unit * flySpeed
		else
			bv.Velocity = Vector3.zero
		end
		bg.CFrame = CFrame.lookAt(
			r.Position,
			r.Position + camera.CFrame.LookVector
		)
	end)
end

local function stopFly()
	if conn then conn:Disconnect() end
	if bv then bv:Destroy() end
	if bg then bg:Destroy() end
	local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if h then
		h.PlatformStand = false
		h:ChangeState(Enum.HumanoidStateType.Running)
	end
end

-- GUI Fly Button
flyBtn.MouseButton1Click:Connect(function()
	flyOn = not flyOn
	flyBtn.Text = flyOn and "Fly: ON" or "Fly: OFF"
	if flyOn then startFly() else stopFly() end
end)

-- Fly Speed
flySpeedBtn.MouseButton1Click:Connect(function()
	if tonumber(flySpeedBox.Text) then flySpeed = tonumber(flySpeedBox.Text) end
end)

-- Player stuff
speedBtn.MouseButton1Click:Connect(function()
	local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if h and tonumber(speedBox.Text) then h.WalkSpeed = tonumber(speedBox.Text) end
end)

jumpBtn.MouseButton1Click:Connect(function()
	local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if h and tonumber(jumpBox.Text) then
		h.UseJumpPower = true
		h.JumpPower = tonumber(jumpBox.Text)
	end
end)

gravBtn.MouseButton1Click:Connect(function()
	if tonumber(gravBox.Text) then workspace.Gravity = tonumber(gravBox.Text) end
end)

camBtn.MouseButton1Click:Connect(function()
	local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if h then camera.CameraSubject = h end
end)

-- ================= RTTD PAGE =================
local skipBtn = btn(rttdPage,"Skip: OFF")
local skip = false

skipBtn.MouseButton1Click:Connect(function()
	skip = not skip
	skipBtn.Text = skip and "Skip: ON" or "Skip: OFF"
	if skip then
		task.spawn(function()
			while skip do
				pcall(function()
					RS:WaitForChild("Events"):WaitForChild("VoteSkip"):FireServer()
				end)
				task.wait(0.15)
			end
		end)
	end
end)

-- ===== Open / Close =====
avatarBtn.MouseButton1Click:Connect(function()
	frame.Visible = not frame.Visible
end)

-- ===== PC KEYBINDS =====
UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end

	if input.KeyCode == Enum.KeyCode.X then
		frame.Visible = not frame.Visible
	end

	if input.KeyCode == Enum.KeyCode.Q then
		flyOn = not flyOn
		flyBtn.Text = flyOn and "Fly: ON" or "Fly: OFF"
		if flyOn then startFly() else stopFly() end
	end
end)

close.MouseButton1Click:Connect(function()
	gui:Destroy()
end)
