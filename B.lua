-- B.lua
-- สคริปต์สร้าง GUI พร้อม 3 ฟังก์ชัน: ใส่โค้ด, รันโค้ด, และ รันโค้ดทุกๆ 0.01 วินาที

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- 1. สร้าง ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BScriptGui"
screenGui.ResetOnSpawn = false

-- จัดการใส่ ScreenGui ลงใน PlayerGui
local success, err = pcall(function()
	screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end)
if not success then
	screenGui.Parent = game:GetService("CoreGui") -- สำรองสำหรับกรณีใช้ Executor
end

-- 2. สร้าง Frame หลัก
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 320, 0, 260)
mainFrame.Position = UDim2.new(0.5, -160, 0.5, -130)
mainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true -- สามารถลากเคลื่อนย้าย GUI ได้
mainFrame.Parent = screenGui

-- ใส่ มุมโค้งมน
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = mainFrame

-- Title
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 35)
titleLabel.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
titleLabel.Text = "B.lua - Code Runner"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 16
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 8)
titleCorner.Parent = titleLabel

-- ----------------------------------------------------
-- ฟังก์ชันที่ 1: ใส่โค้ด (TextBox)
-- ----------------------------------------------------
local codeInput = Instance.new("TextBox")
codeInput.Name = "CodeInput"
codeInput.Size = UDim2.new(0.9, 0, 0, 110)
codeInput.Position = UDim2.new(0.05, 0, 0.18, 0)
codeInput.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
codeInput.TextColor3 = Color3.fromRGB(0, 255, 127)
codeInput.Text = '-- ใส่โค้ด Lua ที่นี่\nprint("Hello B.lua!")'
codeInput.ClearTextOnFocus = false
codeInput.MultiLine = true
codeInput.TextXAlignment = Enum.TextXAlignment.Left
codeInput.TextYAlignment = Enum.TextYAlignment.Top
codeInput.Font = Enum.Font.Code
codeInput.TextSize = 14
codeInput.Parent = mainFrame

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 5)
inputCorner.Parent = codeInput

-- ----------------------------------------------------
-- ฟังก์ชันที่ 2: รันโค้ด (Run Button)
-- ----------------------------------------------------
local runButton = Instance.new("TextButton")
runButton.Name = "RunButton"
runButton.Size = UDim2.new(0.42, 0, 0, 35)
runButton.Position = UDim2.new(0.05, 0, 0.65, 0)
runButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
runButton.Text = "รันโค้ด"
runButton.TextColor3 = Color3.fromRGB(255, 255, 255)
runButton.Font = Enum.Font.SourceSansBold
runButton.TextSize = 15
runButton.Parent = mainFrame

local runCorner = Instance.new("UICorner")
runCorner.CornerRadius = UDim.new(0, 5)
runCorner.Parent = runButton

local function executeCode()
	local code = codeInput.Text
	local func, err = loadstring(code)
	if func then
		task.spawn(func)
	else
		warn("[B.lua Error]: " .. tostring(err))
	end
end

runButton.MouseButton1Click:Connect(executeCode)

-- ----------------------------------------------------
-- ฟังก์ชันที่ 3: รันโค้ด 0.01 (Loop Run Button)
-- ----------------------------------------------------
local loopButton = Instance.new("TextButton")
loopButton.Name = "LoopButton"
loopButton.Size = UDim2.new(0.42, 0, 0, 35)
loopButton.Position = UDim2.new(0.53, 0, 0.65, 0)
loopButton.BackgroundColor3 = Color3.fromRGB(230, 80, 80)
loopButton.Text = "รันโค้ด 0.01 (Off)"
loopButton.TextColor3 = Color3.fromRGB(255, 255, 255)
loopButton.Font = Enum.Font.SourceSansBold
loopButton.TextSize = 15
loopButton.Parent = mainFrame

local loopCorner = Instance.new("UICorner")
loopCorner.CornerRadius = UDim.new(0, 5)
loopCorner.Parent = loopButton

local isLooping = false
local loopThread = nil

loopButton.MouseButton1Click:Connect(function()
	isLooping = not isLooping
	
	if isLooping then
		loopButton.Text = "รันโค้ด 0.01 (ON)"
		loopButton.BackgroundColor3 = Color3.fromRGB(80, 200, 80)
		
		-- เริ่ม Loop ทำงานทุกๆ 0.01 วินาที
		loopThread = task.spawn(function()
			while isLooping do
				executeCode()
				task.wait(0.01)
			end
		end)
	else
		loopButton.Text = "รันโค้ด 0.01 (Off)"
		loopButton.BackgroundColor3 = Color3.fromRGB(230, 80, 80)
		isLooping = false
	end
end)

-- ปุ่มสถานะแจ้งเตือนล่างสุด
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(0.9, 0, 0, 20)
statusLabel.Position = UDim2.new(0.05, 0, 0.85, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "B.lua Loaded Successfully"
statusLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
statusLabel.TextSize = 12
statusLabel.Font = Enum.Font.SourceSans
statusLabel.Parent = mainFrame
