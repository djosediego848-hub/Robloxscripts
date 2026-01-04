-- +1 Strong Every Second - Script com UI
-- Funções: Auto Train, Auto King, Auto Rebirth

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

-- Ajuste os nomes dos remotes conforme o Explorer
local Remotes = {
    Train = ReplicatedStorage:FindFirstChild("TrainEvent"),      -- treino com peso
    Rebirth = ReplicatedStorage:FindFirstChild("RebirthEvent"),  -- renascimento
    ClaimKing = ReplicatedStorage:FindFirstChild("ClaimKingEvent") -- se existir
}

-- Área amarela (King of the Hill)
local KingArea = workspace:FindFirstChild("KingArea") -- ajuste o nome da parte amarela
local KingCFrame = KingArea and KingArea.CFrame or nil

-- Função de teleporte
local function teleport(cframe)
    if not cframe then return end
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.CFrame = cframe + Vector3.new(0, 5, 0)
    end
end

-- Criar UI
local ScreenGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
local Frame = Instance.new("Frame", ScreenGui)
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
Frame.Size = UDim2.new(0, 220, 0, 160)
Frame.Position = UDim2.new(0, 40, 0, 120)

local function addToggle(name, y)
    local btn = Instance.new("TextButton", Frame)
    btn.Size = UDim2.new(0, 200, 0, 30)
    btn.Position = UDim2.new(0, 10, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Text = name .. ": OFF"
    btn.AutoButtonColor = false
    local state = false

    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.Text = name .. ": " .. (state and "ON" or "OFF")
    end)

    return function() return state end
end

local autoTrainOn = addToggle("Auto Train", 10)
local autoKingOn = addToggle("Auto King", 50)
local autoRebirthOn = addToggle("Auto Rebirth", 90)

-- Loop Auto Train
task.spawn(function()
    while task.wait(0.3) do
        if autoTrainOn() and Remotes.Train and Remotes.Train.FireServer then
            pcall(function()
                Remotes.Train:FireServer()
            end)
        end
    end
end)

-- Loop Auto King
task.spawn(function()
    while task.wait(1) do
        if autoKingOn() and KingCFrame then
            teleport(KingCFrame)
            if Remotes.ClaimKing and Remotes.ClaimKing.FireServer then
                pcall(function()
                    Remotes.ClaimKing:FireServer()
                end)
            end
        end
    end
end)

-- Loop Auto Rebirth
task.spawn(function()
    while task.wait(2) do
        if autoRebirthOn() and Remotes.Rebirth and Remotes.Rebirth.FireServer then
            pcall(function()
                Remotes.Rebirth:FireServer()
            end)
        end
    end
end)
