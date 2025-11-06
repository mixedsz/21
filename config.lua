Config = {}

-- Scoreboard Configuration
Config.RefreshTime = 5000 -- Update interval in milliseconds
Config.MaxPlayers = 175 -- Maximum server slots

-- Job Configuration
-- Add new jobs here with their display name, icon, and job name from your framework
Config.Jobs = {
    {
        name = "unemployed",
        displayName = "PLAYERS",
        icon = "fa-solid fa-user-group",
        color = "#6b7280"
    },
    {
        name = "police", -- Job name in your framework (ESX/QBCore)
        displayName = "POLICE", -- Display name on scoreboard
        icon = "fa-solid fa-user-shield", -- Font Awesome icon class
        color = "#3b82f6" -- Optional: custom color (hex)
    },
    {
        name = "ambulance",
        displayName = "EMS",
        icon = "fa-solid fa-truck-medical",
        color = "#ef4444"
    },
    {
        name = "lawyer",
        displayName = "LAWYER",
        icon = "fa-solid fa-house",
        color = "#f59e0b"
    },
    -- Add more jobs here following the same format
    -- {
    --     name = "mechanic",
    --     displayName = "MECHANIC",
    --     icon = "fa-solid fa-wrench",
    --     color = "#10b981"
    -- },
    -- {
    --     name = "taxi",
    --     displayName = "TAXI",
    --     icon = "fa-solid fa-taxi",
    --     color = "#f97316"
    -- },
    -- {
    --     name = "realestate",
    --     displayName = "REAL ESTATE",
    --     icon = "fa-solid fa-building",
    --     color = "#8b5cf6"
    -- },
}

-- Scoreboard Settings
Config.Settings = {
    showPlayerCount = true, -- Show player count
    showPlayTime = true, -- Show play time
    showBanner = true, -- Show banner at bottom
    bannerUrl = "https://cdn.discordapp.com/attachments/822133088967589930/937822571968204870/mercury_banner.gif?ex=689efe95&is=689dad15&hm=527ec4fe8101427f5229949e10ade87a2a21f9fae4310f5f9496c4e170135c61&",
    
    -- UI Settings
    width = "80vw", -- Scoreboard width
    borderRadius = "0px", -- Border radius
    backdropBlur = "15px", -- Backdrop blur amount
    
    -- Colors (you can customize these)
    primaryColor = "#8b5cf6", -- Purple
    secondaryColor = "#6366f1", -- Blue-purple
    backgroundColor = "linear-gradient(135deg, rgba(17, 24, 39, 0.4) 0%, rgba(30, 17, 46, 0.4) 100%)",
    textColor = "rgba(255, 255, 255, 0.95)"
}

-- Player list columns
Config.PlayerColumns = {
    {name = "Name", width = "25%"},
    {name = "ID", width = "10%"},
    {name = "Ping", width = "15%"},
}

-- Key binding to open scoreboard
Config.OpenKey = "F10" -- Change this to your preferred key
