-- Client_v0_1.lua (Bản sạch hoàn chỉnh - nghiaDZ + nút X đỏ + Fix Lag V2/V3/V4)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Tránh tạo trùng GUI khi chạy lại qua loadstring
local GUI_NAME = "ClientDemoV01"
local parentTarget = (pcall(function() return CoreGui end) and CoreGui) or playerGui
local oldGui = parentTarget:FindFirstChild(GUI_NAME)
if oldGui then
	oldGui:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = GUI_NAME
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = parentTarget

-- Nút tròn đen nhỏ có chữ "N" (xoay tại chỗ)
local toggleBtn = Instance.new("ImageButton")
toggleBtn.Name = "ToggleN"
toggleBtn.Size = UDim2.fromOffset(44, 44)
toggleBtn.Position = UDim2.new(0, 18, 0, 70)
toggleBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
toggleBtn.BorderSizePixel = 0
toggleBtn.AutoButtonColor = false
toggleBtn.Parent = screenGui

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(1, 0)
btnCorner.Parent = toggleBtn

local btnStroke = Instance.new("UIStroke")
btnStroke.Color = Color3.fromRGB(70, 70, 80)
btnStroke.Thickness = 1
btnStroke.Parent = toggleBtn

local labelN = Instance.new("TextLabel")
labelN.Size = UDim2.fromScale(1, 1)
labelN.BackgroundTransparency = 1
labelN.Text = "N"
labelN.TextColor3 = Color3.fromRGB(255, 255, 255)
labelN.Font = Enum.Font.GothamBold
labelN.TextSize = 20
labelN.Parent = toggleBtn

-- Bảng đen hình chữ nhật đứng (tỉ lệ rộng : cao ~ 1 : 2)
local panel = Instance.new("Frame")
panel.Name = "VerticalPanel"
panel.Size = UDim2.fromOffset(190, 380)
panel.Position = UDim2.new(0, 76, 0, 70)
panel.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
panel.BorderSizePixel = 0
panel.Active = true
panel.Draggable = true
panel.Parent = screenGui

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 12)
panelCorner.Parent = panel

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(55, 55, 65)
panelStroke.Thickness = 1
panelStroke.Parent = panel

-- Chữ tiêu đề màu vàng, đặt cao hơn
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -36, 0, 24)
statusLabel.Position = UDim2.new(0, 10, 0, 4)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "nghiaDZ"
statusLabel.TextColor3 = Color3.fromRGB(255, 220, 40)
statusLabel.Font = Enum.Font.GothamBold
statusLabel.TextSize = 15
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = panel

-- Nút tròn đỏ nhỏ chữ "X" ở góc trên bên phải bảng
local closeBtn = Instance.new("TextButton")
closeBtn.Name = "CloseX"
closeBtn.Size = UDim2.fromOffset(16, 16)
closeBtn.Position = UDim2.new(1, -24, 0, 8)
closeBtn.BackgroundColor3 = Color3.fromRGB(220, 38, 38)
closeBtn.BorderSizePixel = 0
closeBtn.AutoButtonColor = false
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 10
closeBtn.Parent = panel

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(1, 0)
closeCorner.Parent = closeBtn

-- Hàng Fix Lag (bo góc mềm + nút bật/tắt đỏ/xanh + nút bánh răng)
local fixRow = Instance.new("Frame")
fixRow.Name = "FixLagRow"
fixRow.Size = UDim2.new(1, -16, 0, 34)
fixRow.Position = UDim2.new(0, 8, 0, 40)
fixRow.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
fixRow.BorderSizePixel = 0
fixRow.Parent = panel

local fixRowCorner = Instance.new("UICorner")
fixRowCorner.CornerRadius = UDim.new(0, 10)
fixRowCorner.Parent = fixRow

local fixRowStroke = Instance.new("UIStroke")
fixRowStroke.Color = Color3.fromRGB(65, 65, 76)
fixRowStroke.Thickness = 1
fixRowStroke.Parent = fixRow

