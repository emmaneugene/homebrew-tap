cask "repo-monitor" do
  version "0.2.1"
  sha256 "0ae667441c5f7a4316db4fbe91f76c04d711b2c6fc277f7d378647372bd027a8"

  url "https://github.com/emmaneugene/repo-monitor/releases/download/v#{version}/Repo-Monitor-#{version}.zip"
  name "Repo Monitor"
  desc "Menu bar app that monitors local Git repositories against their remotes"
  homepage "https://github.com/emmaneugene/repo-monitor"

  depends_on macos: :sonoma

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
