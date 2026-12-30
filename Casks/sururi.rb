cask "sururi" do
  version "0.3.1"
  sha256 "111f7da0b127eb8e11a3c512400a61168bdec51e8763ccca88ecffbf280c56ea"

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
      Keyboard > Input Sources > Edit... > + > Japanese > するり
    If it is not in the list, log out and back in.

    After an update, macOS asks once whether Sururi may use the key to its
    history. Enter your login password and choose "Always Allow".
  EOS
end
