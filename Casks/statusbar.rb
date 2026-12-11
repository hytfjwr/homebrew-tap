cask "statusbar" do
  version "0.20.1"
  sha256 "422ce8c93d60610f51ea9648a1bd907a58d9e4ddd9a97f4d63f87a629d7b3124"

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
