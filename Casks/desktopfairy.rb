cask "desktopfairy" do
  version "0.9.0"
  # run `shasum -a 256 DesktopFairy-<version>-arm64.dmg` after each release and update here
  sha256 "947f46d4427a3e35a7fa8bca4c81e06c4e15a9196d3f034a4569b25fa6741679"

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
