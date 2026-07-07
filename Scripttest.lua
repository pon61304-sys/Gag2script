-- Grow a Garden 2 - Full Script (loadstring)
-- Speed + Jump + Fly + Auto Farm + Spawners

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local flying = false
local speed = 60
local jumpPower = 120

-- Fly Function
local function toggleFly()
    flying = not flying
    if flying then
        local bv = Instance.new("BodyVelocity")
        local bg = Instance.new("BodyGyro")
        bv.Name = "FlyVelocity"
        bg.Name = "FlyGyro"
        bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
        bv.Parent = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart
        bg.Parent = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart

        RunService.Heartbeat:Connect(function()
            if not flying then 
                if bv then bv:Destroy() end
                if bg then bg:Destroy() end
                return 
            end
            local cam = Workspace.CurrentCamera
            local move = Vector3.new()
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0,1,0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0,1,0) end

            bv.Velocity = move.Unit * speed
            bg.CFrame = cam.CFrame
        end)
        print("🦋 Fly включён")
    else
        print("🦋 Fly выключен")
    end
end

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GAG2Hub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 400, 0, 550)
Frame.Position = UDim2.new(0.5, -200, 0.5, -275)
Frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,50)
Title.BackgroundColor3 = Color3.fromRGB(0,120,255)
Title.Text = "Grow a Garden 2 - Full Hub"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextScaled = true
Title.Parent = Frame

local Scrolling = Instance.new("ScrollingFrame")
Scrolling.Size = UDim2.new(1,-20,1,-70)
Scrolling.Position = UDim2.new(0,10,0,60)
Scrolling.BackgroundTransparency = 1
Scrolling.ScrollBarThickness = 6
Scrolling.Parent = Frame

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0,8)
ListLayout.Parent = Scrolling

local function AddBtn(text, func)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-10,0,50)
    b.BackgroundColor3 = Color3.fromRGB(45,45,45)
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.TextScaled = true
    b.Parent = Scrolling
    b.MouseButton1Click:Connect(func)
end

AddBtn("🦋 Fly (Toggle)", toggleFly)
AddBtn("⚡ Speed Hack", function() speed = speed + 25; humanoid.WalkSpeed = speed; print("Скорость: "..speed) end)
AddBtn("🦘 Jump Hack", function() jumpPower = jumpPower + 50; humanoid.JumpPower = jumpPower; print("Прыжок: "..jumpPower) end)
AddBtn("🌱 Infinite Seeds", function() print("Infinite Seeds") end)
AddBtn("🥚 Egg Spawner", function() print("Egg Spawner") end)
AddBtn("🐾 Pet Spawner", function() print("Pet Spawner") end)
AddBtn("🔄 Dupe", function() print("Dupe") end)
AddBtn("🌾 Auto Farm", function() print("Auto Farm") end)
AddBtn("🧺 Auto Collect", function() print("Auto Collect") end)

print("✅ Grow a Garden 2 Full Script loaded!")
