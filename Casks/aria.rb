cask "aria" do
  version "0.8.5"
  sha256 "9debc339c9878bdbf6417508828f20f100b57effeaafa56a69f59c2da0e14698"

  url "https://github.com/5060-Solutions/aria/releases/download/v#{version}/Aria_#{version}_universal.dmg"
  name "Aria"
  desc "SIP softphone"
  homepage "https://aria-softphone.com"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :catalina"

  app "Aria.app"

  zap trash: [
    "~/Library/Application Support/com.5060solutions.aria",
    "~/Library/Caches/com.5060solutions.aria",
    "~/Library/Preferences/com.5060solutions.aria.plist",
    "~/Library/Saved Application State/com.5060solutions.aria.savedState",
  ]
end
