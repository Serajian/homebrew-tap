cask "kandoo" do
  version "1.0.3"
  sha256 "8f587bd0a7cea9e49bda86976e4ccd9181926ec115462ecd4e69571f89db1c97"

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
