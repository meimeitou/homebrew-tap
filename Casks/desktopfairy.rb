cask "desktopfairy" do
  version "0.8.10"
  # run `shasum -a 256 DesktopFairy-<version>-arm64.dmg` after each release and update here
  sha256 "0ed2f87035bddaa43a2aecd562e3032b4b327a6e56b2bbe80b158e628bd426c5"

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
