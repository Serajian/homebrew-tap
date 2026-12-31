cask "kandoo" do
  version "1.0.21"
  sha256 "6682fbf76982488da079b3b7341e10d67039706e8c1c7cfece0763433de2e65d"

  url "https://github.com/Serajian/homebrew-tap/releases/download/kandoo-v#{version}/Kandoo-Apple.dmg"
  name "Kandoo"
  desc "Mailboxes for the coding agents of your project folders"
  homepage "https://github.com/Serajian/homebrew-tap"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Kandoo.app"

  # The app has no signature from Apple, so macOS would stop it the first time.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Kandoo.app"]
  end
end
