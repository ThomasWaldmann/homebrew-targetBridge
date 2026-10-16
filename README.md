# homebrew-targetBridge

Homebrew tap for [targetBridge](https://github.com/swellweb/targetBridge) — use a
second Mac as an external display for another Mac over Thunderbolt Bridge.

## Install

```sh
brew tap swellweb/targetbridge
```

Then install the app you need:

```sh
# Sender — runs on the Mac whose screen is extended
brew install --cask targetbridge

# Receiver — runs on the Mac used as the display
brew install --cask targetbridge-receiver
```

Both casks automatically download the right build (Apple Silicon or Intel) for
your Mac.

## Casks

| Cask | App | Min. macOS (Apple Silicon) | Min. macOS (Intel) |
| --- | --- | --- | --- |
| `targetbridge` | TargetBridge (sender) | Sonoma (14) | Sonoma (14) |
| `targetbridge-receiver` | TargetBridge Receiver | Sequoia (15) | Sonoma (14) |

## Upgrading

Run the matching command on each machine.

On the sender Mac:

```sh
brew update
brew upgrade --cask targetbridge
```

On the Mac used as the display (receiver):

```sh
brew update
brew upgrade --cask targetbridge-receiver
```
