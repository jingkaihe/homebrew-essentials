# Homebrew Essentials

This is the official Homebrew tap for essential CLI tools by [@jingkaihe](https://github.com/jingkaihe).

## Installation

```bash
# Add the tap
brew tap jingkaihe/essentials

# Install tools
brew install matchlock
brew install waitrose
brew install icloud
brew install google-workspace-mcp
brew install thirdspace
brew install spotplay
```

Or install directly:

```bash
brew install jingkaihe/essentials/matchlock
brew install jingkaihe/essentials/waitrose
brew install jingkaihe/essentials/icloud
brew install jingkaihe/essentials/google-workspace-mcp
brew install jingkaihe/essentials/thirdspace
brew install jingkaihe/essentials/spotplay
```

## Available Formulas

### matchlock

Lightweight micro-VM sandbox for running AI agents securely.

- **Repository**: https://github.com/jingkaihe/matchlock
- **Usage**:
  ```bash
  matchlock --help
  matchlock version
  matchlock run --image alpine:latest echo 'Hello from matchlock'
  ```

### google-workspace-mcp

MCP server for Google Workspace services.

- **Repository**: https://github.com/jingkaihe/google-workspace-mcp
- **Usage**:
  ```bash
  google-workspace-mcp --help
  google-workspace-mcp version
  ```

### waitrose

Go client library and CLI for the Waitrose & Partners grocery API.

- **Repository**: https://github.com/jingkaihe/waitrose
- **Usage**:
  ```bash
  waitrose --help
  waitrose login -u email@example.com -p password
  waitrose trolley
  waitrose search "organic eggs"
  ```

### icloud

CLI for interacting with iCloud services.

- **Repository**: https://github.com/jingkaihe/icloud-cli
- **Usage**:
  ```bash
  icloud --help
  icloud login
  icloud calendar list
  icloud mail list
  ```

### thirdspace

Unofficial CLI and TUI for browsing and booking Third Space gym classes.

- **Repository**: https://github.com/jingkaihe/thirdspace
- **Usage**:
  ```bash
  thirdspace --help
  thirdspace login --email you@example.com
  thirdspace classes
  ```

### spotplay

Control Spotify playback, library, and playlists from the terminal.

- **Repository**: https://github.com/jingkaihe/spotplay
- **Usage**:
  ```bash
  spotplay --help
  spotplay version
  spotplay auth
  spotplay search 'Daft Punk'
  ```

## Updating

To update to the latest versions:

```bash
brew update
brew upgrade matchlock waitrose icloud google-workspace-mcp thirdspace spotplay
```

## About

Formulas are updated as new releases are published to their respective repositories.
