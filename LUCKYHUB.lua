local UIS = game:GetService("UserInputService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

-- [[ SYSTEM BYPASS ]] --
local mt = getrawmetatable(game)
local old = mt.__namecall
setreadonly(mt, false)
mt.__namecall = newcclosure(function(self, ...)
    if getnamecallmethod() == "Kick" then return nil end
    return old(self, ...)
end)
setreadonly(mt, true)

if game.CoreGui:FindFirstChild("LUCKYHUB_CLEAN") then game.CoreGui.LUCKYHUB_CLEAN:Destroy() end
local normalBullet = ReplicatedStorage:WaitForChild("Stuff", 5):WaitForChild("Bullets", 5):WaitForChild("NormalBullet", 5)

-- [[ DRAGGABLE ]] --
local function MakeMoveable(obj)
    local dragging, dragInput, dragStart, startPos
    obj.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = obj.Position
        end
    end)
    obj.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            local delta = input.Position - dragStart
            obj.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    obj.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end)
end

-- [[ UI ]] --
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "LUCKYHUB_CLEAN"

local Toggle = Instance.new("TextButton", ScreenGui)
Toggle.Size = UDim2.new(0, 45, 0, 45); Toggle.Position = UDim2.new(0, 15, 0.5, -22); Toggle.BackgroundColor3 = Color3.fromRGB(5, 30, 5)
Toggle.Text = "-"; Toggle.TextColor3 = Color3.fromRGB(255, 255, 255); Toggle.TextSize = 30
Instance.new("UICorner", Toggle).CornerRadius = UDim.new(1, 0)
MakeMoveable(Toggle)

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 230, 0, 400); Main.Position = UDim2.new(0.5, -115, 0.5, -200); Main.BackgroundColor3 = Color3.fromRGB(10, 20, 10)
Instance.new("UICorner", Main); local MStroke = Instance.new("UIStroke", Main); MStroke.Color = Color3.fromRGB(0, 255, 127); MStroke.Thickness = 2
MakeMoveable(Main)

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 40); Title.Text = "LUCKYHUB"; Title.TextColor3 = Color3.fromRGB(255, 255, 255); Title.BackgroundTransparency = 1; Title.Font = Enum.Font.GothamBold

local Scroll = Instance.new("ScrollingFrame", Main)
Scroll.Size = UDim2.new(1, -10, 1, -50); Scroll.Position = UDim2.new(0, 5, 0, 45); Scroll.BackgroundTransparency = 1; Scroll.CanvasSize = UDim2.new(0, 0, 0, 620); Scroll.ScrollBarThickness = 2
Instance.new("UIListLayout", Scroll).Padding = UDim.new(0, 6)

-- [[ BUTTONS ]] --
local function CreateBtn(txt)
    local b = Instance.new("TextButton", Scroll)
    b.Size = UDim2.new(0, 200, 0, 35); b.BackgroundColor3 = Color3.fromRGB(30, 60, 30); b.Text = txt .. ": OFF"
    b.TextColor3 = Color3.fromRGB(255, 255, 255); b.Font = Enum.Font.GothamBold; Instance.new("UICorner", b)
    return b
end

local KillPlrBtn = CreateBtn("KILL ALL PLAYERS")
local KillAniBtn = CreateBtn("KILL ANIMALS (35X)")
local FlyBtn = CreateBtn("MOBILE FLY")

local ListLabel = Instance.new("TextLabel", Scroll)
ListLabel.Size = UDim2.new(1, 0, 0, 30); ListLabel.Text = "-- SELECT PLAYER --"; ListLabel.TextColor3 = Color3.fromRGB(0, 255, 127); ListLabel.BackgroundTransparency = 1; ListLabel.Font = Enum.Font.GothamBold

local SelectedPlayer = nil
local NameDisplay = Instance.new("TextLabel", Scroll)
NameDisplay.Size = UDim2.new(1, 0, 0, 25); NameDisplay.Text = "Selected: None"; NameDisplay.TextColor3 = Color3.fromRGB(255, 255, 255); NameDisplay.BackgroundTransparency = 1

local ActionFrame = Instance.new("Frame", Scroll)
ActionFrame.Size = UDim2.new(0, 200, 0, 40); ActionFrame.BackgroundTransparency = 1
local TPBtn = Instance.new("TextButton", ActionFrame)
TPBtn.Size = UDim2.new(0, 95, 1, 0); TPBtn.Text = "TP TO"; TPBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 0); TPBtn.TextColor3 = Color3.fromRGB(255,255,255); Instance.new("UICorner", TPBtn)
local CurseBtn = Instance.new("TextButton", ActionFrame)
CurseBtn.Size = UDim2.new(0, 95, 1, 0); CurseBtn.Position = UDim2.new(1, -95, 0, 0); CurseBtn.Text = "CURSE: OFF"; CurseBtn.BackgroundColor3 = Color3.fromRGB(100, 0, 0); CurseBtn.TextColor3 = Color3.fromRGB(255,255,255); Instance.new("UICorner", CurseBtn)

local PlrListFrame = Instance.new("Frame", Scroll)
PlrListFrame.Size = UDim2.new(0, 200, 0, 150); PlrListFrame.BackgroundColor3 = Color3.fromRGB(20, 30, 20); Instance.new("UICorner", PlrListFrame)
local PlrScroll = Instance.new("ScrollingFrame", PlrListFrame)
PlrScroll.Size = UDim2.new(1, -6, 1, -6); PlrScroll.Position = UDim2.new(0, 3, 0, 3); PlrScroll.BackgroundTransparency = 1; PlrScroll.CanvasSize = UDim2.new(0, 0, 0, 1000); PlrScroll.ScrollBarThickness = 2
Instance.new("UIListLayout", PlrScroll).Padding = UDim.new(0, 4)

-- [[ LOGIC ]] --
local _G_KillPlr, _G_KillAni, _G_Curse, _G_Fly = false, false, false, false

task.spawn(function()
    while task.wait(0.1) do
        if _G_Curse and SelectedPlayer and SelectedPlayer.Character and SelectedPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = SelectedPlayer.Character.HumanoidRootPart
            hrp.Velocity = Vector3.new(0, 120, 0)
            hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(45), 0)
        end
    end
end)

-- Event Connections (เหมือนเดิมตามที่คุณต้องการ)
-- ...
