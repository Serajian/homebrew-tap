cask "khana" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "7a5d5bde3023ae445e07f44f6735c969b6130095e618284c4920b2100bca3fda",
         intel: "edb328a64ff90db41f6de0637e62f766e610ae5589b46b76d9799375feb3bdfa"

  url "https://github.com/Serajian/khana/releases/download/v#{version}/Khana-#{version}-macos-#{arch}.dmg"
  name "Khana"
  desc "Reviews the code that coding agents write"
  homepage "https://serajian.github.io/khana/"

  auto_updates true
  depends_on macos: :monterey

  app "Khana.app"

  # The app has no signature from Apple, so macOS would stop it the first time.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Khana.app"]
  end
end
