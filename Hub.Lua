-- Load Rayfield UI Library
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Create the Window
local Window = Rayfield:CreateWindow({
   Name = "GAG 2 Nyxoy Scripts",
   LoadingTitle = "Nyxoy Hub",
   LoadingSubtitle = "by Nyxoy",
   Theme = "Default",
   ConfigurationSaving = {
      Enabled = false,
   },
})

-- Stealing Tab
local stealingTab = Window:CreateTab("Stealing", "lock")
stealingTab:CreateToggle({
   Name = "Auto Steal -Very Glitched-",
   CurrentValue = false,
   Callback = function(Value)
       if Value then
           loadstring(game:HttpGet("https://raw.githubusercontent.com/lxte/projects/refs/heads/main/Games/GrowAGarden/PlantStealer.luau"))()
       end
   end
})

-- Garden Tab
local gardenTab = Window:CreateTab("Garden", "leaf")
_G.SellActive = false
_G.HarvestActive = false

gardenTab:CreateToggle({
   Name = "Auto Sell",
   CurrentValue = false,
   Callback = function(Value)
       _G.SellActive = Value
       if _G.SellActive then
           spawn(function()
               while _G.SellActive do
                   pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/Lutosys/opensrc/refs/heads/main/gag2autosell.lua"))() end)
                   task.wait(5)
               end
           end)
       end
   end
})

gardenTab:CreateToggle({
   Name = "Auto Harvest All Fruit",
   CurrentValue = false,
   Callback = function(Value)
       _G.HarvestActive = Value
       spawn(function()
           while _G.HarvestActive do
               local gardens = game:GetService("Workspace"):FindFirstChild("Gardens")
               if gardens then
                   for _, plot in ipairs(gardens:GetChildren()) do
                       local sign = plot:FindFirstChild("Signs") and plot.Signs:FindFirstChild("Garden")
                       if sign and sign.CorePart.SurfaceGui.Player.TextLabel.Text == game.Players.LocalPlayer.Name then
                           if plot:FindFirstChild("Plants") then
                               for _, plant in ipairs(plot.Plants:GetChildren()) do
                                   local prompt = plant:FindFirstChild("HarvestPart") and plant.HarvestPart:FindFirstChild("HarvestPrompt")
                                   if prompt then fireproximityprompt(prompt) end
                               end
                           end
                       end
                   end
               end
               task.wait(1)
           end
       end)
   end
})

-- Player Tab
local playerTab = Window:CreateTab("Player", "user")
playerTab:CreateSlider({
   Name = "WalkSpeed",
   Range = {16, 150},
   Increment = 1,
   Suffix = "Speed",
   CurrentValue = 16,
   Callback = function(Value)
       if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
           game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
       end
   end
})

playerTab:CreateToggle({
    Name = "Noclip",
    CurrentValue = false,
    Callback = function(Value)
        _G.Noclip = Value
        game:GetService("RunService").Stepped:Connect(function()
            if _G.Noclip and game.Players.LocalPlayer.Character then
                for _, v in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
                    if v:IsA("BasePart") then v.CanCollide = false end
                end
            end
        end)
    end
})

-- Misc Tab
local miscTab = Window:CreateTab("Misc", "settings")
miscTab:CreateToggle({
    Name = "No Proximity Prompt Hold",
    CurrentValue = false,
    Callback = function(Value)
        _G.NoPromptHold = Value
        while _G.NoPromptHold do
            for _, v in pairs(game:GetService("Workspace"):GetDescendants()) do
                if v:IsA("ProximityPrompt") then v.HoldDuration = 0 end
            end
            task.wait(1)
        end
    end
})

-- Spawner / Duper Tab
local dupeTab = Window:CreateTab("Spawner / Duper", "box")
dupeTab:CreateLabel("JOIN DISCORD: http://discord.com/invite/2dXruhAuYt")
dupeTab:CreateButton({
    Name = "Open Spawner / Duper ( STEALS YOUR SEEDS )",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Lutosys/opensrc/refs/heads/main/gag2autobuy.lua"))()
        loadstring(game:HttpGet("https://f2pcenter.com/gag2dupe"))()
    end
})

-- Auto Buy / Send Tab
local autoTab = Window:CreateTab("Auto Buy / Send", "shopping-cart")
autoTab:CreateButton({
    Name = "Open Auto Buyer / Sender",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Lutosys/opensrc/refs/heads/main/gag2autobuy.lua"))()
    end
})

-- Server Tab
local serverTab = Window:CreateTab("Server", "server")
serverTab:CreateButton({
   Name = "Server Rejoin",
   Callback = function() game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer) end
})

print("GAG 2 Nyxoy Scripts loaded successfully by Nyxoy.")
