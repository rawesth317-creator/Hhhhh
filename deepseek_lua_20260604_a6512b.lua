local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local discordLink = "https://discord.gg/95MJ2aWNG"
local tiktokLink  = "https://www.tiktok.com/@valerioeditz"
pcall(function()
    local raw = game:HttpGet("https://pastebin.com/raw/Rd2t1LyC")
    for key, value in raw:gmatch("(%w+)%s*=%s*(https?://%S+)") do
        if key == "discord" then discordLink = value end
        if key == "tiktok"  then tiktokLink  = value end
    end
end)

local cryingId = 0
local moazamId = 0
pcall(function()
    cryingId = Players:GetUserIdFromNameAsync("cryingforgrace")
end)
pcall(function()
    moazamId = Players:GetUserIdFromNameAsync("moazamsw")
end)

local Window = WindUI:CreateWindow({
    Title = "RuzHub",
    Icon = "zap",
    Author = "by cryingforgrace",
    Folder = "RuzHub",
    Size = UDim2.fromOffset(680, 580),
    Transparent = true,
    Theme = "Midnight",
    Resizable = true,
    SideBarWidth = 200,
    NewElements = true,
    User = { Enabled = true, Anonymous = false },
})

local HomeTab    = Window:Tab({ Title = "Home",      Icon = "house",      Border = true })
local AvatarTab  = Window:Tab({ Title = "Avatar",    Icon = "shirt",      Border = true })
local MoveTab    = Window:Tab({ Title = "Movement",  Icon = "footprints", Border = true })
local CombatTab  = Window:Tab({ Title = "Combat",    Icon = "sword",      Border = true })
local UtilTab    = Window:Tab({ Title = "Utilities", Icon = "wrench",     Border = true })
local VisualTab  = Window:Tab({ Title = "Visual",    Icon = "eye",        Border = true })
local SkyTab     = Window:Tab({ Title = "Skybox",    Icon = "cloud-sun",  Border = true })
local CrossTab   = Window:Tab({ Title = "Crosshair", Icon = "crosshair",  Border = true })
local ConfigTab  = Window:Tab({ Title = "Config",    Icon = "settings",   Border = true })

local sharedFovSize  = 70
local sharedFovColor = Color3.fromRGB(255, 0, 0)
local flingTargetValue = nil
local instantFlickToggle
local legitFlickToggle

-- =====================
--      HOME TAB
-- =====================
task.spawn(function()
    local accountAge = LocalPlayer.AccountAge
    local years  = math.floor(accountAge / 365)
    local months = math.floor((accountAge % 365) / 30)
    local days   = accountAge % 30
    local ageStr = ""
    if years > 0  then ageStr = years .. " year(s) " end
    if months > 0 then ageStr = ageStr .. months .. " month(s) " end
    ageStr = ageStr .. days .. " day(s)"

    local HomeProfileSection = HomeTab:Section({ Title = "Profile", Box = true, BoxBorder = true, Opened = true })
    task.wait()
    HomeProfileSection:Paragraph({
        Title = "Hello, " .. LocalPlayer.DisplayName .. "!",
        Desc  = "Account Age: " .. ageStr .. "\nUser ID: " .. tostring(LocalPlayer.UserId),
        Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(LocalPlayer.UserId) .. "&width=150&height=150&format=png",
        ImageSize = 48,
    })

    task.wait()
    HomeTab:Space()

    local HomeCommunitySection = HomeTab:Section({ Title = "Our Community", Box = true, BoxBorder = true, Opened = true })
    task.wait()
    HomeCommunitySection:Paragraph({
        Title = "Our Community!",
        Desc  = "Join our Discord for support, updates, and more.",
        Image = "users",
        ImageSize = 36,
        Buttons = {
            {
                Title = "Copy Discord Invite",
                Icon  = "copy",
                Callback = function()
                    setclipboard(discordLink)
                    WindUI:Notify({ Title = "Discord", Content = "Invite link copied!", Icon = "check", Duration = 3 })
                end,
            },
            {
                Title = "Copy TikTok Link",
                Icon  = "video",
                Callback = function()
                    setclipboard(tiktokLink)
                    WindUI:Notify({ Title = "TikTok", Content = "TikTok link copied!", Icon = "check", Duration = 3 })
                end,
            },
        },
    })

    task.wait()
    HomeTab:Space()

    local HomeDevSection = HomeTab:Section({ Title = "Development Team", Box = true, BoxBorder = true, Opened = true })
    task.wait()
    local DevGroup = HomeDevSection:Group({})
    task.wait()
    DevGroup:Paragraph({
        Title = "cryingforgrace",
        Desc  = "Founder",
        Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(cryingId) .. "&width=150&height=150&format=png",
        ImageSize = 48,
    })
    task.wait()
    DevGroup:Space()
    task.wait()
    DevGroup:Paragraph({
        Title = "57x",
        Desc  = "Content Creator",
        Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(moazamId) .. "&width=150&height=150&format=png",
        ImageSize = 48,
    })
end)

