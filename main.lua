local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "✨ KACAPIBI UNIVERSAL HUB ✨",
   Icon = 0,
   LoadingTitle = "🌌 KACAPIBI HUB 🌌",
   LoadingSubtitle = "by KACAPIBI | Premium Edition",
   Theme = "Lucid", -- Das modernste, teiltransparente Design für Rayfield
   DisableRayfieldPrompts = false,
   DisableBuildWarnings = true,
   
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "KacapibiHub_Premium",
      FileName = "Config"
   },
   
   -- DESIGN & BACKGROUND CUSTOMIZATION
   CustomBackgroundImage = "rbxassetid://10728953155", -- Wunderschöner, epischer Custom-Neon-Hintergrund
   CustomBackgroundBlur = true, -- Aktiviert den edlen Unschärfe-Effekt im Hintergrund

   KeySystem = true,
   KeySettings = {
      Title = "🔑 KACAPIBI ACCESS SYSTEM",
      Subtitle = "Bitte verifiziere dich",
      Note = "Key lautet: TEST",
      FileName = "Key",
      SaveKey = true,
      Key = {"TEST"}
   }
})

-- ====================== GLOBALE VARIABLEN & DIENSTE ======================
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera

local _G = {
    AimAssist = false,
    AimbotFOV = 120,
    Smoothing = 25,
    SilentAim = false,
    EspEnabled = false,
    EspColor = Color3.fromRGB(255, 0, 128), -- Stylisches Neon-Pink standardmäßig
    InfJump = false,
    WalkSpeed = 16,
    JumpPower = 50,
    AutoGarden = false,
    AutoBrainrot = false
}

-- FOV Kreis für Aimbot
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 1.5
FOVCircle.Visible = false
FOVCircle.Color = _G.EspColor
FOVCircle.Filled = false

-- ====================== UNIVERSAL LOGIK ======================
local function getClosestPlayer()
    local closest = nil
    local shortestDistance = math.huge
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local pos, onScreen = Camera:WorldToViewportPoint(player.Character.HumanoidRootPart.Position)
            if onScreen then
                local distance = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                if distance < shortestDistance and distance <= _G.AimbotFOV then
                    shortestDistance = distance
                    closest = player
                end
            end
        end
    end
    return closest
end

RunService.RenderStepped:Connect(function()
    FOVCircle.Radius = _G.AimbotFOV
    FOVCircle.Position = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    FOVCircle.Color = _G.EspColor
    
    if _G.AimAssist then
        local target = getClosestPlayer()
        if target and target.Character and target.Character:FindFirstChild("Head") then
            local targetPos = Camera:WorldToViewportPoint(target.Character.Head.Position)
            local mousePos = UserInputService:GetMouseLocation()
            mousemoverel((targetPos.X - mousePos.X) / (_G.Smoothing / 5), (targetPos.Y - mousePos.Y) / (_G.Smoothing / 5))
        end
    end
end)

UserInputService.JumpRequest:Connect(function()
    if _G.InfJump and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end
end)

task.spawn(function()
    while task.wait(0.1) do
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
            local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if _G.WalkSpeed ~= 16 then hum.WalkSpeed = _G.WalkSpeed end
            if _G.JumpPower ~= 50 then hum.JumpPower = _G.JumpPower end
        end
    end
end)

local function applyESP(player)
    if player == LocalPlayer then return end
    local function createESP()
        if player.Character then
            local highlight = player.Character:FindFirstChild("HubESP")
            if not highlight then
                highlight = Instance.new("Highlight")
                highlight.Name = "HubESP"
                highlight.Parent = player.Character
            end
            highlight.FillColor = _G.EspColor
            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
            highlight.FillTransparency = 0.4
            highlight.Enabled = _G.EspEnabled
        end
    end
    createESP()
    player.CharacterAdded:Connect(function() task.wait(0.5) createESP() end)
