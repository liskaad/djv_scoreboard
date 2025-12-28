# DJV Scoreboard

A fully configurable, modern, transparent scoreboard for FiveM servers that displays Discord usernames using the djv_discord integration.

## Features

- **Fully Configurable** - Every aspect customizable through config.lua
- **Discord Integration** - Shows Discord usernames and avatars (with fallback to FiveM names)
- **Player Avatars** - Display Discord profile pictures with circular design
- **Transparent Design** - No black background, clean modern UI
- **Color Customization** - Change all colors, borders, backgrounds
- **Positioning** - Adjust position and size to your preference
- **Ping Indicators** - Configurable color-coded ping thresholds with glow effects
- **Animations** - Smooth transitions and effects (toggleable)
- **Typography** - Customize fonts, sizes, weights, spacing
- **Advanced Options** - Control hover effects, scrollbars, sticky headers

## Dependencies

- **djv_discord** - Required for Discord name integration (must be started before this resource)
- FiveM server (latest version recommended)

## Installation

### Step 1: Install djv_discord (Dependency)

**Important:** This scoreboard requires the `djv_discord` resource to fetch Discord usernames.

1. Navigate to your `done/djv_discord` folder in your resources
2. Open `done/djv_discord/config.lua` and add your Discord bot token:
   ```lua
   Config.BotToken = 'YOUR_BOT_TOKEN_HERE'
   ```

**Need a Discord Bot Token?**
- Go to https://discord.com/developers/applications
- Click "New Application" and give it a name
- Go to the "Bot" tab and click "Add Bot"
- Click "Reset Token" and copy the token
- Paste it into `config.lua`
- Enable these intents: Server Members Intent, Presence Intent, Message Content Intent

### Step 2: Install djv_scoreboard

1. **Copy the resource**
   - Copy the entire `djv_scoreboard` folder to your server's `resources` directory
   - Path should be: `resources/djv_scoreboard/`

2. **Configure the resource** (optional)
   - Open `djv_scoreboard/config.lua`
   - Customize colors, position, keybind, etc. (see Configuration Guide below)

3. **Add to server.cfg**
   - Open your `server.cfg` file
   - Add these lines (order matters - djv_discord must start first):
   ```cfg
   ensure djv_discord
   ensure djv_scoreboard
   ```

### Step 3: Start/Restart Server

**Option A - Server is offline:**
- Simply start your FiveM server

**Option B - Server is online:**
- Use the command: `restart djv_discord` then `restart djv_scoreboard`
- Or use: `refresh` then `ensure djv_discord` and `ensure djv_scoreboard`

### Step 4: Verify Installation

1. Join your FiveM server
2. Press **F10** key - the scoreboard should appear
3. Check the server console for messages:
   - `[DJV_DISCORD] Discord Name Fetcher started successfully!`
   - `[DJV_SCOREBOARD] Scoreboard started successfully!`
   - `[DJV_SCOREBOARD] Discord integration enabled`

**Troubleshooting:**
- If you see "WARNING: Bot token not configured" - go back to Step 1
- If Discord names don't show - wait 2-3 seconds after player joins
- If scoreboard doesn't appear - check F8 console for errors

## Usage

- **Hold F10 Key** - Display the scoreboard
- **Release F10 Key** - Hide the scoreboard
- **Alternative**: Type `/scoreboard` to toggle

## Configuration Guide

All configuration is done in `config.lua`. Below is a comprehensive guide to all available options.

### Keybind Settings

```lua
Config.ToggleKey = 57 -- F10 key
```

