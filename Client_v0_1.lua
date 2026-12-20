local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local GUI_NAME = "ClientDemoV01"
local parentTarget = (pcall(function() return CoreGui end) and CoreGui) or playerGui
local oldGui = parentTarget:FindFirstChild(GUI_NAME)
if oldGui then oldGui:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = GUI_NAME
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = parentTarget

local toggleBtn = Instance.new("ImageButton")
toggleBtn.Name = "ToggleN"
toggleBtn.Size = UDim2.fromOffset(44, 44)
toggleBtn.Position = UDim2.new(0, 18, 0, 70)
toggleBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
toggleBtn.BorderSizePixel = 0
toggleBtn.AutoButtonColor = false
toggleBtn.Parent = screenGui

Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)
local btnStroke = Instance.new("UIStroke", toggleBtn)
btnStroke.Color = Color3.fromRGB(70, 70, 80)
btnStroke.Thickness = 1

local labelN = Instance.new("TextLabel")
labelN.Size = UDim2.fromScale(1, 1)
labelN.BackgroundTransparency = 1
labelN.Text = "N"
labelN.TextColor3 = Color3.fromRGB(255, 255, 255)
labelN.Font = Enum.Font.GothamBold
labelN.TextSize = 20
labelN.Parent = toggleBtn

local panel = Instance.new("Frame")
panel.Name = "VerticalPanel"
panel.Size = UDim2.fromOffset(190, 380)
panel.Position = UDim2.new(0, 76, 0, 70)
panel.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
panel.BorderSizePixel = 0
panel.Active = true
panel.Draggable = true
panel.Parent = screenGui

Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)
local panelStroke = Instance.new("UIStroke", panel)
panelStroke.Color = Color3.fromRGB(55, 55, 65)
panelStroke.Thickness = 1

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -60, 0, 24)
statusLabel.Position = UDim2.new(0, 10, 0, 4)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "nghiaDZ"
statusLabel.TextColor3 = Color3.fromRGB(255, 220, 40)
statusLabel.Font = Enum.Font.GothamBold
statusLabel.TextSize = 15
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = panel

local COLOR_OFF = Color3.fromRGB(210, 45, 45)
local COLOR_ON = Color3.fromRGB(40, 185, 95)

-- Chấm trạng thái bên trái nút X: xanh = đang hoạt động, đỏ = chưa hoạt động
local statusDot = Instance.new("Frame")
statusDot.Name = "StatusDot"
statusDot.Size = UDim2.fromOffset(10, 10)
statusDot.Position = UDim2.new(1, -40, 0, 11)
statusDot.BackgroundColor3 = COLOR_OFF
statusDot.BorderSizePixel = 0
statusDot.Parent = panel
Instance.new("UICorner", statusDot).CornerRadius = UDim.new(1, 0)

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
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1, 0)

-- Lớp giảm dấu vết phía client (dọn GUI trùng, giữ CoreGui, ngắt kết nối khi đóng)
local stealthActive = false
local stealthConnections = {}

local function setStealth(enabled)
	stealthActive = enabled
	statusDot.BackgroundColor3 = enabled and COLOR_ON or COLOR_OFF

	for _, conn in ipairs(stealthConnections) do
		pcall(function() conn:Disconnect() end)
	end
	table.clear(stealthConnections)

	if not enabled then
		return
	end

	-- Xóa mọi GUI trùng tên lọt vào parentTarget
	for _, child in ipairs(parentTarget:GetChildren()) do
		if child ~= screenGui and child.Name == GUI_NAME then
			pcall(function() child:Destroy() end)
		end
	end

	table.insert(stealthConnections, parentTarget.ChildAdded:Connect(function(child)
		if stealthActive and child ~= screenGui and child.Name == GUI_NAME then
			pcall(function() child:Destroy() end)
		end
	end))

	-- Dọn kết nối khi nhân vật respawn để tránh rò rỉ listener
	table.insert(stealthConnections, player.CharacterAdded:Connect(function()
		if not stealthActive then return end
		task.defer(function()
			if screenGui.Parent ~= parentTarget then
				pcall(function() screenGui.Parent = parentTarget end)
			end
		end)
	end))
end

-- Bật sẵn khi mở script để chấm bên trái nút X hiện màu xanh lá
setStealth(true)

-- Hàng Fix Lag
local fixRow = Instance.new("Frame")
fixRow.Size = UDim2.new(1, -16, 0, 34)
fixRow.Position = UDim2.new(0, 8, 0, 40)
fixRow.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
fixRow.BorderSizePixel = 0
fixRow.Parent = panel
Instance.new("UICorner", fixRow).CornerRadius = UDim.new(0, 10)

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

local fixToggleBtn = Instance.new("TextButton")
fixToggleBtn.Size = UDim2.fromOffset(36, 22)
fixToggleBtn.Position = UDim2.new(1, -68, 0.5, -11)
fixToggleBtn.BackgroundColor3 = COLOR_OFF
fixToggleBtn.BorderSizePixel = 0
fixToggleBtn.AutoButtonColor = false
fixToggleBtn.Text = ""
fixToggleBtn.Parent = fixRow
Instance.new("UICorner", fixToggleBtn).CornerRadius = UDim.new(0, 7)

local gearBtn = Instance.new("TextButton")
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
Instance.new("UICorner", gearBtn).CornerRadius = UDim.new(0, 7)

local subPanel = Instance.new("Frame")
subPanel.Size = UDim2.fromOffset(132, 126)
subPanel.Position = UDim2.new(1, 8, 0, 40)
subPanel.BackgroundColor3 = Color3.fromRGB(14, 14, 17)
subPanel.BorderSizePixel = 0
subPanel.Visible = false
subPanel.Parent = panel
Instance.new("UICorner", subPanel).CornerRadius = UDim.new(0, 10)