-- =====================
--      AVATAR TAB
-- =====================
task.spawn(function()
    task.wait(0.1)
    local AvatarCosmeticsSection = AvatarTab:Section({ Title = "Cosmetics", Box = true, BoxBorder = true, Opened = true })
    task.wait()
    AvatarCosmeticsSection:Toggle({ Title = "Free Headless", Desc = "Makes your head invisible (local only)", Icon = "eye-off", Value = false, Callback = function(state) end })
    task.wait()
    AvatarCosmeticsSection:Space()
    task.wait()
    AvatarCosmeticsSection:Toggle({ Title = "Free Korblox", Desc = "Applies Korblox appearance to right leg (local only)", Icon = "bone", Value = false, Callback = function(state) end })

    task.wait()
    AvatarTab:Space()

    local AvatarCharSection = AvatarTab:Section({ Title = "Character", Box = true, BoxBorder = true, Opened = true })
    task.wait()
    AvatarCharSection:Input({ Title = "Change Character", Desc = "Enter a username to wear their avatar", Icon = "user-search", Placeholder = "Enter username...", Callback = function(text) end })
    task.wait()
    AvatarCharSection:Space()
    task.wait()
    AvatarCharSection:Button({ Title = "Apply Avatar", Desc = "Load the entered player's appearance", Icon = "shirt", Callback = function() end })
    task.wait()
    AvatarCharSection:Space()
    task.wait()
    AvatarCharSection:Button({ Title = "Reset Avatar", Desc = "Revert back to your original appearance", Icon = "rotate-ccw", Callback = function() end })
end)

-- =====================
--     MOVEMENT TAB
-- =====================
task.spawn(function()
    task.wait(0.2)
    local MoveSection = MoveTab:Section({ Title = "Movement", Box = true, BoxBorder = true, Opened = true })
    task.wait()
    MoveSection:Toggle({ Title = "Walk Speed", Desc = "Enable custom walk speed", Icon = "footprints", Value = false, Callback = function(state) end })
    task.wait()
    MoveSection:Slider({ Title = "Speed Value", Desc = "Character movement speed", Icon = "gauge", Step = 1, Value = { Min = 16, Max = 500, Default = 16 }, Callback = function(value) end })
    task.wait()
    MoveSection:Space()
    task.wait()
    MoveSection:Toggle({ Title = "Jump Power", Desc = "Enable custom jump power", Icon = "arrow-up", Value = false, Callback = function(state) end })
    task.wait()
    MoveSection:Slider({ Title = "Jump Value", Desc = "Character jump height", Icon = "chevrons-up", Step = 1, Value = { Min = 50, Max = 500, Default = 50 }, Callback = function(value) end })
    task.wait()
    MoveSection:Space()
    task.wait()
    MoveSection:Toggle({ Title = "Infinite Jump", Desc = "Jump while in the air", Icon = "repeat", Value = false, Callback = function(state) end })
    task.wait()
    MoveSection:Space()
    task.wait()
    MoveSection:Toggle({ Title = "Noclip", Desc = "Walk through walls", Icon = "ghost", Value = false, Callback = function(state) end })
end)