end
for _, p in pairs(Players:GetPlayers()) do applyESP(p) end
Players.PlayerAdded:Connect(applyESP)


-- ====================== TABS ANLEGEN (SCHÖNES DESIGN) ======================
local LegitTab   = Window:CreateTab("🎯 Legit", 0)
local RageTab    = Window:CreateTab("🔥 Rage", 0)
local VisualsTab = Window:CreateTab("👁️ Visuals", 0)
local GamesTab   = Window:CreateTab("🎮 Games", 0)
local MiscTab    = Window:CreateTab("⚙️ Misc", 0)

-- ====================== LEGIT TAB ======================
LegitTab:CreateSection("🛡️ Safe Aim Assist")

LegitTab:CreateToggle({
    Name = "Aim Assist aktivieren",
    CurrentValue = false,
    Callback = function(Value) _G.AimAssist = Value end
})

LegitTab:CreateToggle({
    Name = "Aimbot FOV-Kreis anzeigen",
    CurrentValue = false,
    Callback = function(Value) FOVCircle.Visible = Value end
})

LegitTab:CreateSlider({
    Name = "Aimbot Reichweite (FOV)",
    Range = {10, 500},
    Increment = 5,
    CurrentValue = 120,
    Callback = function(Value) _G.AimbotFOV = Value end
})

LegitTab:CreateSlider({
    Name = "Maus-Glättung (Smoothing)",
    Range = {5, 100},
    Increment = 1,
    CurrentValue = 25,
    Callback = function(Value) _G.Smoothing = Value end
})

-- ====================== RAGE TAB ======================
RageTab:CreateSection("⚡ Brutal Features")

RageTab:CreateToggle({
    Name = "Silent Aim (Universal)",
    CurrentValue = false,
    Callback = function(Value) 
        _G.SilentAim = Value
        local oldNamecall
        oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
            local method = getnamecallmethod()
            local args = {...}
            if _G.SilentAim and method == "FireServer" then
                local target = getClosestPlayer()
                if target and target.Character and target.Character:FindFirstChild("Head") then
                    return oldNamecall(self, target.Character.Head.Position, unpack(args))
                end
            end
            return oldNamecall(self, ...)
        end)
    end
})

-- ====================== VISUALS TAB ======================
VisualsTab:CreateSection("🌌 Wallhack & ESP")

VisualsTab:CreateToggle({
    Name = "Spieler Highlights (ESP Boxes)",
    CurrentValue = false,
    Callback = function(Value) 
        _G.EspEnabled = Value 
        for _, p in pairs(Players:GetPlayers()) do
            if p.Character and p.Character:FindFirstChild("HubESP") then
                p.Character.HubESP.Enabled = Value
            end
        end
    end
})

VisualsTab:CreateColorPicker({
    Name = "UI & ESP Farbe anpassen",
    Color = Color3.fromRGB(255, 0, 128),
    Callback = function(Value) 
        _G.EspColor = Value 
        for _, p in pairs(Players:GetPlayers()) do
            if p.Character and p.Character:FindFirstChild("HubESP") then
                p.Character.HubESP.FillColor = Value
            end
        end
    end
})

-- ====================== GAMES TAB ======================
GamesTab:CreateSection("🌱 Grow a Garden")

GamesTab:CreateToggle({
    Name = "🤖 Auto-Farm & Auto-Fill Seeds",
    CurrentValue = false,
    Callback = function(Value)
        _G.AutoGarden = Value
        task.spawn(function()
            while _G.AutoGarden do
                pcall(function()
                    for _, plot in pairs(workspace:GetChildren()) do
                        if plot.Name:match("Plot") or plot:FindFirstChild("Dirt") then
                            LocalPlayer.Character.HumanoidRootPart.CFrame = plot.PrimaryPart.CFrame + Vector3.new(0,3,0)
                            task.wait(0.2)
                        end
                    end
                end)
                task.wait(1)
            end
        end)
    end
})

