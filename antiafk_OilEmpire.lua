-- Anti-AFK movement toggle (W/S pattern)
local vim = game:GetService("VirtualInputManager")
local running = false
local loopThread

-- Simple GUI
local p = game:GetService("Players").LocalPlayer
local g = Instance.new("ScreenGui")
g.Name = "WS_AntiAfk"
g.ResetOnSpawn = false
pcall(function() g.Parent = game:GetService("CoreGui") end)
if not g.Parent then g.Parent = p:WaitForChild("PlayerGui") end

local b = Instance.new("TextButton")
b.Size = UDim2.fromOffset(140, 36)
b.Position = UDim2.fromOffset(20, 120)
b.BackgroundColor3 = Color3.fromRGB(170, 60, 60)
b.TextColor3 = Color3.new(1,1,1)
b.Font = Enum.Font.GothamBold
b.TextSize = 14
b.Text = "WS Anti-AFK: OFF"
b.Parent = g

local function setUI()
	if running then
		b.Text = "WS Anti-AFK: ON"
		b.BackgroundColor3 = Color3.fromRGB(60, 170, 90)
	else
		b.Text = "WS Anti-AFK: OFF"
		b.BackgroundColor3 = Color3.fromRGB(170, 60, 60)
	end
end

local function tapKey(key, holdTime)
	vim:SendKeyEvent(true, key, false, game)  -- key down
	task.wait(holdTime)
	vim:SendKeyEvent(false, key, false, game) -- key up
end

local function startLoop()
	loopThread = task.spawn(function()
		while running do
			tapKey(Enum.KeyCode.W, 0.5)
			if not running then break end
			task.wait(0.5)

			tapKey(Enum.KeyCode.S, 0.5)
			if not running then break end
			task.wait(0.5)
		end
	end)
end

b.MouseButton1Click:Connect(function()
	running = not running
	setUI()

	if running then
		startLoop()
	end
end)

setUI()