cask "volume-split" do
  version "0.7"
  sha256 "9237d468f0f44a7b93d813d802d159db7e61b74d1ebe2c55196d245a227fd124"

  url "https://github.com/elkwaet/Volume-Split-MacOS/releases/download/v#{version}/VolumeSplit-#{version}.zip"
  name "Volume Split"
  desc "Per-application volume control in the menu bar"
  homepage "https://github.com/elkwaet/Volume-Split-MacOS"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app needs macOS 14.2 (Core Audio process taps); Homebrew can only express 14.0.
  depends_on macos: ">= :sonoma"

  app "Volume Split.app"

  # Volume Split is not notarized: remove the quarantine flag so Gatekeeper does not block it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Volume Split.app"]
  end

  uninstall quit: "io.github.elkwaet.VolumeSplit"

  zap trash: [
    "~/Library/Logs/VolumeSplit",
    "~/Library/Preferences/io.github.elkwaet.VolumeSplit.plist",
  ]

  caveats <<~EOS
    Volume Split requires macOS 14.2 or later.

    The first time you lower an application's volume, macOS asks for permission to
    record system audio. Allow it, otherwise the captured sound stays silent.
    You can review it in System Settings > Privacy & Security > Screen & System Audio Recording.
    The app is not signed with a developer certificate, so macOS may ask again after an update.
  EOS
end
