-- ULTRA LIGHT BYPASS
local RS=game:GetService("ReplicatedStorage")
local L=game:GetService("Players").LocalPlayer
local PG=L:FindFirstChild("PlayerGui")

pcall(function()
    -- Удаляем GUI
    if PG then
        for _,g in pairs(PG:GetChildren()) do
            if g:IsA("ScreenGui") then pcall(function() g:Destroy() end) end
        end
    end
    
    -- Ищем Remote
    local rem=nil
    for _,o in pairs(RS:GetChildren()) do
        if o:IsA("RemoteEvent") then
            local n=o.Name:lower()
            if n:find("pass") or n:find("buy") or n:find("join") or n:find("unlock") or n:find("plane") then
                rem=o
                break
            end
        end
    end
    
    -- Отправляем
    if rem then
        pcall(function() rem:FireServer(true) end)
        pcall(function() rem:FireServer(1) end)
        pcall(function() rem:FireServer() end)
        print("✅ Remote отправлен: "..rem.Name)
    else
        print("❌ Remote не найден")
    end
    
    -- Размораживаем
    local Char=L.Character
    if Char then
        local Hum=Char:FindFirstChild("Humanoid")
        if Hum then
            Hum.WalkSpeed=16
            Hum.JumpPower=50
        end
        local Root=Char:FindFirstChild("HumanoidRootPart")
        if Root then Root.Anchored=false end
    end
    
    print("✅ Готово")
end)
