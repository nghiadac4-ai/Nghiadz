-- client_v0_1.lua (Demo v0.1 - Dọc + Nút tròn xoay + Bật/Tắt bảng)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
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

-- Nút tròn đen nhỏ có chữ "N" (tương đương nút menu nhỏ)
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
panel.Draggable = true -- Demo kéo thả nhanh
panel.Parent = screenGui

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 12)
panelCorner.Parent = panel

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(55, 55, 65)
panelStroke.Thickness = 1
panelStroke.Parent = panel

-- Trạng thái bật/tắt + chống bấm liên tục khi đang xoay
local isOpen = true
local isAnimating = false

toggleBtn.MouseButton1Click:Connect(function()
	if isAnimating then
		return
	end
	isAnimating = true

	-- Xoay tròn 360 độ tại chỗ (cả nút và chữ N cùng xoay)
	local targetRotation = toggleBtn.Rotation + 360
	local spinTween = TweenService:Create(
		toggleBtn,
		TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{ Rotation = targetRotation }
	)

	isOpen = not isOpen
	panel.Visible = isOpen

	spinTween:Play()
	spinTween.Completed:Connect(function()
		isAnimating = false
	end)
end)
-- Client_v0_1.lua (Giữ bố cục cũ + an toàn khi chạy qua Solara V3)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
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

-- Khung chờ gắn tính năng về sau (ví dụ Fly, FPS)
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -20, 0, 32)
statusLabel.Position = UDim2.new(0, 10, 0, 12)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Client v0.1 Ready"
statusLabel.TextColor3 = Color3.fromRGB(220, 220, 230)
statusLabel.Font = Enum.Font.GothamBold
statusLabel.TextSize = 14
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = panel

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
-- Client_v0_1.lua (Giữ bố cục cũ + nghiaDZ màu vàng + nút X đỏ góc trên phải)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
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
