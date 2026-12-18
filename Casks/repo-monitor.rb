cask "repo-monitor" do
  version "0.2.0"
  sha256 "c7bf072edca4f9176d9b830eaca8b791f0a7cf6ebede728e6312daf3847e908b"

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
