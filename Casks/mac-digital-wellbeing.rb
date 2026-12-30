cask "mac-digital-wellbeing" do
  version "0.3.0"
  sha256 "781b9e70e0db154e640d2fb010023dcd1cec1a2b4f656d4472f13655448acca3"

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
