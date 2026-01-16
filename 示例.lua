local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
local Window = WindUI:CreateWindow({
    Title = "脚本",
    Size = UDim2.fromOffset(400, 400),
    Theme = "Dark",
    Transparent = true,
})

local Tabs = {
    Input = Window:Tab({ Title = "作者信息", Icon = "settings" }),
    Common = Window:Tab({ Title = "通用", Icon = "message" }),
}

Tabs.Input:Paragraph({
    Title = "作者信息",
    Desc = [[
本人QQ:
脚本创造者:
帮助脚本:
半缝合脚本也有自制的
需要更新什么私信
功能很少但我们会后期增加
    ]]
})

Tabs.Common:Slider({
    Title = "移动速度",
    Value = {Min = 1, Max = 500, Default = 16},
    Callback = function(value)
        local humanoid = game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = value
            WindUI:Notify({
                Title = "速度修改",
                Content = "移动速度已修改为: " .. value,
                Duration = 2
            })
        end
    end
})

Tabs.Common:Slider({
    Title = "跳跃高度",
    Value = {Min = 1, Max = 200, Default = 50},
    Callback = function(value)
        local humanoid = game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.JumpPower = value
            WindUI:Notify({
                Title = "跳跃修改",
                Content = "跳跃高度已修改为: " .. value,
                Duration = 2
            })
        end
    end
})

local NoclipEnabled = false
local NoclipConnection

local function noclipLoop()
    if not NoclipEnabled then return end
    
    local character = game.Players.LocalPlayer.Character
    if character then
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                part.CanCollide = false
            end
        end
    end
end

Tabs.Common:Toggle({
    Title = "穿墙",
    Callback = function(value)
        NoclipEnabled = value
        
        if value then
            WindUI:Notify({
                Title = "穿墙",
                Content = "穿墙功能已开启",
                Duration = 2
            })
            
            if NoclipConnection then
                NoclipConnection:Disconnect()
            end
            
            NoclipConnection = game:GetService("RunService").Stepped:Connect(noclipLoop)
            
            noclipLoop()
        else
            WindUI:Notify({
                Title = "穿墙",
                Content = "穿墙功能已关闭",
                Duration = 2
            })
            
            if NoclipConnection then
                NoclipConnection:Disconnect()
                NoclipConnection = nil
            end
            
            local character = game.Players.LocalPlayer.Character
            if character then
                for _, part in pairs(character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = true
                    end
                end
            end
        end
    end
})