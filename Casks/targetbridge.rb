cask "targetbridge" do
  version "3.0.1"
  sha256 "437469d228b3ad6820769cc06a304c91fecfeccc28dc8dcbad24c00499ac745f"

  url "https://github.com/swellweb/targetBridge/releases/download/v#{version}/TargetBridge-arm64.app.zip"
  name "TargetBridge"
  desc "Use a second computer as an external display over Thunderbolt Bridge"
  homepage "https://github.com/swellweb/targetBridge"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "TargetBridge.app"

  zap trash: [
    "~/Library/Application Support/com.targetbridge.sender",
    "~/Library/Caches/com.targetbridge.sender",
    "~/Library/Preferences/com.targetbridge.sender.plist",
    "~/Library/Saved Application State/com.targetbridge.sender.savedState",
  ]
end
