cask "kandoo" do
  arch arm: "Apple", intel: "Intel"

  version "1.0.7"
  sha256 arm:   "16f2b680c7fd5701027f7118304910d18df53c1e46fb3e5f70020151ab320bab",
         intel: "f14fc3dc3443209a36c681b69080829e711b3ae05224eef4725ef5a39e96bbdb"

  url "https://github.com/Serajian/homebrew-tap/releases/download/kandoo-v#{version}/Kandoo-#{arch}.dmg"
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
