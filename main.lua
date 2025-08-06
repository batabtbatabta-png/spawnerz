-- Load Luna UI
local Luna = loadstring(game:HttpGet("https://raw.githubusercontent.com/Nebula-Softworks/Luna-Interface-Suite/refs/heads/master/source.lua", true))()

-- Load Spawner Script
local Spawner = loadstring(game:HttpGet("https://codeberg.org/darkdarkdark/roblox/raw/branch/main/Spawner.lua"))()

-- Create Luna Window with Key System
local Window = Luna:CreateWindow({
    Name = "Spawner UI",
    Subtitle = "Custom Luna Integration",
    LogoID = nil,
    LoadingEnabled = false,
    ConfigSettings = { ConfigFolder = "SpawnerUI" },
    KeySystem = true,
    KeySettings = {
        Title = "Spawner Key System",
        Subtitle = "Enter your key to use",
        Note = "Your key is required to use this script!",
        SaveInRoot = false,
        SaveKey = true,
        Key = {"spawner123private"},
        SecondAction = {Enabled = false}
    }
})

-- Home Tab
Window:CreateHomeTab({
    SupportedExecutors = {"Synapse X","Krnl","ProtoSmasher"},
    DiscordInvite = "1234",
    Icon = 1
})

-- Spawner Tab
local SpawnerTab = Window:CreateTab({
    Name = "Spawner",
    Icon = "pets",
    ShowTitle = true
})

-- Get dynamic data
local pets = Spawner.GetPets()
local seeds = Spawner.GetSeeds()
local eggs = Spawner.GetEggs()
local spinables = {"Sunflower"} -- Add more if needed

-- Sliders for KG, Age, and Amount
local petKG = 1
local petAge = 1
local spawnAmount = 1

SpawnerTab:CreateSlider({
    Name = "Pet KG",
    Range = {1, 100},
    Increment = 1,
    CurrentValue = 1,
    Callback = function(Value)
        petKG = tonumber(Value) or 1
    end
}, "PetKGSlider")

SpawnerTab:CreateSlider({
    Name = "Pet Age",
    Range = {1, 50},
    Increment = 1,
    CurrentValue = 1,
    Callback = function(Value)
        petAge = tonumber(Value) or 1
    end
}, "PetAgeSlider")

SpawnerTab:CreateSlider({
    Name = "Amount",
    Range = {1, 200},
    Increment = 1,
    CurrentValue = 1,
    Callback = function(Value)
        spawnAmount = tonumber(Value) or 1
    end
}, "AmountSlider")

-- Pet Dropdown
SpawnerTab:CreateDropdown({
    Name = "Spawn Pet",
    Options = pets,
    CurrentOption = {pets[1]},
    MultipleOptions = false,
    Callback = function(selection)
        local petName = type(selection) == "table" and selection[1] or selection
        if petName then
            for i = 1, spawnAmount do
                Spawner.SpawnPet(petName, petKG, petAge)
            end
            print("Spawned "..spawnAmount.." "..petName.." with KG "..petKG.." and Age "..petAge)
        end
    end
}, "PetDropdown")

-- Seed Dropdown
SpawnerTab:CreateDropdown({
    Name = "Spawn Seed",
    Options = seeds,
    CurrentOption = {seeds[1]},
    MultipleOptions = false,
    Callback = function(selection)
        local seedName = type(selection) == "table" and selection[1] or selection
        if seedName then
            for i = 1, spawnAmount do
                Spawner.SpawnSeed(seedName)
            end
            print("Spawned "..spawnAmount.." "..seedName)
        end
    end
}, "SeedDropdown")

-- Egg Dropdown
SpawnerTab:CreateDropdown({
    Name = "Spawn Egg",
    Options = eggs,
    CurrentOption = {eggs[1]},
    MultipleOptions = false,
    Callback = function(selection)
        local eggName = type(selection) == "table" and selection[1] or selection
        if eggName then
            for i = 1, spawnAmount do
                Spawner.SpawnEgg(eggName)
            end
            print("Spawned "..spawnAmount.." "..eggName)
        end
    end
}, "EggDropdown")

-- Spin Dropdown (no auto-spin)
SpawnerTab:CreateDropdown({
    Name = "Spin",
    Options = spinables,
    CurrentOption = {},
    MultipleOptions = false,
    Callback = function(selection)
        local spinName = type(selection) == "table" and selection[1] or selection
        if spinName then
            for i = 1, spawnAmount do
                Spawner.Spin(spinName)
            end
            print("Spun "..spawnAmount.." times "..spinName)
        end
    end
}, "SpinDropdown")
