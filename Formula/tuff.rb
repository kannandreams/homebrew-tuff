class Tuff < Formula
  desc "Manage and govern agent capabilities"
  homepage "https://github.com/kannandreams/tuff"
  license "MIT"
  version "0.19.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kannandreams/tuff/releases/download/v0.19.0/tuff-aarch64-apple-darwin.tar.gz"
      sha256 "f7adb9df50721df1d291458a0ab68e42dc85be6bec9ea73ab14f9505bec09779"
    else
      url "https://github.com/kannandreams/tuff/releases/download/v0.19.0/tuff-x86_64-apple-darwin.tar.gz"
      sha256 "cb33a3c6008485d018c75d6d6ed03a34d85e8f828745a2de6aa1d0a86dade131"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kannandreams/tuff/releases/download/v0.19.0/tuff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b98306989a2edf4dd63e204f014780ca3517b58abb3111b8890ac0ee48f5ae2"
    else
      url "https://github.com/kannandreams/tuff/releases/download/v0.19.0/tuff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "318c9fedccc30b416d74ad00ae8f5f9d89e37dcf76e66fd357bf0a1962eead87"
    end
  end

  def install
    bin.install "tuff"
  end

  test do
    system "#{bin}/tuff", "--version"
  end
end
