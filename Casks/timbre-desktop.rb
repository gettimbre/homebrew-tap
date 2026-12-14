cask "timbre-desktop" do
  version "0.1.3"
  sha256 "9693dc7be21f1c83506b2b833a516759c6af4c406d57d0a0b3e921ac4eef0403"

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
