-- Menu aimbot by itzinn
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Aimbot = {
    Enabled = false,
    TeamCheck = true,
    TargetPart = "Head",
    TargetPlayer = nil
}

-- GUI
local sg = Instance.new("ScreenGui")
sg.Name = "MenuAimbotItzinn"
sg.ResetOnSpawn = false
sg.Parent = LocalPlayer:WaitForChild("PlayerGui")

local main = Instance.new("Frame", sg)
main.Size = UDim2.new(0,260,0,320)
main.Position = UDim2.new(0,30,0,100)
main.BackgroundColor3 = Color3.fromRGB(0,0,0)

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,40)
title.Text = "Menu aimbot by itzinn"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.BackgroundTransparency = 1
title.TextScaled = true

-- minimizar
local min = Instance.new("TextButton", main)
min.Size = UDim2.new(0,30,0,30)
min.Position = UDim2.new(1,-35,0,5)
min.Text = "-"
min.TextColor3 = Color3.new(1,1,1)
min.BackgroundColor3 = Color3.fromRGB(30,30,30)

local minimized = false
min.MouseButton1Click:Connect(function()
    minimized = not minimized
    for _,v in pairs(main:GetChildren()) do
        if v ~= title and v ~= min then
            v.Visible = not minimized
        end
    end
end)

-- botão aimbot
local aimBtn = Instance.new("TextButton", main)
aimBtn.Position = UDim2.new(0,20,0,60)
aimBtn.Size = UDim2.new(1,-40,0,40)
aimBtn.Text = "Aimbot: OFF"
aimBtn.TextColor3 = Color3.new(1,1,1)
aimBtn.BackgroundColor3 = Color3.fromRGB(40,40,40)

aimBtn.MouseButton1Click:Connect(function()
    Aimbot.Enabled = not Aimbot.Enabled
    aimBtn.Text = "Aimbot: "..(Aimbot.Enabled and "ON" or "OFF")
end)

-- team check
local teamBtn = Instance.new("TextButton", main)
teamBtn.Position = UDim2.new(0,20,0,110)
teamBtn.Size = UDim2.new(1,-40,0,40)
teamBtn.Text = "Team Check: ON"
teamBtn.TextColor3 = Color3.new(1,1,1)
teamBtn.BackgroundColor3 = Color3.fromRGB(40,40,40)

teamBtn.MouseButton1Click:Connect(function()
    Aimbot.TeamCheck = not Aimbot.TeamCheck
    teamBtn.Text = "Team Check: "..(Aimbot.TeamCheck and "ON" or "OFF")
end)

-- trocar parte
local partBtn = Instance.new("TextButton", main)
partBtn.Position = UDim2.new(0,20,0,160)
partBtn.Size = UDim2.new(1,-40,0,40)
partBtn.Text = "Mira: Cabeça"
partBtn.TextColor3 = Color3.new(1,1,1)
partBtn.BackgroundColor3 = Color3.fromRGB(40,40,40)

partBtn.MouseButton1Click:Connect(function()
    Aimbot.TargetPart = (Aimbot.TargetPart == "Head" and "HumanoidRootPart" or "Head")
    partBtn.Text = "Mira: "..(Aimbot.TargetPart == "Head" and "Cabeça" or "Peito")
end)

-- lista players
local list = Instance.new("TextButton", main)
list.Position = UDim2.new(0,20,0,210)
list.Size = UDim2.new(1,-40,0,40)
list.Text = "Selecionar Player"
list.TextColor3 = Color3.new(1,1,1)
list.BackgroundColor3 = Color3.fromRGB(40,40,40)

list.MouseButton1Click:Connect(function()
    for _,plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            Aimbot.TargetPlayer = plr
            list.Text = "Alvo: "..plr.Name
            break
        end
    end
end)

-- AIMBOT LOOP
RunService.RenderStepped:Connect(function()
    if not Aimbot.Enabled then return end
    local plr = Aimbot.TargetPlayer
    if not plr or not plr.Character then return end
    if Aimbot.TeamCheck and plr.Team == LocalPlayer.Team then return end

    local part = plr.Character:FindFirstChild(Aimbot.TargetPart)
    if part then
        Camera.CFrame = CFrame.new(Camera.CFrame.Position, part.Position)
    end
end)