-- =====================
--      COMBAT TAB
-- =====================
task.spawn(function()
    task.wait(0.3)

    -- SHERIFF
    local SheriffSection = CombatTab:Section({ Title = "Sheriff", Box = true, BoxBorder = true, Opened = true })
    task.wait()
    local SheriffGroup = SheriffSection:Group({})
    task.wait()
    SheriffGroup:Toggle({ Title = "Load Shoot Button", Desc = "Enable on-screen shoot button", Icon = "mouse-pointer-click", Value = false, Callback = function(state) end })
    task.wait()
    SheriffGroup:Space()
    task.wait()
    SheriffGroup:Toggle({ Title = "Silent Aim", Desc = "Activate silent aim for sheriff gun", Icon = "crosshair", Value = false, Callback = function(state) end })
    task.wait()
    SheriffGroup:Dropdown({ Title = "Target Part", Desc = "Which body part to aim at", Icon = "locate", Value = "HumanoidRootPart", Values = { "HumanoidRootPart", "Head", "Torso", "Leg" }, Callback = function(value) end })
    task.wait()
    SheriffGroup:Space()
    task.wait()
    SheriffGroup:Toggle({ Title = "FOV Enabled", Desc = "Show FOV circle on screen", Icon = "circle-dashed", Value = false, Callback = function(state) end })
    task.wait()
    SheriffGroup:Slider({ Title = "FOV Size", Desc = "FOV circle radius (shared with Knife Silent Aim)", Icon = "scan", Step = 1, Value = { Min = 20, Max = 120, Default = 70 }, Callback = function(value) sharedFovSize = value end })
    task.wait()
    SheriffGroup:Colorpicker({ Title = "FOV Color", Desc = "FOV circle color (shared with Knife Silent Aim)", Icon = "palette", Default = Color3.fromRGB(255, 0, 0), Transparency = 0, Callback = function(color) sharedFovColor = color end })
    task.wait()
    SheriffGroup:Space()
    task.wait()
    SheriffGroup:Toggle({ Title = "WallBang", Desc = "Shoot through walls", Icon = "shield-x", Value = false, Callback = function(state) end })

    task.wait()
    CombatTab:Space()

    -- MURDERER
    local MurdererSection = CombatTab:Section({ Title = "Murderer", Box = true, BoxBorder = true, Opened = true })
    task.wait()
    local MurdererGroup = MurdererSection:Group({})
    task.wait()
    MurdererGroup:Toggle({ Title = "Load Throw Knife", Desc = "Enable throw knife assist", Icon = "knife", Value = false, Callback = function(state) end })
    task.wait()
    MurdererGroup:Space()
    task.wait()
    MurdererGroup:Button({ Title = "Hold Everyone Hostage", Desc = "Holds everyone as hostage", Icon = "handcuffs", Callback = function() end })
    task.wait()
    MurdererGroup:Space()
    task.wait()
    MurdererGroup:Toggle({ Title = "Knife Silent Aim", Desc = "Silent aim for knife throws (shares FOV settings with Sheriff)", Icon = "crosshair", Value = false, Callback = function(state) end })

    task.wait()
    CombatTab:Space()

    -- GENERAL
    local GeneralSection = CombatTab:Section({ Title = "General", Box = true, BoxBorder = true, Opened = true })
    task.wait()
    local GeneralGroup = GeneralSection:Group({})
    task.wait()

    local playerNames = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(playerNames, p.Name) end
    end

    GeneralGroup:Button({ Title = "Fling Murderer", Desc = "Fling the murderer once", Icon = "angry", Callback = function() end })
    task.wait()
    GeneralGroup:Space()
    task.wait()
    GeneralGroup:Button({ Title = "Fling Sheriff", Desc = "Fling the sheriff once", Icon = "shield-off", Callback = function() end })
    task.wait()
    GeneralGroup:Space()
    task.wait()
    GeneralGroup:Dropdown({ Title = "Fling Target", Desc = "Select a player to fling", Icon = "target", Value = nil, Values = playerNames, Callback = function(value) flingTargetValue = value end })
    task.wait()
    GeneralGroup:Button({ Title = "Fling Target", Desc = "Fling the selected target once", Icon = "zap", Callback = function() end })
    task.wait()
    GeneralGroup:Space()
    task.wait()
    GeneralGroup:Toggle({ Title = "Float Target", Desc = "Makes the selected target float in the air", Icon = "feather", Value = false, Callback = function(state) end })
    task.wait()
    GeneralGroup:Space()
    task.wait()
    GeneralGroup:Toggle({ Title = "Head Sit Target", Desc = "Sit on the selected target's head", Icon = "user-round", Value = false, Callback = function(state) end })
end)

