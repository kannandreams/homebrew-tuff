class Tuff < Formula
  desc "Manage and govern agent capabilities"
  homepage "https://github.com/kannandreams/tuff"
  license "MIT"
  version "0.20.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kannandreams/tuff/releases/download/v0.20.0/tuff-aarch64-apple-darwin.tar.gz"
      sha256 "3e1ca056d948a65a46131f94a4545c9bbd22b37c8e4f7b9498808fdb706fbf9f"
    else
      url "https://github.com/kannandreams/tuff/releases/download/v0.20.0/tuff-x86_64-apple-darwin.tar.gz"
      sha256 "238ba116843ce68548fe5a8fcf277dd712e7d5da4fe129106385fdd948522d47"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kannandreams/tuff/releases/download/v0.20.0/tuff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c90ee1f44adf04630138a4b3524cde844b4973c5bb821046cd17dca4a653b165"
    else
      url "https://github.com/kannandreams/tuff/releases/download/v0.20.0/tuff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e4c31ded22971db72a0adf4d64a61eb723f075a03b008ac5f38fc472d72df434"
    end
  end

  def install
    bin.install "tuff"
  end

  test do
    system "#{bin}/tuff", "--version"
  end
end
