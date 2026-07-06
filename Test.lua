-- good-looking script v1.0 (Roblox)
local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")
local hum = char:WaitForChild("Humanoid")
local mouse = player:GetMouse()

-- GUI (кик-меню и управление)
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 250, 0, 350)
frame.Position = UDim2.new(0.5, -125, 0.5, -175)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BackgroundTransparency = 0.1
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = "GOOD MENU"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Parent = frame

-- Кнопка Fly
local flyBtn = Instance.new("TextButton")
flyBtn.Size = UDim2.new(0.9, 0, 0, 40)
flyBtn.Position = UDim2.new(0.05, 0, 0.1, 0)
flyBtn.Text = "ПОЛЁТ (вкл/выкл)"
flyBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
flyBtn.Parent = frame
local flying = false
local flySpeed = 50
flyBtn.MouseButton1Click:Connect(function()
    flying = not flying
    if flying then
        hum.PlatformStand = true
        hrp.Velocity = Vector3.new(0,0,0)
        local bodyVel = Instance.new("BodyVelocity")
        bodyVel.MaxForce = Vector3.new(1e9, 1e9, 1e9)
        bodyVel.Velocity = Vector3.new(0,0,0)
        bodyVel.Parent = hrp
        game:GetService("RunService").RenderStepped:Connect(function()
            if not flying then bodyVel:Destroy() return end
            local move = Vector3.new(0,0,0)
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.W) then move = move + hrp.CFrame.LookVector end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.S) then move = move - hrp.CFrame.LookVector end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.A) then move = move - hrp.CFrame.RightVector end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.D) then move = move + hrp.CFrame.RightVector end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0,1,0) end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.LeftShift) then move = move - Vector3.new(0,1,0) end
            bodyVel.Velocity = move.Unit * flySpeed
        end)
    else
        hum.PlatformStand = false
        if hrp:FindFirstChild("BodyVelocity") then hrp.BodyVelocity:Destroy() end
    end
end)

-- Кнопка Speedhack
local speedBtn = Instance.new("TextButton")
speedBtn.Size = UDim2.new(0.9, 0, 0, 40)
speedBtn.Position = UDim2.new(0.05, 0, 0.25, 0)
speedBtn.Text = "СПИДХАК (x3)"
speedBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
speedBtn.Parent = frame
local speedHack = false
speedBtn.MouseButton1Click:Connect(function()
    speedHack = not speedHack
    if speedHack then
        hum.WalkSpeed = 50
    else
        hum.WalkSpeed = 16
    end
end)

-- Кнопка Кик-меню (выкидывает всех игроков, кроме тебя)
local kickBtn = Instance.new("TextButton")
kickBtn.Size = UDim2.new(0.9, 0, 0, 40)
kickBtn.Position = UDim2.new(0.05, 0, 0.4, 0)
kickBtn.Text = "КИК ВСЕХ (кроме тебя)"
kickBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
kickBtn.Parent = frame
kickBtn.MouseButton1Click:Connect(function()
    for _, plr in ipairs(game:GetService("Players"):GetPlayers()) do
        if plr ~= player then
            plr:Kick("Тебя выкинул GOOD")
        end
    end
end)

-- Ульта (атака по клику – телепорт к цели + взрыв + дамаг)
local ultBtn = Instance.new("TextButton")
ultBtn.Size = UDim2.new(0.9, 0, 0, 40)
ultBtn.Position = UDim2.new(0.05, 0, 0.55, 0)
ultBtn.Text = "УЛЬТА (по цели)"
ultBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
ultBtn.Parent = frame

ultBtn.MouseButton1Click:Connect(function()
    local target = mouse.Target
    if not target then return end
    local targetChar = target.Parent
    if not targetChar:FindFirstChild("Humanoid") then targetChar = targetChar.Parent end
    local targetHum = targetChar:FindFirstChild("Humanoid")
    if targetHum and targetHum ~= hum then
        -- телепорт к цели
        hrp.CFrame = targetChar:FindFirstChild("HumanoidRootPart").CFrame * CFrame.new(0, 0, 3)
        -- взрыв (эффект)
        local explosion = Instance.new("Explosion")
        explosion.BlastRadius = 15
        explosion.BlastPressure = 100000
        explosion.Position = targetChar:FindFirstChild("HumanoidRootPart").Position
        explosion.Parent = workspace
        -- дамаг
        targetHum.Health = 0
    end
end)

-- Закрыть меню (скрыть)
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0.3, 0, 0, 30)
closeBtn.Position = UDim2.new(0.7, 0, 0.9, 0)
closeBtn.Text = "X"
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeBtn.Parent = frame
closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)
