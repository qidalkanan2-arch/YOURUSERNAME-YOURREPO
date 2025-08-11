-- Auto Fruit Collector (Safe Version)

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humRoot = char:WaitForChild("HumanoidRootPart")

-- Configuration
local searchRange = 100 -- studs
local delayBetweenChecks = 0.3 -- seconds

print("[Fruit Farm] Starting...")

local function getNearestFruit()
    local closest, closestDist = nil, math.huge
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("Part") and obj.Name:lower():find("fruit") then
            local dist = (humRoot.Position - obj.Position).Magnitude
            if dist < closestDist and dist <= searchRange then
                closest, closestDist = obj, dist
            end
        end
    end
    return closest
end

while true do
    task.wait(delayBetweenChecks)

    local fruit = getNearestFruit()
    if fruit then
        print("[Fruit Farm] Found fruit:", fruit.Name)
        humRoot.CFrame = fruit.CFrame + Vector3.new(0, 3, 0) -- Move above fruit
        task.wait(0.1) -- short delay to simulate touch
    end
end
