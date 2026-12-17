class Timbre < Formula
  desc "Post-quantum personal music server"
  homepage "https://timbre.page"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.6/timbre-v0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "a25bf6bbc9c9bd74794dc406344a19c7a471b7c4ba2ae7d0f5de766d685d51d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.6/timbre-v0.1.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "38bc4cf7f65a729190f4108ba0fea5a308d31a366a275659a7fd05404f51f2e5"
    end
    on_intel do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.6/timbre-v0.1.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06e802907b3b8c7b5e93fe7fa94c585e3e4129d0ecd013fc46e8d229ee062bb2"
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
