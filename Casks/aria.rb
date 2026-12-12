cask "aria" do
  version "0.8.7"
  sha256 "066db9a22338b2caf2423ae03f87436586233dee36da299f6f75a9986075d1b0"

  url "https://github.com/5060-Solutions/aria/releases/download/v#{version}/Aria_#{version}_universal.dmg"
  name "Aria"
  desc "SIP softphone"
  homepage "https://aria-softphone.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Aria.app"

  zap trash: [
    "~/Library/Application Support/com.5060solutions.aria",
    "~/Library/Caches/com.5060solutions.aria",
    "~/Library/Preferences/com.5060solutions.aria.plist",
    "~/Library/Saved Application State/com.5060solutions.aria.savedState",
  ]
end
