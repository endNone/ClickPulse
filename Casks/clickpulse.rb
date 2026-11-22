# frozen_string_literal: true

cask "clickpulse" do
  arch arm: "arm64", intel: "x64"

  version "0.3.2"
  sha256 arm:   "dbfdc5070033a289841f08ddc647987776c3936f7efd2edddb42f8710333fbe5",
         intel: "2203990a601c7933fee11af1f95578b7e8b2a05acdc4ac5ee30845a694ce7907"

  url "https://github.com/endNone/ClickPulse/releases/download/v#{version}/ClickPulse-#{version}-macos-#{arch}.dmg"
  name "ClickPulse"
  desc "Local keyboard and mouse activity statistics"
  homepage "https://github.com/endNone/ClickPulse"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "ClickPulse.app"

  uninstall launchctl: "app.clickpulse.desktop.login",
            quit:      "app.clickpulse.desktop"

  zap trash: [
    "~/Library/Application Support/ClickPulse",
    "~/Library/Caches/ClickPulse",
    "~/Library/LaunchAgents/app.clickpulse.desktop.login.plist",
    "~/Library/Logs/clickpulse.log*",
    "~/Library/Preferences/app.clickpulse.desktop.plist",
    "~/Library/WebKit/app.clickpulse.desktop",
  ]

  caveats <<~EOS
    ClickPulse is not notarized. macOS may require Open Anyway on first launch.
    Enable Input Monitoring in System Settings to start recording.
    Updates may require refreshing the existing Input Monitoring permission.
    Installation guide: https://github.com/endNone/ClickPulse/blob/main/docs/install-macos.md
  EOS
end
