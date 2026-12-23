cask "process-compose-macos" do
  version "0.2.1"
  sha256 "5e249b6711f905c44dc7047270595dfa044a93640191145d1a485fa33a536543"

  url "https://github.com/thalesfp/process-compose-macos/releases/download/v#{version}/process-compose-macos-#{version}.dmg"
  name "Process Compose"
  desc "macOS window onto a process-compose dev stack"
  homepage "https://github.com/thalesfp/process-compose-macos"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Process Compose.app"

  zap trash: [
    "~/Library/Application Support/me.thales.process-compose",
    "~/Library/Preferences/me.thales.process-compose.plist",
    "~/Library/Saved Application State/me.thales.process-compose.savedState",
  ]
end
