-- HIJACK PLANE BYPASS
local G=game:GetService("CoreGui")
local P=game:GetService("Players")
local L=P.LocalPlayer
local RS=game:GetService("ReplicatedStorage")

if G:FindFirstChild("BypassGUI") then G:FindFirstChild("BypassGUI"):Destroy() end

local SG=Instance.new("ScreenGui",G)
SG.Name="BypassGUI"

local F=Instance.new("Frame",SG)
F.Size=UDim2.new(0.6,0,0.5,0)
F.Position=UDim2.new(0.2,0,0.25,0)
F.BackgroundColor3=Color3.fromRGB(20,20,20)
F.BorderSizePixel=0

local T=Instance.new("TextLabel",F)
T.Size=UDim2.new(1,0,1,0)
T.BackgroundTransparency=1
T.Text="ЗАГРУЗКА..."
T.TextColor3=Color3.new(1,1,1)
T.TextSize=24
T.Font=Enum.Font.GothamBold
T.TextWrapped=true

local function update(txt)
    T.Text=txt
    wait(0.3)
end

update("🔍 Сканирую...")

-- 1. Ищем RemoteEvent
local foundRemote=nil
pcall(function()
    for _,o in pairs(RS:GetChildren()) do
        if o:IsA("RemoteEvent") then
            local n=o.Name:lower()
            if n:find("pass") or n:find("buy") or n:find("join") or n:find("unlock") or n:find("plane") then
                foundRemote=o
                break
            end
        end
    end
end)

update("🗑️ Удаляю GUI...")

-- 2. Удаляем GUI покупки
pcall(function()
    local PG=L:FindFirstChild("PlayerGui")
    if PG then
        for _,gui in pairs(PG:GetChildren()) do
            if gui:IsA("ScreenGui") then
                gui:Destroy()
            end
        end
    end
end)

update("⚡ Пробую байпас...")

-- 3. Пытаемся отправить RemoteEvent
local bypassed=false
pcall(function()
    if foundRemote then
        foundRemote:FireServer(true)
        foundRemote:FireServer(1)
        foundRemote:FireServer()
        bypassed=true
    end
end)

-- 4. Размораживаем персонажа
pcall(function()
    local Char=L.Character
    if Char then
        local Hum=Char:FindFirstChild("Humanoid")
        if Hum then
            Hum.WalkSpeed=16
            Hum.JumpPower=50
        end
    end
end)

-- Результат
if bypassed then
    T.Text="✅ БАЙПАС УСПЕШЕН!\nRemote: "..(foundRemote and foundRemote.Name or "неизвестно").."\nGUI удален\nПопробуй играть!"
    T.TextColor3=Color3.new(0,1,0)
else
    T.Text="❌ НЕ УДАЛОСЬ\nRemote не найден или защита серверная\nПопробуй купить за 109 робуксов"
    T.TextColor3=Color3.new(1,0,0)
end
