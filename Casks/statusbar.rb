cask "statusbar" do
  version "0.21.0"
  sha256 "4523a4f4a73e74130f7dfbd77ad08d5539fab46ed5d158783d1cff0125f23ccb"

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
