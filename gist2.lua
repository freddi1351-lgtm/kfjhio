-- HIJACK PLANE ULTIMATE BYPASS
local G=game:GetService("CoreGui")
local P=game:GetService("Players")
local L=P.LocalPlayer
local RS=game:GetService("ReplicatedStorage")
local SS=game:GetService("ServerStorage")
local MPS=game:GetService("MarketplaceService")
local TS=game:GetService("TeleportService")

if G:FindFirstChild("UltimateBypass") then G:FindFirstChild("UltimateBypass"):Destroy() end

local SG=Instance.new("ScreenGui",G)
SG.Name="UltimateBypass"

local F=Instance.new("Frame",SG)
F.Size=UDim2.new(0.7,0,0.7,0)
F.Position=UDim2.new(0.15,0,0.15,0)
F.BackgroundColor3=Color3.fromRGB(15,15,15)
F.BorderSizePixel=0
F.Active=true
F.Draggable=true

local UC=Instance.new("UICorner",F)
UC.CornerRadius=UDim.new(0,10)

local T=Instance.new("TextLabel",F)
T.Size=UDim2.new(1,-20,1,-20)
T.Position=UDim2.new(0,10,0,10)
T.BackgroundTransparency=1
T.Text="ЗАГРУЗКА..."
T.TextColor3=Color3.new(1,1,1)
T.TextSize=16
T.Font=Enum.Font.GothamBold
T.TextWrapped=true
T.TextXAlignment=Enum.TextXAlignment.Left
T.TextYAlignment=Enum.TextYAlignment.Top

local X=Instance.new("TextButton",F)
X.Size=UDim2.new(0,30,0,30)
X.Position=UDim2.new(1,-35,0,5)
X.BackgroundColor3=Color3.new(1,0,0)
X.Text="X"
X.TextColor3=Color3.new(1,1,1)
X.Font=Enum.Font.GothamBold
Instance.new("UICorner",X).CornerRadius=UDim.new(0,15)
X.MouseButton1Click:Connect(function() SG:Destroy() end)

local log=""
local function add(msg)
    log=log..msg.."\n"
    T.Text=log
    wait(0.2)
end

add("=== HIJACK PLANE ULTIMATE BYPASS ===")
add("")

-- 1. Удаляем все GUI
add("🗑️ ШАГ 1: УДАЛЕНИЕ GUI")
pcall(function()
    local PG=L:FindFirstChild("PlayerGui")
    if PG then
        local count=0
        for _,gui in pairs(PG:GetChildren()) do
            if gui:IsA("ScreenGui") or gui:IsA("BillboardGui") or gui:IsA("SurfaceGui") then
                gui:Destroy()
                count=count+1
            end
        end
        add("   Удалено GUI: "..count)
    else
        add("   PlayerGui не найден")
    end
end)
add("")

-- 2. Ищем RemoteEvents везде
add("🔍 ШАГ 2: ПОИСК REMOTE EVENTS")
local remotes={}
local searchPlaces={
    {name="ReplicatedStorage",obj=RS},
    {name="Workspace",obj=workspace},
    {name="Lighting",obj=game:GetService("Lighting")},
    {name="SoundService",obj=game:GetService("SoundService")},
    {name="StarterGui",obj=game:GetService("StarterGui")},
    {name="StarterPlayer",obj=game:GetService("StarterPlayer")},
}

for _,place in pairs(searchPlaces) do
    pcall(function()
        for _,o in pairs(place.obj:GetChildren()) do
            if o:IsA("RemoteEvent") or o:IsA("RemoteFunction") or o:IsA("BindableEvent") then
                local n=o.Name:lower()
                if n:find("pass") or n:find("buy") or n:find("join") or n:find("unlock") or 
                   n:find("plane") or n:find("access") or n:find("start") or n:find("fly") or
                   n:find("hijack") or n:find("enter") or n:find("load") or n:find("game") then
                    table.insert(remotes,o)
                    add("   ["..place.name.."] "..o.Name.." ("..o.ClassName..")")
                end
            end
        end
    end)
end
add("   Найдено: "..#remotes)
add("")

-- 3. Пытаемся использовать RemoteEvents
add("⚡ ШАГ 3: ОТПРАВКА REMOTE EVENTS")
local success=false
for _,rem in pairs(remotes) do
    pcall(function()
        add("   Пробую: "..rem.Name)
        rem:FireServer(true)
        rem:FireServer(1)
        rem:FireServer()
        rem:FireServer(L.UserId)
        rem:FireServer("bypass")
        success=true
    end)
end
add("")

-- 4. Hook MarketplaceService
add("🔧 ШАГ 4: ПОДМЕНА MARKETPLACE")
local hookSuccess=false
pcall(function()
    if hookfunction then
        hookfunction(MPS.UserOwnsGamePassAsync, function(self,userId,gamepassId)
            return true
        end)
        hookSuccess=true
        add("   hookfunction применен!")
    else
        add("   hookfunction недоступен")
    end
end)
add("")

-- 5. Ищем телепорты и зоны
add("🚪 ШАГ 5: ПОИСК ТЕЛЕПОРТОВ")
local teleports={}
pcall(function()
    for _,o in pairs(workspace:GetChildren()) do
        if o:IsA("Model") or o:IsA("Folder") then
            local n=o.Name:lower()
            if n:find("plane") or n:find("air") or n:find("fly") or n:find("spawn") or 
               n:find("lobby") or n:find("game") or n:find("zone") or n:find("area") then
                table.insert(teleports,o)
                add("   Найдено: "..o.Name)
            end
        end
    end
end)
add("")

-- 6. Телепортируем персонажа
add("🏃 ШАГ 6: ТЕЛЕПОРТАЦИЯ ПЕРСОНАЖА")
pcall(function()
    local Char=L.Character
    if Char then
        local Root=Char:FindFirstChild("HumanoidRootPart")
        local Hum=Char:FindFirstChild("Humanoid")
        
        if Hum then
            Hum.WalkSpeed=16
            Hum.JumpPower=50
            Hum.PlatformStand=false
            add("   Персонаж разморожен")
        end
        
        if Root and #teleports>0 then
            for _,tp in pairs(teleports) do
                pcall(function()
                    local primary=tp:FindFirstChild("HumanoidRootPart") or tp:FindFirstChild("PrimaryPart") or tp:FindFirstChildWhichIsA("BasePart")
                    if primary then
                        Root.CFrame=primary.CFrame+Vector3.new(0,5,0)
                        add("   Телепорт к: "..tp.Name)
                        wait(1)
                    end
                end)
            end
        end
    else
        add("   Персонаж не найден")
    end
end)
add("")

-- 7. Финальный отчет
add("=== РЕЗУЛЬТАТ ===")
if success then
    add("✅ REMOTE EVENTS ОТПРАВЛЕНЫ")
    add("   Попробуй взаимодействовать с игрой")
elseif hookSuccess then
    add("⚠️ HOOK ПРИМЕНЕН, НО НЕТ REMOTE")
    add("   Попробуй нажать кнопку покупки в игре")
elseif #teleports>0 then
    add("⚠️ НАЙДЕНЫ ТЕЛЕПОРТЫ")
    add("   Персонаж должен быть перемещен")
else
    add("❌ ВСЕ СПОСОБЫ НЕ УДАЛИСЬ")
    add("   Защита серверная, нужен геймпасс")
end
add("")
add("Нажми X чтобы закрыть")
