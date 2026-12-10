cask "aria" do
  version "0.8.6"
  sha256 "775671dfaed66f33fa805079dad5764093b3e33a2a197f08909a469beb910510"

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
