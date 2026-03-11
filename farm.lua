local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer

getgenv().AutoFarm = true
getgenv().AutoRB = true

-- Auto farm muscle
RunService.Heartbeat:Connect(function()

    if not getgenv().AutoFarm then return end

    local char = player.Character
    if not char then return end

    local hum = char:FindFirstChildOfClass("Humanoid")
    local tool = player.Backpack:FindFirstChildOfClass("Tool") or char:FindFirstChildOfClass("Tool")

    if hum and tool then
        hum:EquipTool(tool)
        tool:Activate()
    end

end)

-- Auto rebirth
task.spawn(function()

    while true do
        task.wait(3)

        if getgenv().AutoRB then
            for _,v in pairs(ReplicatedStorage:GetDescendants()) do
                if v.Name:lower():find("rebirth") and v:IsA("RemoteEvent") then
                    v:FireServer()
                end
            end
        end

    end

end)

-- Anti AFK
player.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)
