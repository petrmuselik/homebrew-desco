cask "desco" do
  version "1.0.2"
  sha256 "e098dccd1694dc98db93597556610e0670f6c3e476dc1a01d64d2b9e52471f02"

  url "https://github.com/petrmuselik/pmworks/releases/download/v#{version}/Desco-#{version}.dmg",
      verified: "github.com/petrmuselik/pmworks/"
  name "Desco"
  desc "Menu-bar manager that names and labels macOS desktops (Spaces)"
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
