class Timbre < Formula
  desc "Post-quantum personal music server"
  homepage "https://timbre.page"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.1/timbre-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "3602850d5ddab0dfc1eb75b814796d6d147831475125d7cceff17ca4b4b7e760"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.1/timbre-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "18ef92f07982479a25de0abd082d202d788f236966a4d47630f25d6cdad72ba3"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "timbre"
  end

  test do
    system bin/"timbre", "--version"
  end
end
