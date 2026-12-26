cask "khana" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.3"
  sha256 arm:   "ca06d96991533cae40c569e36040d6bc402107ed27c7d1952675fd2644108513",
         intel: "4b00f86a32c4c2397f163131ec7441b54acb7a529375f60402e0dfd44e0fb8a8"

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
