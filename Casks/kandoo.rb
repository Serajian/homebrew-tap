cask "kandoo" do
  version "1.0.13"
  sha256 "b1cc4a2104b705143924b5f2741840d5c16c5337cf0625898267168e37b067ce"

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
