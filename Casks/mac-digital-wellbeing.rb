cask "mac-digital-wellbeing" do
  version "0.2.0"
  sha256 "c5732ed94a187c6783110fd3c6917d62de376e4ce7bde971b5481fde8f5eb255"

  url "https://github.com/Satyamjha108/mac-digital-wellbeing/releases/download/v#{version}/MacDigitalWellbeing-#{version}-arm64.zip"
  name "Mac Digital Wellbeing"
  desc "Zero-sudo Screen Time and calibrated nanojoule battery attribution (Swift + Blood)"
  homepage "https://satyamkumar.me/mac-digital-wellbeing/"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "MacDigitalWellbeing.app"
  binary "#{appdir}/MacDigitalWellbeing.app/Contents/MacOS/wellbeing"

  caveats <<~EOS
    Mac Digital Wellbeing is ad-hoc signed (not Apple Developer ID notarized).
    If macOS blocks the first launch, allow it under System Settings -> Privacy & Security.
  EOS
end
