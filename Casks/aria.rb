cask "aria" do
  version "0.8.8"
  sha256 "74649bdf2967f1b2d1699c6f66aec9df3ac1604573313b90d2e4ae33ef14ba34"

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
