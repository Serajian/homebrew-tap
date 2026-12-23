cask "khana" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.1"
  sha256 arm:   "697eae0946ad1a1d41c696c70483dd42dac0856b3bbfd76c8429e05070430adc",
         intel: "5bbc3a175e5772183410bd1516e8acf86719b27cc6d027aed8e0804894172c56"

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