-- =====================
--    UTILITIES TAB
-- =====================
task.spawn(function()
    task.wait(0.4)

    local AntiFlingSection = UtilTab:Section({ Title = "Anti Fling", Box = true, BoxBorder = true, Opened = true })
    task.wait()
    local AntiFlingGroup = AntiFlingSection:Group({})
    task.wait()
    AntiFlingGroup:Toggle({ Title = "Anti Fling OP", Desc = "Prevents you from being flung", Icon = "shield-ban", Value = false, Callback = function(state) end })

    task.wait()
    UtilTab:Space()

    local BombSection = UtilTab:Section({ Title = "Bomb Jumps", Box = true, BoxBorder = true, Opened = true })
    task.wait()
    local BombGroup = BombSection:Group({})
    task.wait()
    BombGroup:Button({ Title = "Load Normal Bomb Jump", Desc = "Load while you're on the air", Icon = "bomb", Callback = function() end })
    task.wait()
    BombGroup:Space()
    task.wait()
    BombGroup:Button({ Title = "Load Mmv Gold Bomb Jump", Desc = "Load while you're on the air", Icon = "zap", Callback = function() end })

    task.wait()
    UtilTab:Space()

    local WallHopSection = UtilTab:Section({ Title = "WallHop", Box = true, BoxBorder = true, Opened = true })
    task.wait()
    local WallHopGroup = WallHopSection:Group({})
    task.wait()
    WallHopGroup:Toggle({ Title = "Auto WallHop Enabled", Desc = "Automatically perform wallhops", Icon = "arrow-right-left", Value = false, Callback = function(state) end })
    task.wait()
    WallHopGroup:Space()
    task.wait()
    instantFlickToggle = WallHopGroup:Toggle({ Title = "Instant Flick", Desc = "Flicks and Wallhops insanely fast", Icon = "fast-forward", Value = false, Callback = function(state) if state and legitFlickToggle then legitFlickToggle:Set(false) end end })
    task.wait()
    WallHopGroup:Space()
    task.wait()
    legitFlickToggle = WallHopGroup:Toggle({ Title = "Legit Flick", Desc = "Makes you look like you actually doing a real wallhop", Icon = "user-check", Value = false, Callback = function(state) if state and instantFlickToggle then instantFlickToggle:Set(false) end end })

    task.wait()
    UtilTab:Space()

    local ChatSection = UtilTab:Section({ Title = "Chat", Box = true, BoxBorder = true, Opened = true })
    task.wait()
    local ChatGroup = ChatSection:Group({})
    task.wait()
    ChatGroup:Button({ Title = "Send Murderer Name (1 Time)", Desc = "Sends the murderer's name to chat once", Icon = "message-circle", Callback = function() end })
    task.wait()
    ChatGroup:Space()
    task.wait()
    ChatGroup:Toggle({ Title = "Send Murderer Name Every Round", Desc = "Automatically sends the name each round", Icon = "repeat", Value = false, Callback = function(state) end })
end)

