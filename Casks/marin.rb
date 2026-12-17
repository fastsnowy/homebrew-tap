cask "marin" do
  version "0.2.0"
  sha256 "76f4728baada9742a2534f2cceca5dcf16a686a72eb9fd361ec6624574386ed5"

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
