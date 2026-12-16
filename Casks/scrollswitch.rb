cask "scrollswitch" do
  version "0.1.1"
  sha256 "b414f2b70aba0658515ee33b3465e5b249c95d99d419df2fef9dada5bd4e310f"

  url "https://github.com/hytfjwr/ScrollSwitch/releases/download/v#{version}/ScrollSwitch.zip"
  name "ScrollSwitch"
  desc "Separate scroll directions for trackpad and mouse"
  homepage "https://github.com/hytfjwr/ScrollSwitch"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ScrollSwitch.app"

  # The app is not notarized, so remove the quarantine attribute to let it open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/ScrollSwitch.app"]
  end

  uninstall quit: "io.github.hytfjwr.ScrollSwitch"

  zap trash: "~/Library/Preferences/io.github.hytfjwr.ScrollSwitch.plist"
end
