class Timbre < Formula
  desc "Post-quantum personal music server"
  homepage "https://timbre.page"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.8/timbre-v0.1.8-aarch64-apple-darwin.tar.gz"
      sha256 "02d6ef9451722a8161a3bdcfd52de3345208f4fd734d2811e26fa711d7acc101"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.8/timbre-v0.1.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92793a9edcf9aa63a020b4180e17a24b7f331c85ee4a77e1ea5f357c576a95cf"
    end
    on_intel do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.8/timbre-v0.1.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff754498607a9291accf59c9222957f6d22addf744507914ae1efbb072135596"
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
