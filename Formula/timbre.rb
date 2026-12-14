class Timbre < Formula
  desc "Post-quantum personal music server"
  homepage "https://timbre.page"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.3/timbre-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "b3664a4c4a9ac45f63e714c5ca169bd798c0dd653f63cf0da0b3143c17359778"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.3/timbre-v0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "245e9aa1d54d31cbe2a459c86d0f3f3aa3878acad8dbcdb87178ed2fee426463"
    end
    on_intel do
      url "https://github.com/gettimbre/timbre/releases/download/v0.1.3/timbre-v0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "956929cc3d4e8afc34bb7a51a3ee5cc33cb1e3ec6fa9e1f22a8e81e9ac3f7fd2"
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
