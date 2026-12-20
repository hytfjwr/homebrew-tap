class Dbtl < Formula
  desc "Terminal UI for exploring dbt model lineage as ASCII art"
  homepage "https://github.com/hytfjwr/dbtl"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hytfjwr/dbtl/releases/download/v0.7.8/dbtl-v0.7.8-aarch64-apple-darwin.tar.gz"
      sha256 "0a2ece0602c2dcd1d24cffa8abb1957f9b6f763977b94f8eac7a7495523b7507"
    end
    on_intel do
      url "https://github.com/hytfjwr/dbtl/releases/download/v0.7.8/dbtl-v0.7.8-x86_64-apple-darwin.tar.gz"
      sha256 "e9d69f6d4421fb5cd4c9b1349af2dea5eb2963fd19abb1a645dc3e713424071c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hytfjwr/dbtl/releases/download/v0.7.8/dbtl-v0.7.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2b89ba96d0beefc3df879fd5ef3b04d582c1892e3a4aa0cd71b42935d37e6e1e"
    end
    on_intel do
      url "https://github.com/hytfjwr/dbtl/releases/download/v0.7.8/dbtl-v0.7.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f71139c95a974800305c73e38cc00800c07254d0f8d9224ae2eaab613445d26c"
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
