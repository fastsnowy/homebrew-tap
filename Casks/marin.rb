cask "marin" do
  version "0.2.1"
  sha256 "fb13bdc5a3e794b7377df29843feb5c1d61699b59ada24c2a5a158074b5a5a8d"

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
