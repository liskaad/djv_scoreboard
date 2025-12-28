const scoreboard = document.getElementById('scoreboard');
const playerList = document.getElementById('player-list');
const currentPlayers = document.getElementById('current-players');
const maxPlayers = document.getElementById('max-players');
const headerTitle = document.getElementById('header-title');
const idHeader = document.getElementById('id-header');
const nameHeader = document.getElementById('name-header');
const pingHeader = document.getElementById('ping-header');
const playerTable = document.querySelector('.player-table');

let config = null;

// Apply configuration to the UI
function applyConfig(cfg) {
    config = cfg;
    const root = document.documentElement;

    // Position & Size
    if (cfg.position) {
        root.style.setProperty('--sb-top', cfg.position.top);
        root.style.setProperty('--sb-left', cfg.position.left);
        root.style.setProperty('--sb-transform', cfg.position.transform);
    }

    if (cfg.size) {
        root.style.setProperty('--sb-min-width', cfg.size.minWidth);
        root.style.setProperty('--sb-max-width', cfg.size.maxWidth);
        root.style.setProperty('--sb-max-height', cfg.size.maxHeight);
    }

    // Theme colors
    if (cfg.theme) {
        const theme = cfg.theme;
        root.style.setProperty('--sb-header-bg', theme.headerBackground);
        root.style.setProperty('--sb-header-border', theme.headerBorder);
        root.style.setProperty('--sb-header-title-color', theme.headerTitle);
        root.style.setProperty('--sb-header-title-shadow', theme.headerTitleShadow);
        root.style.setProperty('--sb-header-subtext', theme.headerSubtext);
        root.style.setProperty('--sb-header-subtext-highlight', theme.headerSubtextHighlight);

        root.style.setProperty('--sb-content-bg', theme.contentBackground);
        root.style.setProperty('--sb-content-border', theme.contentBorder);

        root.style.setProperty('--sb-table-header-bg', theme.tableHeaderBackground);
        root.style.setProperty('--sb-table-header-text', theme.tableHeaderText);
        root.style.setProperty('--sb-table-header-border', theme.tableHeaderBorder);
        root.style.setProperty('--sb-table-cell-text', theme.tableCellText);
        root.style.setProperty('--sb-table-cell-text-highlight', theme.tableCellTextHighlight);
        root.style.setProperty('--sb-table-cell-border', theme.tableCellBorder);
        root.style.setProperty('--sb-table-id-text', theme.tableIdText);

        root.style.setProperty('--sb-row-hover-bg', theme.rowHoverBackground);
        root.style.setProperty('--sb-row-alternate-bg', theme.rowAlternateBackground);
        root.style.setProperty('--sb-row-alternate-hover-bg', theme.rowAlternateHoverBackground);

        root.style.setProperty('--sb-scrollbar-track', theme.scrollbarTrack);
        root.style.setProperty('--sb-scrollbar-thumb', theme.scrollbarThumb);
        root.style.setProperty('--sb-scrollbar-thumb-hover', theme.scrollbarThumbHover);

        root.style.setProperty('--sb-ping-good', theme.pingGood);
        root.style.setProperty('--sb-ping-medium', theme.pingMedium);
        root.style.setProperty('--sb-ping-bad', theme.pingBad);
    }

    // Effects
    if (cfg.effects) {
        root.style.setProperty('--sb-backdrop-blur', cfg.effects.backdropBlur);
        root.style.setProperty('--sb-border-radius', cfg.effects.borderRadius);
        root.style.setProperty('--sb-fade-transition', cfg.effects.fadeTransition);
        root.style.setProperty('--sb-row-animation', cfg.effects.rowAnimation);
        root.style.setProperty('--sb-hover-transition', cfg.effects.hoverTransition);
        if (cfg.effects.boxShadow) {
            root.style.setProperty('--sb-box-shadow', cfg.effects.boxShadow);
        }
    }

    // Text & Font
    if (cfg.text) {
        const text = cfg.text;
        root.style.setProperty('--sb-header-title-size', text.headerTitleSize);
        root.style.setProperty('--sb-header-title-weight', text.headerTitleWeight);
        root.style.setProperty('--sb-header-title-spacing', text.headerTitleSpacing);
        root.style.setProperty('--sb-player-count-size', text.playerCountSize);
        root.style.setProperty('--sb-player-count-weight', text.playerCountWeight);
        root.style.setProperty('--sb-table-header-size', text.tableHeaderSize);
        root.style.setProperty('--sb-table-header-weight', text.tableHeaderWeight);
        root.style.setProperty('--sb-table-header-spacing', text.tableHeaderSpacing);
        root.style.setProperty('--sb-table-cell-size', text.tableCellSize);
        root.style.setProperty('--sb-table-cell-weight', text.tableCellWeight);
        root.style.setProperty('--sb-font-family', text.fontFamily);

        // Update text content
        headerTitle.textContent = text.headerTitle;
        idHeader.textContent = text.idHeader;
        nameHeader.textContent = text.nameHeader;
        pingHeader.textContent = text.pingHeader;
    }

    // Spacing
    if (cfg.spacing) {
        const spacing = cfg.spacing;
        root.style.setProperty('--sb-header-padding', spacing.headerPadding);
        root.style.setProperty('--sb-table-cell-padding', spacing.tableCellPadding);
        root.style.setProperty('--sb-table-header-padding', spacing.tableHeaderPadding);
        root.style.setProperty('--sb-id-column-width', spacing.idColumnWidth);
        root.style.setProperty('--sb-ping-column-width', spacing.pingColumnWidth);
        root.style.setProperty('--sb-scrollbar-width', spacing.scrollbarWidth);
        root.style.setProperty('--sb-scrollbar-border-radius', spacing.scrollbarBorderRadius);

        // Avatar settings
        if (spacing.avatarSize) {
            root.style.setProperty('--sb-avatar-size', spacing.avatarSize);
        }
        if (spacing.avatarBorderWidth) {
            root.style.setProperty('--sb-avatar-border-width', spacing.avatarBorderWidth);
        }
        if (spacing.avatarGap) {
            root.style.setProperty('--sb-avatar-gap', spacing.avatarGap);
        }
    }

    // Advanced options
    if (cfg.advanced) {
        // Animations
        if (!cfg.advanced.enableAnimations) {
            scoreboard.classList.add('no-animations');
        } else {
            scoreboard.classList.remove('no-animations');
        }

        // Hover effects
        if (!cfg.advanced.enableHoverEffects) {
            scoreboard.classList.add('no-hover');
        } else {
            scoreboard.classList.remove('no-hover');
        }

        // Scrollbar
        if (!cfg.advanced.enableScrollbar) {
            scoreboard.classList.add('no-scrollbar');
        } else {
            scoreboard.classList.remove('no-scrollbar');
        }

        // Sticky header
        if (cfg.advanced.stickyHeader) {
            playerTable.classList.add('sticky-header');
        } else {
            playerTable.classList.remove('sticky-header');
        }
    }
}

