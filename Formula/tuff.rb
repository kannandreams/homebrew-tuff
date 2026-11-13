class Tuff < Formula
  desc "Manage and govern agent capabilities"
  homepage "https://github.com/kannandreams/tuff"
  license "MIT"
  version "0.17.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kannandreams/tuff/releases/download/v0.17.0/tuff-aarch64-apple-darwin.tar.gz"
      sha256 "81710d96d20585cc3eb581ad31841d0dd36b8b17604c6933abc99a4fa83baf8b"
    else
      url "https://github.com/kannandreams/tuff/releases/download/v0.17.0/tuff-x86_64-apple-darwin.tar.gz"
      sha256 "139e98a7c64dfa7c6f98e00bc6c188d1e103d4f3b7f5c2a5c64362c7b64b3c57"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kannandreams/tuff/releases/download/v0.17.0/tuff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "894cc6b7b7063d55df9023daa313eea58a8eab6970c17e9af7af5d679d31c13a"
    else
      url "https://github.com/kannandreams/tuff/releases/download/v0.17.0/tuff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "646cad88d23391c5921315952192ab2c4d55f90b769805a5889a17a5ae5043e8"
    end
  end

  def install
    bin.install "tuff"
  end

  test do
    system "#{bin}/tuff", "--version"
  end
end
