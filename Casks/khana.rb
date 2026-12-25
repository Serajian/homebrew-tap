cask "khana" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.2"
  sha256 arm:   "6ff468b305bf8312154139f57548eb357d0dac23284c020526f9399a5ee67af3",
         intel: "bc4d1f7c048344cfdf2d9bc3c5598ab1ab1a5aac9336fc24da46f687804d2220"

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
