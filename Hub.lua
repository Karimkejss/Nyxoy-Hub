-- GAG 2 Nyxoy Scripts
task.wait(2)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")

local ui = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()

local window = ui:CreateWindow({
    Title = "GAG 2 Nyxoy Scripts",
    Size = UDim2.fromOffset(600, 450),
    Theme = "Dark"
})

-- Stealing Tab
local stealingTab = window:Tab({Title = "Stealing", Icon = "lock"})
stealingTab:Toggle({
    Title = "Auto Steal -Very Glitched-",
    Default = false,
    Callback = function(state)
        if state then
            loadstring(game:HttpGet("https://raw.githubusercontent.com/lxte/projects/refs/heads/main/Games/GrowAGarden/PlantStealer.luau"))()
        end
    end
})

-- Garden Tab
local gardenTab = window:Tab({Title = "Garden", Icon = "leaf"})
local sellActive = false
gardenTab:Toggle({
    Title = "Auto Sell",
    Default = false,
    Callback = function(state)
        sellActive = state
        if sellActive then
            spawn(function()
                while sellActive do
                    pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Lutosys/opensrc/refs/heads/main/gag2autosell.lua"))() end)
                    task.wait(5)
                end
            end)
        end
    end
})

local harvestActive = false
local function harvestAll()
    local gardens = Workspace:FindFirstChild("Gardens")
    if not gardens then return end
    local myPlot = nil
    for _, plot in ipairs(gardens:GetChildren()) do
        local sign = plot:FindFirstChild("Signs") and plot.Signs:FindFirstChild("Garden")
        if sign and sign.CorePart.SurfaceGui.Player.TextLabel.Text == LocalPlayer.Name then
            myPlot = plot
            break
        end
    end
    if myPlot and myPlot:FindFirstChild("Plants") then
        for _, plant in ipairs(myPlot.Plants:GetChildren()) do
            if not harvestActive then break end
            local prompt = plant:FindFirstChild("HarvestPart") and plant.HarvestPart:FindFirstChild("HarvestPrompt")
            if prompt then
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    LocalPlayer.Character.HumanoidRootPart.CFrame = prompt.Parent.CFrame
                end
                fireproximityprompt(prompt)
            end
            task.wait(0.2)
        end
    end
end

gardenTab:Toggle({
    Title = "Auto Harvest All Fruit",
    Default = false,
    Callback = function(state)
        harvestActive = state
        if harvestActive then
            spawn(function()
                while harvestActive do harvestAll() task.wait(1) end
            end)
        end
    end
})

-- Player Tab
local playerTab = window:Tab({Title = "Player", Icon = "user"})
playerTab:Slider({Title = "WalkSpeed", Min = 16, Max = 150, Default = 16, Callback = function(v) 
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then LocalPlayer.Character.Humanoid.WalkSpeed = v end 
end})
playerTab:Slider({Title = "JumpPower", Min = 50, Max = 300, Default = 50, Callback = function(v) 
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then LocalPlayer.Character.Humanoid.JumpPower = v end 
end})

local noclip = false
RunService.Stepped:Connect(function()
    if noclip and LocalPlayer.Character then
        for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end)
playerTab:Toggle({Title = "Noclip", Default = false, Callback = function(s) noclip = s end})

local flying = false
playerTab:Toggle({Title = "Fly", Default = false, Callback = function(s)
    flying = s
    if flying then
        local root = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local bv = Instance.new("BodyVelocity", root)
        bv.Velocity = Vector3.new(0, 0, 0)
        bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        spawn(function()
            while flying do task.wait() bv.Velocity = Vector3.new(0, 0, 0) end
            bv:Destroy()
        end)
    end
end})

-- Misc Tab
local miscTab = window:Tab({Title = "Misc", Icon = "settings"})
miscTab:Toggle({Title = "No Proximity Prompt Hold", Default = false, Callback = function(s)
    if s then
        for _, v in pairs(Workspace:GetDescendants()) do
            if v:IsA("ProximityPrompt") then v.HoldDuration = 0 end
        end
    end
end})

-- Server Tab
local serverTab = window:Tab({Title = "Server", Icon = "server"})
serverTab:Button({Title = "Server Rejoin", Callback = function() TeleportService:Teleport(game.PlaceId, LocalPlayer) end})
serverTab:Button({Title = "Server Hop", Callback = function() 
    local servers = game:GetService("HttpService"):JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?limit=100")).data
    for _, s in pairs(servers) do if s.playing < s.maxPlayers then TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, LocalPlayer) break end end
end})

-- Other Tabs
local buyTransferTab = window:Tab({Title = "Auto Buy / Transfer", Icon = "shopping-cart"})
buyTransferTab:Button({Title = "Open Auto Buy / Transfer", Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/exploit-luau/gag2-auto-buy-bulk-transfer/refs/heads/main/script"))() end})

local dupeTab = window:Tab({Title = "Dupe / Spawner", Icon = "box"})
dupeTab:Button({Title = "Open Spawner / Duper -VISUAL AND MIGHT STEAL YOUR SEEDS-", Callback = function() loadstring(game:HttpGet("https://f2pcenter.com/gag2dupe"))() end})

print("GAG 2 Nyxoy Scripts loaded successfully.")