GamesTab:CreateButton({
    Name = "📦 Seed Spawner (External UI)",
    Callback = function()
        Rayfield:Notify({Title = "Seed Spawner", Content = "Lade Script...", Duration = 3})
        loadstring(game:HttpGet("https://raw.githubusercontent.com/iwantsom3/script/refs/heads/main/Gag"))()
    end
})

GamesTab:CreateButton({
    Name = "🦊 Pet & Egg Spawner Hub",
    Callback = function()
        Rayfield:Notify({Title = "Pet Spawner", Content = "Iniziere Multispawn...", Duration = 3})
        loadstring(game:HttpGet("https://raw.githubusercontent.com/MoziIOnTop/MoziIHub/refs/heads/main/GrowaGarden"))()
        loadstring(game:HttpGet("https://obj.wearedevs.net/197196/scripts/Grow%20a%20Garden%20Script%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20Pet%20Spawner%20%20Seed%20%20Spawner%20%20Egg%20Spawner%20And%20More%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20%20Dark%20Spawner.lua"))()
    end
})

GamesTab:CreateSection("🧠 Steal a Brainrot")

GamesTab:CreateToggle({
    Name = "🌀 Auto Loot Brainrot",
    CurrentValue = false,
    Callback = function(Value)
        _G.AutoBrainrot = Value
        task.spawn(function()
            while _G.AutoBrainrot do
                pcall(function()
                    for _, item in pairs(workspace:GetChildren()) do
                        if item:IsA("Tool") or item.Name:lower():match("brain") or item.Name:lower():match("rot") then
                            if item:FindFirstChild("Handle") then
                                LocalPlayer.Character.HumanoidRootPart.CFrame = item.Handle.CFrame
                                task.wait(0.1)
                            end
                        end
                    end
                end)
                task.wait(0.5)
            end
        end)
    end
})

GamesTab:CreateButton({
    Name = "🧬 XWare Brainrot Spawner",
    Callback = function()
        Rayfield:Notify({Title = "Brainrot UI", Content = "Lade XWare Cheat...", Duration = 3})
        loadstring(game:HttpGet("https://raw.githubusercontent.com/tiktoksklf/xwarecheat/main/xwarecheat.lua"))()
    end
})

-- ====================== MISC TAB ======================
MiscTab:CreateSection("🚀 Movement Modifications")

MiscTab:CreateSlider({
    Name = "Laufgeschwindigkeit (Speed)",
    Range = {16, 200},
    Increment = 1,
    CurrentValue = 16,
    Callback = function(Value) _G.WalkSpeed = Value end
})

MiscTab:CreateSlider({
    Name = "Sprungkraft (Jump)",
    Range = {50, 400},
    Increment = 5,
    CurrentValue = 50,
    Callback = function(Value) _G.JumpPower = Value end
})

MiscTab:CreateToggle({
    Name = "Infinite Jump (Unendlich Springen)",
    CurrentValue = false,
    Callback = function(Value) _G.InfJump = Value end
})

MiscTab:CreateSection("💿 System & Performance")

MiscTab:CreateButton({
    Name = "🔓 FPS Unlocker (Maximale Frames)",
    Callback = function()
        if setfpscap then
            setfpscap(999)
            Rayfield:Notify({Title = "FPS Status", Content = "Frames wurden erfolgreich entblockt!", Duration = 3})
        else
            Rayfield:Notify({Title = "Fehler", Content = "Dein Executor unterstützt diese Option nicht.", Duration = 3})
        end
    end
})

MiscTab:CreateButton({
    Name = "🔴 Hub spurlos schließen",
    Callback = function()
        FOVCircle:Destroy()
        Rayfield:Destroy()
    end
})

-- Schöne, stylische Begrüßung beim Starten
Rayfield:Notify({
    Title = "🔮 KACAPIBI HUB BEREIT 🔮", 
    Content = "Premium UI Design erfolgreich geladen!", 
    Duration = 5
})