local fixLabel = Instance.new("TextLabel")
fixLabel.Size = UDim2.new(1, -76, 1, 0)
fixLabel.Position = UDim2.new(0, 10, 0, 0)
fixLabel.BackgroundTransparency = 1
fixLabel.Text = "Fix Lag"
fixLabel.TextColor3 = Color3.fromRGB(240, 240, 245)
fixLabel.Font = Enum.Font.GothamBold
fixLabel.TextSize = 13
fixLabel.TextXAlignment = Enum.TextXAlignment.Left
fixLabel.Parent = fixRow

local COLOR_OFF = Color3.fromRGB(210, 45, 45)
local COLOR_ON = Color3.fromRGB(40, 185, 95)

local fixToggleBtn = Instance.new("TextButton")
fixToggleBtn.Name = "FixLagToggle"
fixToggleBtn.Size = UDim2.fromOffset(36, 22)
fixToggleBtn.Position = UDim2.new(1, -68, 0.5, -11)
fixToggleBtn.BackgroundColor3 = COLOR_OFF
fixToggleBtn.BorderSizePixel = 0
fixToggleBtn.AutoButtonColor = false
fixToggleBtn.Text = ""
fixToggleBtn.Parent = fixRow

local fixToggleCorner = Instance.new("UICorner")
fixToggleCorner.CornerRadius = UDim.new(0, 7)
fixToggleCorner.Parent = fixToggleBtn

local gearBtn = Instance.new("TextButton")
gearBtn.Name = "FixLagGear"
gearBtn.Size = UDim2.fromOffset(24, 24)
gearBtn.Position = UDim2.new(1, -28, 0.5, -12)
gearBtn.BackgroundColor3 = Color3.fromRGB(36, 36, 42)
gearBtn.BorderSizePixel = 0
gearBtn.AutoButtonColor = false
gearBtn.Text = "⚙"
gearBtn.TextColor3 = Color3.fromRGB(235, 235, 240)
gearBtn.Font = Enum.Font.GothamBold
gearBtn.TextSize = 14
gearBtn.Parent = fixRow

local gearCorner = Instance.new("UICorner")
gearCorner.CornerRadius = UDim.new(0, 7)
gearCorner.Parent = gearBtn

-- Bảng GUI đen nhỏ (~1/3 bảng lớn) chứa V2, V3, V4
local subPanel = Instance.new("Frame")
subPanel.Name = "FixLagSubPanel"
subPanel.Size = UDim2.fromOffset(132, 126)
subPanel.Position = UDim2.new(1, 8, 0, 40)
subPanel.BackgroundColor3 = Color3.fromRGB(14, 14, 17)
subPanel.BorderSizePixel = 0
subPanel.Visible = false
subPanel.Parent = panel

local subCorner = Instance.new("UICorner")
subCorner.CornerRadius = UDim.new(0, 10)
subCorner.Parent = subPanel

local subStroke = Instance.new("UIStroke")
subStroke.Color = Color3.fromRGB(65, 65, 76)
subStroke.Thickness = 1
subStroke.Parent = subPanel

local modeButtons = {}
local modes = { "V2", "V3", "V4" }

