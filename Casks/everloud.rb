# The Everloud app, built, signed and notarized by the release of
# everloud/platform. Its release job writes this file from
# scripts/release/everloud.rb there, with the new `version` and `sha256`:
# change the recipe in that repository, not here.
cask "everloud" do
  version "0.8.0"
  sha256 "0557276dc038902c67a019fcfa2d42b76ccc090ea07bfa8751a8debb41d0629f"

  url "https://download.everloud.ai/everloud/desktop/#{version}/Everloud-#{version}-aarch64.dmg"
  name "Everloud"
  desc "Plans, writes, edits and publishes short videos and posts in your voice"
  homepage "https://everloud.ai/"

  livecheck do
    url "https://download.everloud.ai/everloud/desktop/latest.txt"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  # The app updates itself; Homebrew leaves a newer one alone.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Everloud.app"

  # The account's caches and renders on this computer. The session and the
  # provider credentials stay in the keychain.
  zap trash: [
    "~/Library/Application Support/ai.everloud.desktop",
    "~/Library/Caches/ai.everloud.desktop",
    "~/Library/Preferences/ai.everloud.desktop.plist",
    "~/Library/Saved Application State/ai.everloud.desktop.savedState",
    "~/Library/WebKit/ai.everloud.desktop",
  ]
end
