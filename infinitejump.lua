-- Simple Infinite Jump by pc (2026)
-- Paste into GitHub Gist/Repo → use raw link in loadstring

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local canJump = false

UserInputService.JumpRequest:Connect(function()
    canJump = true
end)

game:GetService("RunService").Heartbeat:Connect(function()
    if canJump then
        player.Character.Humanoid:ChangeState("Jumping")
    end
    canJump = false
end)

print("✅ Infinite Jump LOADED! (Hold SPACE)")
