cask "sururi" do
  version "0.5.0"
  sha256 "aee4db929b909174bfec7b2ec53cb7303bc6528720f82d4a509663fb36ec9fb5"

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
    The first time, add Sururi in System Settings:
      Keyboard > Input Sources > Edit... > + > Japanese > Hiragana (Sururi)
    If it is not in the list, log out and back in.

    After an update, macOS asks once whether Sururi may use the key to its
    history. Enter your login password and choose "Always Allow".
  EOS
end
