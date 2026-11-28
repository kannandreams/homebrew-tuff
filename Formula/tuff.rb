class Tuff < Formula
  desc "Manage and govern agent capabilities"
  homepage "https://github.com/kannandreams/tuff"
  license "MIT"
  version "0.21.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kannandreams/tuff/releases/download/v0.21.0/tuff-aarch64-apple-darwin.tar.gz"
      sha256 "1981e7976e22110b9338affa99c668c4d340bf0835af2c172efe04e7cb250866"
    else
      url "https://github.com/kannandreams/tuff/releases/download/v0.21.0/tuff-x86_64-apple-darwin.tar.gz"
      sha256 "57c77a40624f4e34cc273cad71a441ef50575780eed6eded3441a9a3312defee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kannandreams/tuff/releases/download/v0.21.0/tuff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0a74563eecda25a6733ae7784631dfb7907ff7209b88fc924fcebd106a28e297"
    else
      url "https://github.com/kannandreams/tuff/releases/download/v0.21.0/tuff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff73302161a7339a36a00881f103070e20414ffecd1853f67bfe3abf4e3fd8ea"
    end
  end

  def install
    bin.install "tuff"
  end

  test do
    system "#{bin}/tuff", "--version"
  end
end
