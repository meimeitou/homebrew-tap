cask "desktopfairy" do
  version "0.8.11"
  # run `shasum -a 256 DesktopFairy-<version>-arm64.dmg` after each release and update here
  sha256 "ec773242c44219fb9c6735e0726183579ff40db91b65f92ccab5fe8975e5e006"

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
