local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

-- Creazione della finestra principale
local Window = Fluent:CreateWindow({
    Title = "Training & Wins Project",
    SubTitle = "Automations - V1.0",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 480),
    Acrylic = false,
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.LeftControl
})

-- Creazione delle schede
local Tabs = {
    Main = Window:AddTab({ Title = "Automazioni", Icon = "zap" }),
    Settings = Window:AddTab({ Title = "Impostazioni", Icon = "settings" })
}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer

-- Percorso del RemoteEvent per il Train ricavato dal tuo codice
local trainRemote = ReplicatedStorage:WaitForChild("Aidan")
    :WaitForChild("Packages")
    :WaitForChild("Networker")
    :WaitForChild("leifstout_networker@0.3.0")
    :WaitForChild("networker")
    :WaitForChild("_remotes")
    :WaitForChild("LevelService")
    :WaitForChild("RemoteEvent")

-- Stati dei Toggle
local autoTrainActive = false
local autoWinsActive = false

-- Coordinate estratte dal World Pivot fornito
local winCFrame = CFrame.new(-245.811096, 1.59073925, -683.488953, -1, 0, 0, 0, 1, 0, 0, 0, -1)

-- ==========================================
-- SCHEDA PRINCIPALE: AUTOMAZIONI
-- ==========================================
Tabs.Main:AddSection("Allenamento")

Tabs.Main:AddToggle("AutoTrainToggle", {
    Title = "Auto Train (Emerald)",
    Description = "Invia la richiesta di allenamento ogni 0.1 secondi",
    Default = false,
    Callback = function(Value)
        autoTrainActive = Value
        if autoTrainActive then
            task.spawn(function()
                while autoTrainActive do
                    pcall(function()
                        local args = {
                            "TrainingTick",
                            "Emerald"
                        }
                        trainRemote:FireServer(unpack(args))
                    end)
                    task.wait(0.1) -- Intervallo richiesto di 0.1 secondi
                end
            end)
        end
    end
})

Tabs.Main:AddSection("Vittorie Automatiche")

Tabs.Main:AddToggle("AutoWinsToggle", {
    Title = "Auto Wins (Loop Teleport)",
    Description = "Teletrasporta costantemente al Pivot della zona vittoria",
    Default = false,
    Callback = function(Value)
        autoWinsActive = Value
        if autoWinsActive then
            task.spawn(function()
                while autoWinsActive do
                    pcall(function()
                        local character = localPlayer.Character
                        if character then
                            character:PivotTo(winCFrame)
                        end
                    end)
                    task.wait(0.5) -- Delay per evitare di buggare il caricamento del server tra una vittoria e l'altra
                end
            end)
        end
    end
})

-- ==========================================
-- SCHEDA IMPOSTAZIONI
-- ==========================================
Tabs.Settings:AddSection("Interfaccia")

Tabs.Settings:AddButton({
    Title = "Chiudi Menu",
    Description = "Elimina la UI corrente",
    Callback = function()
        Window:Destroy()
    end
})

Window:SelectTab(1)