local modeButtons = {}
for idx, modeName in ipairs({ "V2", "V3", "V4" }) do
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -14, 0, 32)
	row.Position = UDim2.new(0, 7, 0, 8 + (idx - 1) * 37)
	row.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
	row.BorderSizePixel = 0
	row.Parent = subPanel
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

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
	btn.Size = UDim2.fromOffset(34, 20)
	btn.Position = UDim2.new(1, -40, 0.5, -10)
	btn.BackgroundColor3 = COLOR_OFF
	btn.BorderSizePixel = 0
	btn.AutoButtonColor = false
	btn.Text = ""
	btn.Parent = row
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
	modeButtons[modeName] = btn
end

local saved = nil
local fixEnabled = false
local activeMode = nil

local function saveOnce()
	if saved then return end
	local parts, particles = {}, {}
	for _, o in ipairs(workspace:GetDescendants()) do
		if o:IsA("BasePart") then
			parts[o] = { o.Material, o.Color, o.CastShadow }
		elseif o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Beam") then
			particles[o] = { o.Enabled, o:IsA("ParticleEmitter") and o.Rate or nil }
		end
	end
	saved = {
		Shadows = Lighting.GlobalShadows, FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart,
		Brightness = Lighting.Brightness, Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient,
		parts = parts, particles = particles,
	}
end

local function restore()
	if not saved then return end
	pcall(function()
		Lighting.GlobalShadows = saved.Shadows
		Lighting.FogEnd = saved.FogEnd
		Lighting.FogStart = saved.FogStart
		Lighting.Brightness = saved.Brightness
		Lighting.Ambient = saved.Ambient
		Lighting.OutdoorAmbient = saved.OutdoorAmbient
	end)
	for o, d in pairs(saved.parts) do
		if o and o.Parent then
			pcall(function() o.Material, o.Color, o.CastShadow = d[1], d[2], d[3] end)
		end
	end
	for o, d in pairs(saved.particles) do
		if o and o.Parent then
			pcall(function()
				o.Enabled = d[1]
				if d[2] and o:IsA("ParticleEmitter") then o.Rate = d[2] end
			end)
		end
	end
end

local function applyMode(mode)
	saveOnce()
	if mode == "V2" then
		pcall(function() Lighting.GlobalShadows = false end)
		for _, o in ipairs(workspace:GetDescendants()) do
			if o:IsA("BasePart") then
				pcall(function()
					o.CastShadow = false
					local orig = saved.parts[o]
					if orig then o.Color = orig[2]:Lerp(Color3.fromRGB(230, 230, 235), 0.35) end
				end)
			elseif o:IsA("ParticleEmitter") then
				pcall(function() o.Rate = math.max(1, math.floor(o.Rate * 0.5)) end)
			end
		end
	elseif mode == "V3" then
		pcall(function() Lighting.GlobalShadows = false end)
		for _, o in ipairs(workspace:GetDescendants()) do
			if o:IsA("BasePart") then
				pcall(function()
					o.CastShadow = false
					o.Material = Enum.Material.SmoothPlastic
					local orig = saved.parts[o]
					if orig then o.Color = orig[2]:Lerp(Color3.fromRGB(165, 165, 170), 0.8) end
				end)
			elseif o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Beam") then
				pcall(function() o.Enabled = false end)
			end
		end
	elseif mode == "V4" then
		local g = Color3.fromRGB(128, 128, 128)
		pcall(function()
			Lighting.GlobalShadows = false
			Lighting.FogStart, Lighting.FogEnd, Lighting.Brightness = 1e6, 1e6, 1
			Lighting.Ambient, Lighting.OutdoorAmbient = g, g
		end)
		for _, o in ipairs(Lighting:GetChildren()) do
			pcall(function()
				if o:IsA("Atmosphere") then o.Parent = nil elseif o:IsA("PostEffect") then o.Enabled = false end
			end)
		end
		for _, o in ipairs(workspace:GetDescendants()) do
			if o:IsA("BasePart") then
				pcall(function() o.CastShadow = false; o.Material = Enum.Material.SmoothPlastic; o.Color = g end)
			elseif o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Beam") then
				pcall(function() o.Enabled = false end)
			end
		end
	end
end

local function refreshColors()
	fixToggleBtn.BackgroundColor3 = fixEnabled and COLOR_ON or COLOR_OFF
	for m, b in pairs(modeButtons) do
		b.BackgroundColor3 = (fixEnabled and activeMode == m) and COLOR_ON or COLOR_OFF
	end
end

local function setMode(m)
	activeMode = m; fixEnabled = true; refreshColors(); applyMode(m)
end

fixToggleBtn.MouseButton1Click:Connect(function()
	if not fixEnabled then setMode(activeMode or "V2")
	else fixEnabled = false; activeMode = nil; refreshColors(); restore() end
end)
gearBtn.MouseButton1Click:Connect(function() subPanel.Visible = not subPanel.Visible end)
for m, b in pairs(modeButtons) do b.MouseButton1Click:Connect(function() setMode(m) end) end

local isOpen, isAnimating = true, false
toggleBtn.MouseButton1Click:Connect(function()
	if isAnimating then return end
	isAnimating = true
	local tw = TweenService:Create(toggleBtn, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Rotation = toggleBtn.Rotation + 360 })
	isOpen = not isOpen; panel.Visible = isOpen
	tw:Play(); tw.Completed:Connect(function() isAnimating = false end)
end)

closeBtn.MouseButton1Click:Connect(function()
	setStealth(false)
	isOpen = false
	panel.Visible = false
end)

screenGui.Destroying:Connect(function()
	setStealth(false)
end)