// Get ping color class based on value
function getPingClass(ping) {
    if (!config || !config.pingThresholds) {
        // Default thresholds
        if (ping < 50) return 'ping-good';
        if (ping < 100) return 'ping-medium';
        return 'ping-bad';
    }

    const thresholds = config.pingThresholds;
    if (ping < thresholds.good) return 'ping-good';
    if (ping < thresholds.medium) return 'ping-medium';
    return 'ping-bad';
}

// Update scoreboard display
function updateScoreboard(data) {
    // Update player counts
    currentPlayers.textContent = data.current;
    maxPlayers.textContent = data.max;

    // Show/hide columns based on config
    if (!data.showIDs) {
        idHeader.classList.add('hidden');
    } else {
        idHeader.classList.remove('hidden');
    }

    if (!data.showPing) {
        pingHeader.classList.add('hidden');
    } else {
        pingHeader.classList.remove('hidden');
    }

    // Clear current player list
    playerList.innerHTML = '';

    // Add players to list
    data.players.forEach(player => {
        const row = document.createElement('tr');

        // ID column
        const idCell = document.createElement('td');
        idCell.textContent = player.id;
        idCell.classList.add('id-cell');
        if (!data.showIDs) idCell.classList.add('hidden');
        row.appendChild(idCell);

        // Name column with avatar
        const nameCell = document.createElement('td');
        nameCell.classList.add('name-cell');

        // Create avatar container
        const nameContainer = document.createElement('div');
        nameContainer.classList.add('name-container');

        // Add avatar if available
        if (player.avatar) {
            const avatar = document.createElement('img');
            avatar.src = player.avatar;
            avatar.classList.add('player-avatar');
            avatar.alt = player.name;
            nameContainer.appendChild(avatar);
        } else {
            // Placeholder avatar
            const avatarPlaceholder = document.createElement('div');
            avatarPlaceholder.classList.add('player-avatar-placeholder');
            avatarPlaceholder.textContent = player.name.charAt(0).toUpperCase();
            nameContainer.appendChild(avatarPlaceholder);
        }

        // Add name text
        const nameText = document.createElement('span');
        nameText.textContent = player.name;
        nameText.classList.add('player-name-text');
        nameContainer.appendChild(nameText);

        nameCell.appendChild(nameContainer);
        row.appendChild(nameCell);

        // Ping column
        const pingCell = document.createElement('td');
        pingCell.textContent = player.ping + ' ms';
        pingCell.classList.add('ping-cell');
        pingCell.classList.add(getPingClass(player.ping));
        if (!data.showPing) pingCell.classList.add('hidden');
        row.appendChild(pingCell);

        playerList.appendChild(row);
    });
}

// Listen for messages from Lua
window.addEventListener('message', (event) => {
    const data = event.data;

    switch (data.action) {
        case 'setConfig':
            applyConfig(data.config);
            break;

        case 'toggle':
            if (data.show) {
                scoreboard.classList.remove('hidden');
            } else {
                scoreboard.classList.add('hidden');
            }
            break;

        case 'update':
            updateScoreboard(data.data);
            break;
    }
});
