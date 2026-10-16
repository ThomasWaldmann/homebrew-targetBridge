cask "targetbridge" do
  arch arm: "arm64", intel: "x86_64"

  version "3.6.0"
  sha256 arm:   "190b485f55174148dcb48ba897f9e9813a42bc54977fb8c10958f1cffed3682e",
         intel: "b5c4164ca96b24da6d72bae69391def1e1c93d03885f64746488e40b13733238"

  url "https://github.com/swellweb/targetBridge/releases/download/v#{version}/TargetBridge-#{arch}.app.zip"
  name "TargetBridge"
  desc "Use a second computer as an external display over Thunderbolt Bridge"
  homepage "https://github.com/swellweb/targetBridge"

  depends_on macos: :sonoma

  app "TargetBridge.app"

  zap trash: [
    "~/Library/Application Support/com.targetbridge.sender",
    "~/Library/Caches/com.targetbridge.sender",
    "~/Library/Preferences/com.targetbridge.sender.plist",
    "~/Library/Saved Application State/com.targetbridge.sender.savedState",
  ]
end
