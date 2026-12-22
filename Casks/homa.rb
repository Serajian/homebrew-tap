cask "homa" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.3.1"
  sha256 arm:          "d929087f63d533952a69fc7ba30251ff2dc3287bf267fb917026ae2288d57a66",
         intel:        "9a8d46c25272b7bb7ad9c4003a93ce5f700d82d2137e269b8cc28d957c5d7ddb",
         arm64_linux:  "e3ae73a0c7f344bd8d3f3bdf9912cd0222d04f5ec0e6359e43ad2fe5a36242a3",
         x86_64_linux: "08a037688dd488ca6715154c6aee93eec1ce43a88422ccbaef88cb9b71b4a43d"

  url "https://github.com/Serajian/homa/releases/download/v#{version}/homa_#{version}_#{os}_#{arch}.tar.gz"
  name "homa"
  desc "Peer-to-peer terminal chat with file transfer"
  homepage "https://github.com/Serajian/homa"

  binary "homa"

  # The program has no signature from Apple, so macOS would stop it the first time.
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/homa"]
    end
  end
end
