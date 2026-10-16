cask "targetbridge-receiver" do
  arch arm: "arm64", intel: "x86_64"

  version "3.6.0"
  sha256 arm:   "b4242c311200bf7883c4f7d5bb0290bbbc714ae07eecaaa2c574fc7219f95fb0",
         intel: "1a93170e68291d2820f405362777ab6623f50c86f51bf904231aea660c0fb677"

  on_arm do
    depends_on macos: :sequoia
  end
  on_intel do
    depends_on macos: :sonoma
  end

  url "https://github.com/swellweb/targetBridge/releases/download/v#{version}/TargetBridge-Receiver-#{arch}.app.zip"
  name "TargetBridge Receiver"
  desc "Act as an external display for another computer over Thunderbolt Bridge"
  homepage "https://github.com/swellweb/targetBridge"

  app "TargetBridge Receiver.app"

  zap trash: [
    "~/Library/Application Support/com.targetbridge.receiver",
    "~/Library/Caches/com.targetbridge.receiver",
    "~/Library/Preferences/com.targetbridge.receiver.plist",
    "~/Library/Saved Application State/com.targetbridge.receiver.savedState",
  ]
end
