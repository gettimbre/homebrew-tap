cask "timbre-desktop" do
  version "0.1.7"
  sha256 "aa9c11d260060683f2363a82c3d3d97f63b9043ba2e7ce4af7687a2159e41d13"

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
