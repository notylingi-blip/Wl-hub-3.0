-- [[ WL HUB V11.1: WIDE + COMPACT + ALL ESP ]] --
local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local hrp = char:WaitForChild("HumanoidRootPart")
local UIS = game:GetService("UserInputService")

-- 1. MAIN UI (WIDE & COMPACT)
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local Main = Instance.new("Frame", ScreenGui)
Main.Name = "WLHubMain"; Main.Size = UDim2.new(0, 350, 0, 220)
Main.Position = UDim2.new(0.3, 0, 0.3, 0); Main.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
Main.BorderSizePixel = 0; Main.Active = true; Main.Draggable = true

-- 2. NEON BORDER (8PX)
local function CreateBorder(name, pos, size, color)
    local b = Instance.new("Frame", Main)
    b.Name = name; b.Position = pos; b.Size = size
    b.BackgroundColor3 = color; b.BorderSizePixel = 0
end
CreateBorder("L", UDim2.new(0,0,0,0), UDim2.new(0,8,1,0), Color3.fromRGB(255,0,0))
CreateBorder("TL", UDim2.new(0,0,0,0), UDim2.new(0.5,0,0,8), Color3.fromRGB(255,0,0))
CreateBorder("R", UDim2.new(1,-8,0,0), UDim2.new(0,8,1,0), Color3.fromRGB(0,255,0))
CreateBorder("BR", UDim2.new(0.5,0,1,-8), UDim2.new(0.5,0,0,8), Color3.fromRGB(0,255,0))
CreateBorder("TR", UDim2.new(0.5,0,0,0), UDim2.new(0.5,0,0,8), Color3.fromRGB(0,255,0))
CreateBorder("BL", UDim2.new(0,0,1,-8), UDim2.new(0.5,0,0,8), Color3.fromRGB(255,0,0))

-- 3. HEADER (EXIT DEKET JUDUL)
local Header = Instance.new("Frame", Main); Header.Size = UDim2.new(1, 0, 0, 50); Header.BackgroundTransparency = 1
local Title = Instance.new("TextLabel", Header)
Title.Text = "WL HUB V11.1"; Title.Size = UDim2.new(0, 140, 1, 0); Title.Position = UDim2.new(0, 15, 0, 0)
Title.TextColor3 = Color3.fromRGB(255, 255, 255); Title.Font = Enum.Font.SourceSansBold; Title.TextSize = 22; Title.TextXAlignment = Enum.TextXAlignment.Left

local LeaveBtn = Instance.new("TextButton", Header)
LeaveBtn.Text = "EXIT"; LeaveBtn.Size = UDim2.new(0, 60, 0, 25); LeaveBtn.Position = UDim2.new(0, 150, 0.5, -12)
LeaveBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0); LeaveBtn.TextColor3 = Color3.fromRGB(255, 255, 255); LeaveBtn.Font = Enum.Font.SourceSansBold

local MinBtn = Instance.new("TextButton", Header)
MinBtn.Text = "[-]"; MinBtn.Size = UDim2.new(0, 40, 1, 0); MinBtn.Position = UDim2.new(1, -45, 0, 0)
MinBtn.BackgroundTransparency = 1; MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255); MinBtn.TextSize = 25

-- 4. SCROLL AREA
local Scroll = Instance.new("ScrollingFrame", Main)
Scroll.Size = UDim2.new(1, -24, 1, -60); Scroll.Position = UDim2.new(0, 12, 0, 50)
Scroll.BackgroundTransparency = 1; Scroll.CanvasSize = UDim2.new(0, 0, 2.5, 0); Scroll.ScrollBarThickness = 6

local List = Instance.new("UIListLayout", Scroll); List.Padding = UDim.new(0, 8); List.HorizontalAlignment = Enum.HorizontalAlignment.Center

-- [[ BUTTON GENERATOR ]]
local function NewBtn(txt)
    local b = Instance.new("TextButton", Scroll); b.Text = txt; b.Size = UDim2.new(0.9, 0, 0, 40)
    b.BackgroundColor3 = Color3.fromRGB(20, 20, 20); b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Font = Enum.Font.SourceSansBold; b.TextSize = 18; return b
end

local SInput = Instance.new("TextBox", Scroll)
SInput.PlaceholderText = "SET SPEED (MAX 100)"; SInput.Size = UDim2.new(0.9, 0, 0, 40)
SInput.BackgroundColor3 = Color3.fromRGB(25, 25, 25); SInput.TextColor3 = Color3.fromRGB(255, 255, 0)

local InfBtn = NewBtn("INFINITE JUMP: OFF")
local GrabBtn = NewBtn("AUTO GRAB: OFF")
local EspPBtn = NewBtn("ESP PLAYER: OFF") -- INI DIA!
local EspIBtn = NewBtn("ESP BRAINROT: OFF") -- INI DIA!

-- [[ LOGIC ESP ]]
local pEsp, iEsp = false, false
EspPBtn.MouseButton1Click:Connect(function() pEsp = not pEsp; EspPBtn.Text = "ESP PLAYER: "..(pEsp and "ON" or "OFF") end)
EspIBtn.MouseButton1Click:Connect(function() iEsp = not iEsp; EspIBtn.Text = "ESP BRAINROT: "..(iEsp and "ON" or "OFF") end)

task.spawn(function()
    while task.wait(0.5) do
        for _, v in pairs(game.CoreGui:GetChildren()) do if v.Name == "WL_H" then v:Destroy() end end
        if pEsp then
            for _, p in pairs(game.Players:GetPlayers()) do
                if p ~= player and p.Character then
                    local h = Instance.new("Highlight", game.CoreGui); h.Name = "WL_H"; h.Adornee = p.Character; h.FillColor = Color3.fromRGB(255,0,0)
                end
            end
        end
        if iEsp then
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("TouchTransmitter") and v.Parent and not v.Parent:FindFirstChild("Humanoid") then
                    local h = Instance.new("Highlight", game.CoreGui); h.Name = "WL_H"; h.Adornee = v.Parent; h.FillColor = Color3.fromRGB(0,255,0)
                end
            end
        end
    end
end)

-- (Logic Exit & Minimize)
LeaveBtn.MouseButton1Click:Connect(function() game:Shutdown() end)
MinBtn.MouseButton1Click:Connect(function()
    Scroll.Visible = not Scroll.Visible
    Main.Size = Scroll.Visible and UDim2.new(0, 350, 0, 220) or UDim2.new(0, 350, 0, 50)
    MinBtn.Text = Scroll.Visible and "[-]" or "[+]"
end)
