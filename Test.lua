-- Murder Mystery 2 WallHack для Delta (планшет)
-- Автоматическая красная обводка всех игроков сквозь стены

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function addHighlight(character)
    if not character or character:FindFirstChild("Highlight") then return end
    
    local highlight = Instance.new("Highlight")
    highlight.Name = "MM2WallHack"
    highlight.FillColor = Color3.fromRGB(255, 0, 0)   -- ярко-красный
    highlight.FillTransparency = 0.4
    highlight.OutlineColor = Color3.fromRGB(255, 0, 0)
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop  -- видно сквозь стены
    highlight.Parent = character
end

-- Обработка всех текущих игроков
for _, player in ipairs(Players:GetPlayers()) do
    if player ~= LocalPlayer and player.Character then
        addHighlight(player.Character)
    end
end

-- Обработка новых игроков
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        task.wait(0.3)  -- ждём прогрузку
        if player ~= LocalPlayer then
            addHighlight(character)
        end
    end)
end)

-- Обновление, если персонаж пересоздаётся
Players.PlayerRemoving:Connect(function(player)
    if player.Character and player.Character:FindFirstChild("MM2WallHack") then
        player.Character.MM2WallHack:Destroy()
    end
end)

-- Для уже существующих персонажей после загрузки
task.wait(1)
for _, player in ipairs(Players:GetPlayers()) do
    if player ~= LocalPlayer and player.Character then
        addHighlight(player.Character)
    end
end

print("✅ MM2 WallHack активирован — все игроки видны через стены")
