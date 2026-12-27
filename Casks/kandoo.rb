cask "kandoo" do
  version "1.0.1"
  sha256 "56ffc215952a6ae61e63ad6017d87be45a872e18651724d476de6fca7caa6d1c"

  url "https://github.com/Serajian/homebrew-tap/releases/download/kandoo-v#{version}/Kandoo.dmg"
  name "Kandoo"
  desc "Mailboxes for the coding agents of your project folders"
  homepage "https://github.com/Serajian/homebrew-tap"

  auto_updates true
  depends_on macos: :ventura

  app "Kandoo.app"

  # The app has no signature from Apple, so macOS would stop it the first time.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Kandoo.app"]
  end
end
