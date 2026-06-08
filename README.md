# homebrew-targetBridge

Homebrew tap for [targetBridge](https://github.com/swellweb/targetBridge) — use an
Intel Mac as an external display for an Apple Silicon Mac over Thunderbolt Bridge.

## Install

```sh
brew tap swellweb/targetbridge
```

Then install the app you need:

```sh
# Sender — runs on the Apple Silicon Mac (Apple Silicon only)
brew install --cask targetbridge

# Receiver — runs on the Mac used as the display (Intel or Apple Silicon)
brew install --cask targetbridge-receiver
```

`targetbridge-receiver` automatically downloads the right build for your
architecture.

## Casks

| Cask | App | Architecture | Min. macOS |
| --- | --- | --- | --- |
| `targetbridge` | TargetBridge (sender) | Apple Silicon | Sonoma (14) |
| `targetbridge-receiver` | TargetBridge Receiver | Intel + Apple Silicon | Big Sur (11) |

## Upgrading

Run the matching command on each machine.

On the Apple Silicon Mac (sender):

```sh
brew update
brew upgrade --cask targetbridge
```

On the Mac used as the display (receiver):

```sh
brew update
brew upgrade --cask targetbridge-receiver
```
