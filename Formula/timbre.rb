class Timbre < Formula
  desc "Post-quantum personal music server"
  homepage "https://timbre.page"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.7/timbre-v0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "4d2e444883ac54eabdbf2c52bf4c50dce99e22e589d14117f09a7ec143a7178a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.7/timbre-v0.1.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ad3489ca00fc82fab87ee6070789798819fe7ab29892ccc70555c025d2267f8"
    end
    on_intel do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.7/timbre-v0.1.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "357578bb64c3b0982113dd48710e0d6d989a8dc1ad21f0f334494ca38b745c96"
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