[Find key codes here](https://docs.fivem.net/docs/game-references/controls/)

### Discord Integration

```lua
Config.UseDiscordNames = true -- Use Discord names
Config.UseDiscordAvatars = true -- Show Discord avatars
Config.FallbackToFiveMName = true -- Fallback to FiveM if unavailable
```

**Avatar Features:**
- Displays circular Discord profile pictures (32x32px)
- Shows first letter placeholder if avatar unavailable
- Gradient background for placeholder avatars

### Display Settings

```lua
Config.ShowPlayerIDs = true -- Show player IDs
Config.ShowPing = true -- Show player ping
Config.UpdateInterval = 2000 -- Update every 2 seconds (ms)
Config.MaxPlayersDisplay = 0 -- Limit displayed players (0 = unlimited)
```

### Position & Size

```lua
Config.Position = {
    top = '50%', -- Position from top (%, px, vh)
    left = '50%', -- Position from left (%, px, vw)
    transform = 'translate(-50%, -50%)' -- CSS transform for centering
}

Config.Size = {
    minWidth = '600px', -- Minimum width
    maxWidth = '800px', -- Maximum width
    maxHeight = '80vh' -- Maximum height (viewport height)
}
```

**Examples:**
- Top-right corner: `top = '20px', left = 'auto', transform = 'translateX(-100%)'`
- Bottom-center: `top = 'auto', left = '50%', transform = 'translate(-50%, -100%)'`

### Colors & Styling (Theme)

```lua
Config.Theme = {
    -- Header colors
    headerBackground = 'rgba(0, 0, 0, 0.7)',
    headerBorder = 'rgba(255, 255, 255, 0.1)',
    headerTitle = '#ffffff',
    headerTitleShadow = '2px 2px 4px rgba(0, 0, 0, 0.5)',
    headerSubtext = '#a0a0a0',
    headerSubtextHighlight = '#ffffff',

    -- Content area colors
    contentBackground = 'rgba(0, 0, 0, 0.6)',
    contentBorder = 'rgba(255, 255, 255, 0.1)',

    -- Table colors
    tableHeaderBackground = 'rgba(0, 0, 0, 0.8)',
    tableHeaderText = '#ffffff',
    tableHeaderBorder = 'rgba(255, 255, 255, 0.1)',
    tableCellText = '#e0e0e0',
    tableCellTextHighlight = '#ffffff',
    tableCellBorder = 'rgba(255, 255, 255, 0.05)',
    tableIdText = '#a0a0a0',

    -- Row hover effect
    rowHoverBackground = 'rgba(255, 255, 255, 0.05)',
    rowAlternateBackground = 'rgba(255, 255, 255, 0.02)',
    rowAlternateHoverBackground = 'rgba(255, 255, 255, 0.07)',

    -- Scrollbar colors
    scrollbarTrack = 'rgba(0, 0, 0, 0.3)',
    scrollbarThumb = 'rgba(255, 255, 255, 0.2)',
    scrollbarThumbHover = 'rgba(255, 255, 255, 0.3)',

    -- Ping colors
    pingGood = '#4caf50', -- Green
    pingMedium = '#ff9800', -- Orange
    pingBad = '#f44336' -- Red
}
```

**Color Tips:**
- Use `rgba()` for transparency: `rgba(red, green, blue, alpha)`
- Use hex colors for solid: `#ffffff`
- Adjust alpha (0.0-1.0) for more/less transparency

### Ping Thresholds

```lua
Config.PingThresholds = {
    good = 50, -- Below 50ms = green
    medium = 100 -- Below 100ms = orange, above = red
}
```

### Effects

```lua
Config.Effects = {
    backdropBlur = '10px', -- Blur strength (0px = no blur)
    borderRadius = '10px', -- Corner roundness
    fadeTransition = '0.3s', -- Fade in/out speed
    rowAnimation = '0.3s', -- Row fade-in animation
    hoverTransition = '0.2s' -- Hover effect speed
}
```

### Text & Font

```lua
Config.Text = {
    headerTitle = 'PLAYERS', -- Main header text
    headerTitleSize = '28px',
    headerTitleWeight = '600',
    headerTitleSpacing = '2px',

    playerCountSize = '18px',
    playerCountWeight = '500',

    tableHeaderSize = '14px',
    tableHeaderWeight = '600',
    tableHeaderSpacing = '1px',

    tableCellSize = '14px',
    tableCellWeight = '500',

    idHeader = 'ID', -- ID column header
    nameHeader = 'NAME', -- Name column header
    pingHeader = 'PING', -- Ping column header

    fontFamily = "'Segoe UI', Tahoma, Geneva, Verdana, sans-serif"
}
```

### Spacing & Padding

```lua
Config.Spacing = {
    headerPadding = '25px',
    tableCellPadding = '12px 15px',
    tableHeaderPadding = '15px 20px',

    idColumnWidth = '80px',
    pingColumnWidth = '100px',

    scrollbarWidth = '8px',
    scrollbarBorderRadius = '10px',

    -- Avatar settings
    avatarSize = '32px', -- Avatar width and height
    avatarBorderWidth = '2px', -- Avatar border thickness
    avatarGap = '10px' -- Gap between avatar and name
}
```

### Advanced Options

```lua
Config.Advanced = {
    enableAnimations = true, -- Enable row animations
    enableHoverEffects = true, -- Enable hover effects
    enableScrollbar = true, -- Show custom scrollbar
    stickyHeader = true, -- Keep header visible when scrolling
    sortByID = true -- Sort by ID (true) or join order (false)
}
```

## Preset Themes

Here are some pre-made themes you can use by replacing the `Config.Theme` section:

### Dark Blue Theme
```lua
Config.Theme = {
    headerBackground = 'rgba(13, 27, 42, 0.9)',
    headerBorder = 'rgba(52, 152, 219, 0.3)',
    headerTitle = '#3498db',
    contentBackground = 'rgba(13, 27, 42, 0.8)',
    contentBorder = 'rgba(52, 152, 219, 0.3)',
    tableHeaderBackground = 'rgba(13, 27, 42, 0.95)',
    -- ... (use same colors for other properties)
}
```

### Purple/Pink Theme
```lua
Config.Theme = {
    headerBackground = 'rgba(44, 26, 56, 0.9)',
    headerBorder = 'rgba(155, 89, 182, 0.3)',
    headerTitle = '#e74c3c',
    contentBackground = 'rgba(44, 26, 56, 0.8)',
    pingGood = '#2ecc71',
    pingMedium = '#e67e22',
    pingBad = '#e74c3c'
}
```

### Minimal/Clean Theme
```lua
Config.Theme = {
    headerBackground = 'rgba(255, 255, 255, 0.95)',
    headerBorder = 'rgba(0, 0, 0, 0.1)',
    headerTitle = '#2c3e50',
    headerSubtext = '#7f8c8d',
    contentBackground = 'rgba(255, 255, 255, 0.9)',
    tableHeaderText = '#2c3e50',
    tableCellText = '#34495e'
}
```

## Troubleshooting

### Discord names not showing
- Ensure `djv_discord` is started and has a valid bot token
- Check that `Config.UseDiscordNames = true`
- Wait 2-3 seconds after player connects for name to load

### Scoreboard not appearing
- Check that you're pressing the correct key (default: F10)
- Try using `/scoreboard` command
- Check F8 console for errors

### Custom colors not applying
- Ensure color format is correct (rgba or hex)
- Check for typos in color property names
- Restart the resource after config changes

## Performance Notes

- Higher `Config.UpdateInterval` = better performance
- Disabling animations improves performance on low-end clients
- Limiting `MaxPlayersDisplay` reduces rendering load

## Support

For issues or questions, contact DJV SCRIPTS|Dejvøxツ

## License

Created by DJV SCRIPTS|Dejvøxツ
Version 1.0.0
