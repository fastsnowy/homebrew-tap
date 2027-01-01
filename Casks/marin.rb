cask "marin" do
  version "0.4.1"
  sha256 "a7141bb95315b241d7660e55474603b896199efbdd5a01ee4b522a6e71093dc1"

  url "https://github.com/fastsnowy/marin/releases/download/v#{version}/marin-v#{version}-macos-arm64.dmg"
  name "Marin"
  desc "Desktop DTV player for Mirakurun"
  homepage "https://github.com/fastsnowy/marin"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "marin.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper blocks it while quarantined.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/marin.app"]
  end

  zap trash: "~/Library/Application Support/marin"
end
