class Dbtl < Formula
  desc "Terminal UI for exploring dbt model lineage as ASCII art"
  homepage "https://github.com/hytfjwr/dbtl"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hytfjwr/dbtl/releases/download/v0.7.6/dbtl-v0.7.6-aarch64-apple-darwin.tar.gz"
      sha256 "8e3c9face708108858c314b2c17f2ff34c4d19e32a22af175fda8417b0e95a77"
    end
    on_intel do
      url "https://github.com/hytfjwr/dbtl/releases/download/v0.7.6/dbtl-v0.7.6-x86_64-apple-darwin.tar.gz"
      sha256 "219ab2bd8af072f747f8c6e689c12a2b87a0e5e818779559174ecc5010f65696"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hytfjwr/dbtl/releases/download/v0.7.6/dbtl-v0.7.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e57a65c63232a67b3b474bd0730ffa37af4bc6acad330f7ee04acecebc1f89a0"
    end
    on_intel do
      url "https://github.com/hytfjwr/dbtl/releases/download/v0.7.6/dbtl-v0.7.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "57440317c12751bef464f090b231328d94ed3281a22a58b8ea59f1d7f1e8549c"
    end
  end

  def install
    bin.install "dbtl"
    bash_completion.install "completions/dbtl.bash" => "dbtl"
    zsh_completion.install "completions/_dbtl"
    fish_completion.install "completions/dbtl.fish"
    man1.install "man/dbtl.1"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dbtl --version")
  end
end
