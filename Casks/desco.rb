cask "desco" do
  version "1.1.0"
  sha256 "d6a26ef3b67eaa21994d7450d39ef10d599a0bec070607fa24249a72dc8587f4"

  url "https://github.com/petrmuselik/pmworks/releases/download/v#{version}/Desco-#{version}.dmg"
  name "Desco"
  desc "Menu-bar manager that names and labels your desktops (Spaces)"
  homepage "https://petrmuselik.github.io/pmworks/"

  livecheck do
    url "https://desco.pmworkshop.workers.dev/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Desco.app"

  zap trash: [
    "~/Library/Application Support/Desco",
    "~/Library/Preferences/dev.petrmuselik.desco.plist",
  ]
end
