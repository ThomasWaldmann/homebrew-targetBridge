cask "targetbridge-receiver" do
  arch arm: "arm64", intel: "x86_64"

  version "3.0.1"
  sha256 arm:   "64fed768dac2bff7742e21a421e99b1bb344cdb621bb8cd576840d65d61dcf13",
         intel: "3c0fb16a85aa1714a4a8437369177818ddb5b6bc56f343e21559e1f0897a8242"

  url "https://github.com/swellweb/targetBridge/releases/download/v#{version}/TargetBridge-Receiver-#{arch}.app.zip"
  name "TargetBridge Receiver"
  desc "Act as an external display for another computer over Thunderbolt Bridge"
  homepage "https://github.com/swellweb/targetBridge"

  depends_on macos: :big_sur

  app "TargetBridge Receiver.app"

  zap trash: [
    "~/Library/Application Support/com.targetbridge.receiver",
    "~/Library/Caches/com.targetbridge.receiver",
    "~/Library/Preferences/com.targetbridge.receiver.plist",
    "~/Library/Saved Application State/com.targetbridge.receiver.savedState",
  ]
end
