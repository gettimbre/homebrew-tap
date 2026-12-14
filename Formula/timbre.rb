class Timbre < Formula
  desc "Post-quantum personal music server"
  homepage "https://timbre.page"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.4/timbre-v0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "7caa01c5a6c0183f938e1b91b8f45139f67ff76729952262b7e3389b12f4e6ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.4/timbre-v0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6850c371efc93001d0e664fc6d298db3e64663e3812d57c953b9380a3d82733b"
    end
    on_intel do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.4/timbre-v0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "537d2f71c1043309d55dcda4798ad33a144f122ca1192b0fa6df141a80f1399a"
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