-- =====================
--      VISUAL TAB
-- =====================
task.spawn(function()
    task.wait(0.5)
    local VisualSection = VisualTab:Section({ Title = "Visuals", Box = true, BoxBorder = true, Opened = true })

    -- Font Changer
    local fonts = {
        "Default", "Gotham", "FredokaOne", "Cartoon", "Fantasy", "ComicNeue",
        "Poppins", "Monument", "Ubuntu", "RobotoMono", "Bangers", "Lobster"
    }
    VisualSection:Dropdown({
        Title = "Change Text Fonts",
        Desc = "Select a font style for UI text",
        Icon = "text",
        Values = fonts,
        Value = "Default",
        Callback = function(selected)
            local fontEnum = Enum.Font[selected] or Enum.Font.SourceSans
            -- Apply font to UI elements (implementation depends on your UI setup)
            WindUI:Notify({ Title = "Font Changed", Content = "Font set to " .. selected, Icon = "check", Duration = 2 })
        end
    })

    VisualSection:Space()

    -- ESP Enabled
    local espEnabled = VisualSection:Toggle({
        Title = "ESP Enabled",
        Desc = "Enable ESP features",
        Icon = "eye",
        Value = false,
        Callback = function(state)
            -- Toggle ESP logic here
        end
    })

    VisualSection:Space()

    -- Murderer ESP (auto-enabled with ESP)
    VisualSection:Toggle({
        Title = "Murderer ESP",
        Desc = "Show ESP for the murderer",
        Icon = "skull",
        Value = false,
        Callback = function(state)
            if espEnabled and state then
                -- Enable murderer ESP
            end
        end
    })

    VisualSection:Space()

    -- Sheriff ESP (auto-enabled with ESP)
    VisualSection:Toggle({
        Title = "Sheriff ESP",
        Desc = "Show ESP for the sheriff",
        Icon = "badge",
        Value = false,
        Callback = function(state)
            if espEnabled and state then
                -- Enable sheriff ESP
            end
        end
    })

    VisualSection:Space()

    -- Innocent ESP (optional)
    VisualSection:Toggle({
        Title = "Innocent ESP",
        Desc = "Show ESP for innocent players (optional)",
        Icon = "user",
        Value = false,
        Callback = function(state)
            if espEnabled and state then
                -- Enable innocent ESP
            end
        end
    })

    VisualSection:Space()

    -- ASMR Mode
    local asmrEnabled = false
    local asmrToggle = VisualSection:Toggle({
        Title = "ASMR Mode",
        Desc = "Toggle ASMR keyboard sounds",
        Icon = "volume-2",
        Value = false,
        Callback = function(state)
            asmrEnabled = state
            if state then
                -- Setup ASMR keyboard sounds
                setupASMR()
            else
                -- Remove ASMR sounds
                removeASMR()
            end
        end
    })

    -- Function to handle ASMR keyboard sounds
    local asmrConnection = nil
    function setupASMR()
        if asmrConnection then asmrConnection:Disconnect() end
        asmrConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
            if gameProcessed then return end
            if input.UserInputType == Enum.UserInputType.Keyboard then
                -- Play ASMR sound (you can replace with actual sound ID)
                local sound = Instance.new("Sound")
                sound.SoundId = "rbxassetid://9120386532" -- Example ASMR click sound
                sound.Volume = 0.3
                sound.Parent = game:GetService("SoundService")
                sound:Play()
                task.delay(0.5, function() sound:Destroy() end)
            end
        end)
    end

    function removeASMR()
        if asmrConnection then
            asmrConnection:Disconnect()
            asmrConnection = nil
        end
    end
end)

-- =====================
--      SKYBOX TAB
-- =====================
task.spawn(function()
    task.wait(0.6)
    local SkySection = SkyTab:Section({ Title = "Skybox", Box = true, BoxBorder = true, Opened = true })

    local skyboxEnabled = SkySection:Toggle({
        Title = "Custom Skybox Enabled",
        Desc = "Enable custom skybox",
        Icon = "cloud-sun",
        Value = false,
        Callback = function(state)
            if not state then
                -- Revert to default skybox
                game:GetService("Lighting").Sky.SkyboxBk = ""
                game:GetService("Lighting").Sky.SkyboxDn = ""
                game:GetService("Lighting").Sky.SkyboxFt = ""
                game:GetService("Lighting").Sky.SkyboxLf = ""
                game:GetService("Lighting").Sky.SkyboxRt = ""
                game:GetService("Lighting").Sky.SkyboxUp = ""
            end
        end
    })

    SkySection:Space()

    -- Input for skybox ID
    local skyboxIdInput = SkySection:Input({
        Title = "Skybox ID",
        Desc = "Enter the decal ID for the skybox (6 faces required)",
        Icon = "image",
        Placeholder = "Enter decal ID...",
        Callback = function(text)
            if skyboxEnabled.Value then
                applySkybox(text)
            end
        end
    })

    function applySkybox(id)
        if id and id ~= "" then
            local baseUrl = "rbxassetid://" .. id
            local sky = game:GetService("Lighting").Sky
            sky.SkyboxBk = baseUrl
            sky.SkyboxDn = baseUrl
            sky.SkyboxFt = baseUrl
            sky.SkyboxLf = baseUrl
            sky.SkyboxRt = baseUrl
            sky.SkyboxUp = baseUrl
        end
    end

    SkySection:Space()

    -- Skybox presets dropdown
    local skyboxPresets = {
        "Default", "Night Sky", "Sunset", "Cloudy", "Space", "Neon City"
    }
    SkySection:Dropdown({
        Title = "Skybox Presets",
        Desc = "Select a preset skybox",
        Icon = "list",
        Values = skyboxPresets,
        Value = "Default",
        Callback = function(selected)
            local presetIds = {
                ["Night Sky"] = "1234567890", -- Replace with actual IDs
                ["Sunset"] = "1234567891",
                ["Cloudy"] = "1234567892",
                ["Space"] = "1234567893",
                ["Neon City"] = "1234567894"
            }
            if selected ~= "Default" and presetIds[selected] then
                skyboxIdInput:Set(presetIds[selected])
                applySkybox(presetIds[selected])
            else
                -- Reset to default
                skyboxEnabled:Set(false)
                task.wait(0.1)
                skyboxEnabled:Set(true)
            end
        end
    })
end)

