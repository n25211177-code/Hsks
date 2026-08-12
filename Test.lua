-- AutoStealer v2 — без GUI, ворует сразу всё

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game.Workspace

local player = Players.LocalPlayer
local StealEvent = ReplicatedStorage:WaitForChild("StealBrainrot")
local Brainrots = Workspace:WaitForChild("Brainrots")

local function getOwner(brainrot)
    local owner = brainrot:FindFirstChild("Owner")
    if owner and owner:IsA("ObjectValue") then
        return owner.Value
    end
end

-- Ждём полной загрузки персонажа
repeat task.wait() until player.Character and player.Character:FindFirstChild("HumanoidRootPart")

-- Главная петля: каждые 0.5 секунды крадём все доступные предметы
while task.wait(0.5) do
    for _, brainrot in ipairs(Brainrots:GetChildren()) do
        local owner = getOwner(brainrot)
        if owner and owner ~= player then
            StealEvent:FireServer(player, owner, brainrot)
        end
    end
end
