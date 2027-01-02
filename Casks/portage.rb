cask "portage" do
  version "0.1.0"
  sha256 "9081e389534ad07615ded40171d13e6bafc92497c783fd41f09bbf11c411f32e"

  url "https://github.com/Satyamjha108/portage/releases/download/v#{version}/Portage-#{version}.dmg",
      verified: "github.com/Satyamjha108/portage/"
  name "Portage"
  desc "Native macOS Android MTP file transfer"
  homepage "https://satyamkumar.me/portage/"

  depends_on macos: ">= :sonoma"
  # v0.1.0 ships only Apple Silicon binaries.
  depends_on arch: :arm64

  app "Portage.app"
  binary "#{appdir}/Portage.app/Contents/MacOS/portage"

  caveats <<~EOS
    Portage v0.1.0 is ad-hoc signed and not notarized. On first launch, macOS may block the app.
    If you trust this official release, remove the downloaded app's quarantine attribute with:
      xattr -cr /Applications/Portage.app
  EOS

  zap trash: ["~/Library/Preferences/me.satyamkumar.portage.plist"]
end
