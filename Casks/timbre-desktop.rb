cask "timbre-desktop" do
  version "0.1.6"
  sha256 "c6ac8d170a87037a08bd0b8346e98ec989ba97406220bb611bc724d71f2a1639"

  url "https://github.com/gettimbre/timbre-client/releases/download/v#{version}/timbre-desktop-v#{version}-aarch64-apple-darwin.tar.gz"
  name "Timbre Desktop"
  desc "Desktop client for a Timbre music server"
  homepage "https://github.com/gettimbre/timbre-client"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64

  binary "timbre-desktop"

  caveats <<~EOS
    timbre-desktop is not notarized. If macOS refuses to start it, run:
      xattr -d com.apple.quarantine "$(brew --prefix)/bin/timbre-desktop"
  EOS
end
