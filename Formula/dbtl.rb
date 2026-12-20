class Dbtl < Formula
  desc "Terminal UI for exploring dbt model lineage as ASCII art"
  homepage "https://github.com/hytfjwr/dbtl"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hytfjwr/dbtl/releases/download/v0.7.7/dbtl-v0.7.7-aarch64-apple-darwin.tar.gz"
      sha256 "caa96d252d1d87e6a40a77f9f3b9bc7da42595efedf597f5ec0cd3241b5c239e"
    end
    on_intel do
      url "https://github.com/hytfjwr/dbtl/releases/download/v0.7.7/dbtl-v0.7.7-x86_64-apple-darwin.tar.gz"
      sha256 "5d613a1d5631babc937c58a92dcace146c083d7e41ca2e807d92b11a50b43ac6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hytfjwr/dbtl/releases/download/v0.7.7/dbtl-v0.7.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "013667198cf428a395879fa62047b757738aa5595a22ba5d276eff44c44bffc0"
    end
    on_intel do
      url "https://github.com/hytfjwr/dbtl/releases/download/v0.7.7/dbtl-v0.7.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7c792cc429d1f199c99b62e0687b1414166d8bf20445c82a7365fc08be1fcaaf"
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