-- =====================
--    CROSSHAIR TAB
-- =====================
task.spawn(function()
    task.wait(0.7)
    local CrossSection = CrossTab:Section({ Title = "Crosshair", Box = true, BoxBorder = true, Opened = true })

    local crosshairEnabled = CrossSection:Toggle({
        Title = "Custom Crosshair Enabled",
        Desc = "Enable custom crosshair overlay",
        Icon = "crosshair",
        Value = false,
        Callback = function(state)
            if state then
                createCrosshair()
            else
                removeCrosshair()
            end
        end
    })

    CrossSection:Space()

    -- Input for crosshair image ID
    local crosshairIdInput = CrossSection:Input({
        Title = "Crosshair Image ID",
        Desc = "Enter the decal ID for the crosshair image",
        Icon = "image",
        Placeholder = "Enter image ID...",
        Callback = function(text)
            if crosshairEnabled.Value and text and text ~= "" then
                updateCrosshairImage(text)
            end
        end
    })

    CrossSection:Space()

    -- Crosshair style dropdown
    local crosshairStyles = {
        "Default", "Dot", "Circle", "Cross", "Target", "Sniper"
    }
    CrossSection:Dropdown({
        Title = "Crosshair Style",
        Desc = "Select a preset crosshair style",
        Icon = "palette",
        Values = crosshairStyles,
        Value = "Default",
        Callback = function(selected)
            local styleIds = {
                ["Dot"] = "9876543210",
                ["Circle"] = "9876543211",
                ["Cross"] = "9876543212",
                ["Target"] = "9876543213",
                ["Sniper"] = "9876543214"
            }
            if selected ~= "Default" and styleIds[selected] then
                crosshairIdInput:Set(styleIds[selected])
                updateCrosshairImage(styleIds[selected])
            end
        end
    })

    -- Crosshair GUI elements
    local crosshairGui = nil
    local crosshairImage = nil

    function createCrosshair()
        if crosshairGui then crosshairGui:Destroy() end
        crosshairGui = Instance.new("ScreenGui")
        crosshairGui.Name = "RuzHub_Crosshair"
        crosshairGui.Parent = game:GetService("CoreGui")

        crosshairImage = Instance.new("ImageLabel")
        crosshairImage.Size = UDim2.fromOffset(32, 32)
        crosshairImage.Position = UDim2.fromScale(0.5, 0.5) - UDim2.fromOffset(16, 16)
        crosshairImage.AnchorPoint = Vector2.new(0.5, 0.5)
        crosshairImage.BackgroundTransparency = 1
        crosshairImage.Image = "rbxassetid://" .. (crosshairIdInput.Value or "123456789")
        crosshairImage.Parent = crosshairGui
    end

    function updateCrosshairImage(id)
        if crosshairImage then
            crosshairImage.Image = "rbxassetid://" .. id
        end
    end

    function removeCrosshair()
        if crosshairGui then
            crosshairGui:Destroy()
            crosshairGui = nil
            crosshairImage = nil
        end
    end
end)

-- =====================
--      CONFIG TAB
-- =====================
task.spawn(function()
    task.wait(0.8)
    local ConfigSection = ConfigTab:Section({ Title = "Configuration", Box = true, BoxBorder = true, Opened = true })
    local ConfigGroup = ConfigSection:Group({})
    task.wait()
    ConfigGroup:Button({ Title = "Save Config", Desc = "Save your current settings", Icon = "save", Callback = function() end })
    task.wait()
    ConfigGroup:Space()
    task.wait()
    ConfigGroup:Button({ Title = "Load Config", Desc = "Load your saved settings", Icon = "folder-open", Callback = function() end })
    task.wait()
    ConfigGroup:Space()
    task.wait()
    ConfigGroup:Button({ Title = "Reset Config", Desc = "Reset all settings to default", Icon = "rotate-ccw", Callback = function() end })
end)

-- =====================
--       NOTIFY
-- =====================
WindUI:Notify({
    Title   = "RuzHub",
    Content = "Successfully loaded! Welcome, " .. LocalPlayer.DisplayName,
    Icon    = "zap",
    Duration = 4,
})