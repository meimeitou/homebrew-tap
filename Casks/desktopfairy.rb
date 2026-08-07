cask "desktopfairy" do
  version "0.3.1"
  # run `shasum -a 256 DesktopFairy-<version>-arm64.dmg` after each release and update here
  sha256 "b8ff96c0fb2d18e75803f8c052cd24458673b2c0498a36409e7208c1533a7968"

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
