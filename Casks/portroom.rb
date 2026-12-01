cask "portroom" do
  version "1.0.0"
  sha256 "7642bbdecd68ed3244e4547044e1e11f988992c82f16820ebb62df93ad1f644e"

  url "https://downloads.portroom.dev/Portroom-#{version}.dmg"
  name "Portroom"
  desc "Manager for local development servers"
  homepage "https://portroom.dev/"

  livecheck do
    url "https://portroom.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Portroom.app"
  binary "#{appdir}/Portroom.app/Contents/Resources/portroom"

  zap trash: [
    "~/Library/Application Support/Portroom",
    "~/Library/Caches/com.anconic.Portroom",
    "~/Library/HTTPStorages/com.anconic.Portroom",
    "~/Library/Logs/Portroom",
    "~/Library/Preferences/com.anconic.Portroom.plist",
    "~/Library/Saved Application State/com.anconic.Portroom.savedState",
  ]
end
