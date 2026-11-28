class Tuff < Formula
  desc "Manage and govern agent capabilities"
  homepage "https://github.com/kannandreams/tuff"
  license "MIT"
  version "0.21.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kannandreams/tuff/releases/download/v0.21.1/tuff-aarch64-apple-darwin.tar.gz"
      sha256 "b6c34c81dc6c066b56aee5369b159d7fd30bb20d6c081589160d9ceebe0e8ba7"
    else
      url "https://github.com/kannandreams/tuff/releases/download/v0.21.1/tuff-x86_64-apple-darwin.tar.gz"
      sha256 "66431b5066f4314cabae02e85da8bafea058355019e9e9de45453f37fe53458b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kannandreams/tuff/releases/download/v0.21.1/tuff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6927552450fce443292678594529c0fb34dbc2aaddf85b717a1eaabea867f1d0"
    else
      url "https://github.com/kannandreams/tuff/releases/download/v0.21.1/tuff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "59d78f6187aa4a71f0406959452af4c6555b1573c31f67a286376dbc0367529a"
    end
  end

  def install
    bin.install "tuff"
  end

  test do
    system "#{bin}/tuff", "--version"
  end
end
