cask "marin" do
  version "0.1.1"
  sha256 "7484a89fd146b9e5e3ce63cb2024e5658e3fe763fd799ecf7685a92e14304376"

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
