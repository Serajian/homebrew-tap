cask "khana" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "e68651ffd8d2cb71bbdd96dd233312798567b5a9483305a730d003ae5d319756",
         intel: "46964b4e3b27e3cd5e7617b688e4bc8467153c0342b45206cd51e8cc164a15b9"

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
