cask "timbre-desktop" do
  version "0.1.5"
  sha256 "d4c0f1e489459533979dbe6d3e3489ebb65e3584f4e60df12ba4a438f07e634d"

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
