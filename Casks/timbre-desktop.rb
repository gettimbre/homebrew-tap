cask "timbre-desktop" do
  version "0.1.4"
  sha256 "7f0c8ea18a64c75583c0a1e29d973409af79c74b66fb8ee06d4616ec76782e6a"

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
