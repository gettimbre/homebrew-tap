class Timbre < Formula
  desc "Post-quantum personal music server"
  homepage "https://timbre.page"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.5/timbre-v0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "df33dc57cf9ab88c54af024b443a9d72274aa0739b3de8bd23c349aca96eb7d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.5/timbre-v0.1.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "68b8e707e146ecabe924cb274116568eddafb048bb3acc46680e0f4df93a88b5"
    end
    on_intel do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.5/timbre-v0.1.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cb6b66e9bfb54b5544abf96f9d86eb087be6ba80949f9524ad239005c7b94428"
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
