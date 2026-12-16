cask "marin" do
  version "0.1.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/fastsnowy/marin/releases/download/v#{version}/marin-v#{version}-macos-arm64.dmg"
  name "Marin"
  desc "Desktop DTV player for Mirakurun"
  homepage "https://github.com/fastsnowy/marin"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "marin.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper blocks it while quarantined.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/marin.app"]
  end

  zap trash: "~/Library/Application Support/marin"
end
