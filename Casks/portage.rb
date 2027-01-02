cask "portage" do
  version "0.1.0"
  sha256 "84877307aea7211cbb70ea72b87d4e0948aa06870a8ee2ccdd678cff89060eda"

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
