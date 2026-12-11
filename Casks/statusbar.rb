cask "statusbar" do
  version "0.20.2"
  sha256 "fc9acc97358e8c12688a758189b2a30d34ecd0d467cf84cacc556b89c7df8fc3"

  url "https://github.com/hytfjwr/StatusBar/releases/download/v#{version}/StatusBar.zip"
  name "StatusBar"
  desc "Swift-native custom status bar"
  homepage "https://github.com/hytfjwr/StatusBar"

  depends_on macos: :tahoe

  app "StatusBar.app"
  binary "#{appdir}/StatusBar.app/Contents/MacOS/sbar"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/StatusBar.app"]
  end

  zap trash: "~/.config/statusbar"
end
