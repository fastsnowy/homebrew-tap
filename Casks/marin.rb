cask "marin" do
  version "0.3.0"
  sha256 "9cae2dcc13e3ca6b0c5c08e65aca01da291d2c4aded101e8cf0a9f2cea789e5d"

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
