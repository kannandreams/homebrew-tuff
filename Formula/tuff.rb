class Tuff < Formula
  desc "Manage and govern agent capabilities"
  homepage "https://github.com/kannandreams/tuff"
  license "MIT"
  version "0.18.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/kannandreams/tuff/releases/download/v0.18.0/tuff-aarch64-apple-darwin.tar.gz"
      sha256 "3f6f126656fee7803b6c42a81a3cffb26221ab962f728add81107c4e94af8be6"
    else
      url "https://github.com/kannandreams/tuff/releases/download/v0.18.0/tuff-x86_64-apple-darwin.tar.gz"
      sha256 "973a4db67b87cb98e103ce6592f8401b3f5d48a111926060fa28eedb70ee5b3c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/kannandreams/tuff/releases/download/v0.18.0/tuff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7f1f4687122c829933ff3959ac9fdaf9a45bb6fd9680e784e03483813ce367d3"
    else
      url "https://github.com/kannandreams/tuff/releases/download/v0.18.0/tuff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5de41d05f6cf29a812d3eca5685b6d07391b128064e8d019dffefca2bf723b07"
    end
  end

  def install
    bin.install "tuff"
  end

  test do
    system "#{bin}/tuff", "--version"
  end
end
