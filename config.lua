Config = {}

-- ============================================
-- KEYBIND SETTINGS
-- ============================================
Config.ToggleKey = 57 -- F10 key (https://docs.fivem.net/docs/game-references/controls/)

-- ============================================
-- DISCORD INTEGRATION
-- ============================================
Config.UseDiscordNames = true -- Use Discord names (requires djv_discord resource)
Config.UseDiscordAvatars = true -- Show Discord avatars (requires djv_discord resource)
Config.FallbackToFiveMName = true -- Fallback to FiveM name if Discord unavailable

-- ============================================
-- DISPLAY SETTINGS
-- ============================================
Config.ShowPlayerIDs = true -- Show player IDs in scoreboard
Config.ShowPing = true -- Show player ping
Config.UpdateInterval = 2000 -- Update interval in milliseconds
Config.MaxPlayersDisplay = 0 -- Maximum players to display (0 = unlimited)

-- ============================================
-- POSITION & SIZE
-- ============================================
Config.Position = {
    top = '50%', -- Position from top (%, px, vh)
    left = '50%', -- Position from left (%, px, vw)
    transform = 'translate(-50%, -50%)' -- CSS transform for centering
}

Config.Size = {
    minWidth = '550px', -- Minimum width
    maxWidth = '700px', -- Maximum width
    maxHeight = '70vh' -- Maximum height (viewport height)
}

-- ============================================
-- COLORS & STYLING
-- ============================================
Config.Theme = {
    -- Header colors (djv_squads style)
    headerBackground = 'linear-gradient(135deg, rgba(30, 35, 50, 0.95) 0%, rgba(40, 45, 65, 0.95) 100%)', -- Gradient background
    headerBorder = 'rgba(255, 255, 255, 0.2)', -- Header border color
    headerTitle = '#ffffff', -- Title text color
    headerTitleShadow = '0 2px 10px rgba(0, 0, 0, 0.3)', -- Title shadow
    headerSubtext = '#aaaaaa', -- Subtext color (player count)
    headerSubtextHighlight = '#ffffff', -- Highlighted subtext (numbers)

    -- Content area colors (djv_squads style)
    contentBackground = 'linear-gradient(135deg, rgba(30, 35, 50, 0.95) 0%, rgba(40, 45, 65, 0.95) 100%)', -- Gradient background
    contentBorder = 'rgba(255, 255, 255, 0.2)', -- Content border color

    -- Table colors (djv_squads style)
    tableHeaderBackground = 'rgba(255, 255, 255, 0.03)', -- Table header background
    tableHeaderText = '#ffffff', -- Table header text color
    tableHeaderBorder = 'rgba(255, 255, 255, 0.1)', -- Table header border
    tableCellText = '#e0e0e0', -- Regular cell text
    tableCellTextHighlight = '#ffffff', -- Highlighted cell text (names)
    tableCellBorder = 'rgba(255, 255, 255, 0.05)', -- Cell border
    tableIdText = '#aaaaaa', -- ID column text color

    -- Row hover effect (djv_squads style)
    rowHoverBackground = 'rgba(255, 255, 255, 0.08)', -- Row hover background
    rowAlternateBackground = 'rgba(255, 255, 255, 0.04)', -- Even row background
    rowAlternateHoverBackground = 'rgba(255, 255, 255, 0.08)', -- Even row hover

    -- Scrollbar colors (djv_squads style)
    scrollbarTrack = 'rgba(255, 255, 255, 0.03)', -- Scrollbar track
    scrollbarThumb = 'rgba(150, 150, 200, 0.3)', -- Scrollbar thumb
    scrollbarThumbHover = 'rgba(150, 150, 200, 0.5)', -- Scrollbar thumb hover

    -- Ping colors (matching djv_squads accent colors)
    pingGood = '#4ade80', -- Ping < 50ms (green)
    pingMedium = '#ff9800', -- Ping < 100ms (orange)
    pingBad = '#ff6b6b' -- Ping >= 100ms (red)
}

-- ============================================
-- PING THRESHOLDS
-- ============================================
Config.PingThresholds = {
    good = 50, -- Below this = green
    medium = 100 -- Below this = orange, above = red
}

-- ============================================
-- EFFECTS
-- ============================================
Config.Effects = {
    backdropBlur = '0px', -- Backdrop blur strength (0px = no blur, djv_squads has no blur)
    borderRadius = '15px', -- Corner roundness (djv_squads uses 15px)
    fadeTransition = '0.3s', -- Fade in/out speed
    rowAnimation = '0.3s', -- Row fade-in animation speed
    hoverTransition = '0.2s', -- Hover effect speed
    boxShadow = '0 20px 60px rgba(100, 100, 150, 0.3)' -- Box shadow (djv_squads style)
}

-- ============================================
-- TEXT & FONT
-- ============================================
Config.Text = {
    headerTitle = 'SERVER PLAYERS', -- Main header text
    headerTitleSize = '24px', -- Header title font size
    headerTitleWeight = '700', -- Header title font weight
    headerTitleSpacing = '1px', -- Header title letter spacing

    playerCountSize = '15px', -- Player count font size
    playerCountWeight = '500', -- Player count font weight

    tableHeaderSize = '11px', -- Table header font size
    tableHeaderWeight = '700', -- Table header font weight
    tableHeaderSpacing = '1.5px', -- Table header letter spacing

    tableCellSize = '14px', -- Table cell font size
    tableCellWeight = '600', -- Table cell font weight (names)

    idHeader = 'ID', -- ID column header text
    nameHeader = 'NAME', -- Name column header text
    pingHeader = 'PING', -- Ping column header text

    fontFamily = "'Segoe UI', Tahoma, Geneva, Verdana, sans-serif" -- Font family
}

-- ============================================
-- SPACING & PADDING
-- ============================================
Config.Spacing = {
    headerPadding = '25px', -- Header padding (djv_squads uses 25px)
    tableCellPadding = '12px 15px', -- Table cell padding
    tableHeaderPadding = '15px 20px', -- Table header padding

    idColumnWidth = '80px', -- ID column width
    pingColumnWidth = '100px', -- Ping column width

    scrollbarWidth = '8px', -- Scrollbar width (djv_squads uses 8px)
    scrollbarBorderRadius = '10px', -- Scrollbar border radius (djv_squads uses 10px)

    -- Avatar settings
    avatarSize = '32px', -- Avatar size (width and height)
    avatarBorderWidth = '2px', -- Avatar border width
    avatarGap = '10px' -- Gap between avatar and name
}

-- ============================================
-- ADVANCED OPTIONS
-- ============================================
Config.Advanced = {
    enableAnimations = false, -- Enable row animations (falling effect)
    enableHoverEffects = true, -- Enable hover effects
    enableScrollbar = true, -- Show custom scrollbar
    stickyHeader = true, -- Keep header visible when scrolling
    sortByID = true -- Sort players by ID (true) or join order (false)
}

-- ============================================
-- DEBUG MODE
-- ============================================
Config.Debug = false -- Set to true only for troubleshooting
