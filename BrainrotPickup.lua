local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

-- Update character on respawn
player.CharacterAdded:Connect(function(char)
    character = char
    humanoidRootPart = character:WaitForChild("HumanoidRootPart")
end)

local function findBrainrot()
    for _, obj in pairs(workspace:GetChildren()) do
        if obj.Name == "Brainrot" and obj:IsA("Tool") then
            return obj
        end
    end
    return nil
end

local function moveTo(position)
    humanoidRootPart.CFrame = CFrame.new(position)
end

local function pickUp(tool)
    if tool and tool.Parent ~= character and tool:FindFirstChild("Handle") then
        moveTo(tool.Handle.Position)
        task.wait(0.1)
        tool.Parent = character
    end
end

RunService.Heartbeat:Connect(function()
    local brainrot = findBrainrot()
    if brainrot then
        pickUp(brainrot)
    end
end)
