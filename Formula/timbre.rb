class Timbre < Formula
  desc "Post-quantum personal music server"
  homepage "https://timbre.page"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.2/timbre-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "82570417b381fca478850ce550a77101e9efc2b72f6b6ef6be81b996ac164868"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.2/timbre-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f6280f6ffe70d2dc8f97ec9f2eefe581fd3cb96addb947335206943e745bf72"
    end
    on_intel do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.2/timbre-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8679310d3c634796633d8ef4704bc9c1d1764baf7ce396530b59181761be49c"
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