for idx, modeName in ipairs(modes) do
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -14, 0, 32)
	row.Position = UDim2.new(0, 7, 0, 8 + (idx - 1) * 37)
	row.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
	row.BorderSizePixel = 0
	row.Parent = subPanel

	local rowCorner = Instance.new("UICorner")
	rowCorner.CornerRadius = UDim.new(0, 8)
	rowCorner.Parent = row

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -48, 1, 0)
	lbl.Position = UDim2.new(0, 8, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = "Fix Lag " .. modeName
	lbl.TextColor3 = Color3.fromRGB(235, 235, 240)
	lbl.Font = Enum.Font.GothamSemibold
	lbl.TextSize = 11
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = row

	local btn = Instance.new("TextButton")
	btn.Name = "Mode_" .. modeName
	btn.Size = UDim2.fromOffset(34, 20)
	btn.Position = UDim2.new(1, -40, 0.5, -10)
	btn.BackgroundColor3 = COLOR_OFF
	btn.BorderSizePixel = 0
	btn.AutoButtonColor = false
	btn.Text = ""
	btn.Parent = row

	local btnC = Instance.new("UICorner")
	btnC.CornerRadius = UDim.new(0, 6)
	btnC.Parent = btn

	modeButtons[modeName] = btn
end

-- Lưu trạng thái đồ họa ban đầu để khôi phục khi tắt Fix Lag
local savedState = nil
local fixEnabled = false
local activeMode = nil -- nil | "V2" | "V3" | "V4"
local effectConnections = {}

local function clearEffectConnections()
	for _, conn in ipairs(effectConnections) do
		conn:Disconnect()
	end
	table.clear(effectConnections)
end

local function captureInitialState()
	if savedState then
		return
	end

	local parts = {}
	local particles = {}
	local postEffects = {}

	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("BasePart") then
			parts[obj] = {
				Material = obj.Material,
				Color = obj.Color,
				CastShadow = obj.CastShadow,
			}
		elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
			particles[obj] = {
				Enabled = obj.Enabled,
				Rate = obj:IsA("ParticleEmitter") and obj.Rate or nil,
			}
		end
	end

	for _, obj in ipairs(Lighting:GetChildren()) do
		if obj:IsA("PostEffect") or obj:IsA("Atmosphere") then
			postEffects[obj] = {
				Enabled = (obj:IsA("PostEffect") and obj.Enabled) or nil,
				Parent = obj.Parent,
			}
		end
	end

	savedState = {
		GlobalShadows = Lighting.GlobalShadows,
		FogEnd = Lighting.FogEnd,
		FogStart = Lighting.FogStart,
		Brightness = Lighting.Brightness,
		ColorShift_Top = Lighting.ColorShift_Top,
		ColorShift_Bottom = Lighting.ColorShift_Bottom,
		Ambient = Lighting.Ambient,
		OutdoorAmbient = Lighting.OutdoorAmbient,
		parts = parts,
		particles = particles,
		postEffects = postEffects,
	}
end

local function restoreInitialState()
	clearEffectConnections()
	if not savedState then
		return
	end

	Lighting.GlobalShadows = savedState.GlobalShadows
	Lighting.FogEnd = savedState.FogEnd
	Lighting.FogStart = savedState.FogStart
	Lighting.Brightness = savedState.Brightness
	Lighting.ColorShift_Top = savedState.ColorShift_Top
	Lighting.ColorShift_Bottom = savedState.ColorShift_Bottom
	Lighting.Ambient = savedState.Ambient
	Lighting.OutdoorAmbient = savedState.OutdoorAmbient

	for obj, data in pairs(savedState.parts) do
		if obj and obj.Parent then
			obj.Material = data.Material
			obj.Color = data.Color
			obj.CastShadow = data.CastShadow
		end
	end

	for obj, data in pairs(savedState.particles) do
		if obj and obj.Parent then
			obj.Enabled = data.Enabled
			if data.Rate and obj:IsA("ParticleEmitter") then
				obj.Rate = data.Rate
			end
		end
	end

	for obj, data in pairs(savedState.postEffects) do
		if obj then
			if data.Parent then
				obj.Parent = data.Parent
			end
			if data.Enabled ~= nil and obj:IsA("PostEffect") then
				obj.Enabled = data.Enabled
			end
		end
	end

	for _, plr in ipairs(Players:GetPlayers()) do
		local char = plr.Character
		if char then
			for _, p in ipairs(char:GetDescendants()) do
				if p:IsA("BasePart") then
					p.LocalTransparencyModifier = 0
				end
			end
		end
	end
end

local function applyMode(mode)
	captureInitialState()
	clearEffectConnections()

	local neutralGray = Color3.fromRGB(165, 165, 170)
	local flatGray = Color3.fromRGB(128, 128, 128)

	if mode == "V2" then
		Lighting.GlobalShadows = false
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("BasePart") then
				obj.CastShadow = false
				local orig = savedState.parts[obj]
				if orig then
					obj.Color = orig.Color:Lerp(Color3.fromRGB(230, 230, 235), 0.35)
				end
			elseif obj:IsA("ParticleEmitter") then
				obj.Rate = math.max(1, math.floor(obj.Rate * 0.5))
			end
		end
	elseif mode == "V3" then
		Lighting.GlobalShadows = false
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("BasePart") then
				obj.CastShadow = false
				obj.Material = Enum.Material.SmoothPlastic
				local orig = savedState.parts[obj]
				if orig then
					obj.Color = orig.Color:Lerp(neutralGray, 0.8)
				end
			elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
				obj.Enabled = false
			end
		end
	elseif mode == "V4" then
		Lighting.GlobalShadows = false
		Lighting.FogStart = 1e6
		Lighting.FogEnd = 1e6
		Lighting.Brightness = 1
		Lighting.ColorShift_Top = flatGray
		Lighting.ColorShift_Bottom = flatGray
		Lighting.Ambient = flatGray
		Lighting.OutdoorAmbient = flatGray

		for _, obj in ipairs(Lighting:GetChildren()) do
			if obj:IsA("Atmosphere") then
				obj.Parent = nil
			elseif obj:IsA("PostEffect") then
				obj.Enabled = false
			end
		end

		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("BasePart") then
				obj.CastShadow = false
				obj.Material = Enum.Material.SmoothPlastic
				obj.Color = flatGray
			elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
				obj.Enabled = false
			end
		end

		local function freezePlayerAnim(plr)
			local char = plr.Character
			if not char then
				return
			end
			local hum = char:FindFirstChildOfClass("Humanoid")
			local animator = hum and hum:FindFirstChildOfClass("Animator")
			if animator then
				for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
					track:Stop(0)
				end
			end
		end

		for _, plr in ipairs(Players:GetPlayers()) do
			freezePlayerAnim(plr)
			table.insert(effectConnections, plr.CharacterAdded:Connect(function()
				task.wait(0.2)
				if fixEnabled and activeMode == "V4" then
					freezePlayerAnim(plr)
				end
			end))
		end
	end
end

local function refreshColors()
	fixToggleBtn.BackgroundColor3 = fixEnabled and COLOR_ON or COLOR_OFF
	for modeName, btn in pairs(modeButtons) do
		btn.BackgroundColor3 = (fixEnabled and activeMode == modeName) and COLOR_ON or COLOR_OFF
	end
end

local function setMode(modeName)
	activeMode = modeName
	fixEnabled = true
	refreshColors()
	applyMode(modeName)
end

fixToggleBtn.MouseButton1Click:Connect(function()
	if not fixEnabled then
		setMode(activeMode or "V2")
	else
		fixEnabled = false
		activeMode = nil
		refreshColors()
		restoreInitialState()
	end
end)

gearBtn.MouseButton1Click:Connect(function()
	subPanel.Visible = not subPanel.Visible
end)

for modeName, btn in pairs(modeButtons) do
	btn.MouseButton1Click:Connect(function()
		setMode(modeName)
	end)
end

-- Bật/tắt bảng + xoay nút N
local isOpen = true
local isAnimating = false

toggleBtn.MouseButton1Click:Connect(function()
	if isAnimating then
		return
	end
	isAnimating = true

	local spinTween = TweenService:Create(
		toggleBtn,
		TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{ Rotation = toggleBtn.Rotation + 360 }
	)

	isOpen = not isOpen
	panel.Visible = isOpen

	spinTween:Play()
	spinTween.Completed:Connect(function()
		isAnimating = false
	end)
end)

-- Nút X đỏ ẩn bảng và đồng bộ trạng thái
closeBtn.MouseButton1Click:Connect(function()
	isOpen = false
	panel.Visible = false
end)
