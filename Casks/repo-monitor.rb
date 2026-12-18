cask "repo-monitor" do
  version "0.1.0"
  sha256 "977f847f912ad139b7d6e13b8004c24854c617fcc08c64c03177f4fc14936732"

  url "https://github.com/emmaneugene/repo-monitor/releases/download/v#{version}/Repo-Monitor-#{version}.zip"
  name "Repo Monitor"
  desc "Menu bar app that monitors local Git repositories against their remotes"
  homepage "https://github.com/emmaneugene/repo-monitor"

  depends_on macos: ">= :sonoma"

  app "Repo Monitor.app"

  zap trash: [
    "~/Library/Application Support/repo-monitor",
    "~/Library/Preferences/com.emmaneugene.repo-monitor.plist",
  ]

  caveats <<~EOS
    Repo Monitor is not notarized yet, so macOS blocks the first launch.
    Allow it in System Settings › Privacy & Security, or run:
      xattr -dr com.apple.quarantine "#{appdir}/Repo Monitor.app"
  EOS
end
