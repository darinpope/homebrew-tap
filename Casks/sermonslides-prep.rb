cask "sermonslides-prep" do
  version "0.1.1"
  arch arm: "aarch64", intel: "de8a8ad55b38580bd99a3c9a2f14910f81c0e558610a0765f65cfe5c6f2fdb76"
  url "https://releases.sermonslides.io/prep/v#{version}/#{arch}-apple-darwin/release/bundle/dmg/SermonSlides%20Prep_#{version}_#{arch}.dmg"
  name "SermonSlides Prep"
  desc "Convert sermon notes into presentation-ready slides"
  homepage "https://sermonslides.io"
  sha256 arm:   "994c9870f6d4086e6c0ca1a2d70c56e71c16611c21383f1948769b5ef7719e9d",
         intel: "de8a8ad55b38580bd99a3c9a2f14910f81c0e558610a0765f65cfe5c6f2fdb76"
  livecheck do
    url "https://releases.sermonslides.io/prep/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end
  app "SermonSlides Prep.app"
  zap trash: [
    "~/Library/Application Support/io.sermonslides.prep",
    "~/Library/Caches/io.sermonslides.prep",
    "~/Library/Preferences/io.sermonslides.prep.plist",
  ]
end
