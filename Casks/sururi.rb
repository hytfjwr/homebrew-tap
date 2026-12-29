cask "sururi" do
  version "0.2.0"
  sha256 "0003d9b9fd9e1f1b802a01bdc3618254dcb2c2157d7fcac32d3857b48375a775"

  url "https://github.com/hytfjwr/sururi/releases/download/v#{version}/Sururi.zip"
  name "Sururi"
  name "するり"
  desc "Japanese input method with an engine written in Blood"
  homepage "https://github.com/hytfjwr/sururi"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  input_method "Sururi.app"

  # The app is not notarized, so remove the quarantine attribute to let it open.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{staged_path}}/Sururi.app"]
  end

  uninstall quit: "io.github.hytfjwr.inputmethod.Sururi"

  # The history, and the keys to it. Each call deletes one, until there is none.
  zap script: {
        executable:   "/bin/sh",
        args:         [
          "-c", "while security delete-generic-password -s io.github.hytfjwr.inputmethod.Sururi; do :; done"
        ],
        must_succeed: false,
      },
      trash:  "~/Library/Containers/io.github.hytfjwr.inputmethod.Sururi"

  caveats <<~EOS
    The first time, log out and back in, and add Sururi in System Settings:
      Keyboard > Input Sources > Edit... > + > Japanese > するり

    After an update, macOS asks once whether Sururi may use the key to its
    history. Enter your login password and choose "Always Allow".
  EOS
end
