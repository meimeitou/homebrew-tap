cask "desktopfairy" do
  version "0.7.8"
  # run `shasum -a 256 DesktopFairy-<version>-arm64.dmg` after each release and update here
  sha256 "0403eca4d426268ae7297d95ee81e218d3b8c2d7a683b607a9d9784f8e207a6a"

  url "https://github.com/meimeitou/DesktopFairy/releases/download/v#{version}/DesktopFairy-#{version}-arm64.dmg"
  name "DesktopFairy"
  desc "macOS desktop Live2D companion with AI assistant"
  homepage "https://github.com/meimeitou/DesktopFairy"

  app "DesktopFairy.app"

  caveats <<~EOS
    DesktopFairy is not signed with an Apple Developer certificate.
    If macOS blocks the app, run:
      sudo xattr -dr com.apple.quarantine /Applications/DesktopFairy.app
  EOS
end
