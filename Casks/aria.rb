cask "aria" do
  version "0.8.10"
  sha256 "cd11e2ffc8909bb9c7147aa02b309583da4527fbec0f662039a60b70c1f0390f"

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
