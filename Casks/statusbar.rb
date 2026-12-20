cask "statusbar" do
  version "0.22.0"
  sha256 "0ced7dad71c0bc3b501b1fc69db82197caeb76eb0c6cd09b82064b731a6d1a79"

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
