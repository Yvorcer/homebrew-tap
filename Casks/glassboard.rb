cask "glassboard" do
  version "1.0.0"
  sha256 "2b34f5053b3e1266ea4bd7cb715bab22456c3bf8f914b26b2528e3ae9805fb48"

  url "https://github.com/Yvorcer/homebrew-tap/releases/download/glassboard-v#{version}/Glassboard-#{version}.zip"
  name "Glassboard"
  desc "Clipboard history with a Liquid Glass design"
  homepage "https://github.com/Yvorcer/homebrew-tap"

  # The repo's releases are shared with QuickSnip, so only look at Glassboard's tags.
  livecheck do
    url :url
    regex(/^glassboard-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :tahoe

  app "Glassboard.app"

  # Not notarized (no paid Apple Developer account), so clear the download
  # quarantine; otherwise macOS refuses to open the app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Glassboard.app"], must_succeed: false
  end

  uninstall quit: "local.glassboard"

  zap trash: [
    "~/Library/Application Support/Glassboard",
    "~/Library/Preferences/local.glassboard.plist",
  ]
end
