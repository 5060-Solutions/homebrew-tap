cask "aria" do
  version "0.8.12"
  sha256 "c6413e05fe31abdf2187b11c99b58a0b0cbd2189736d78001d04b674163fd172"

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
