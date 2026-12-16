cask "musica" do
  version "0.8.0"
  sha256 "6a0e178e0ae9920235118374408326cecf23ada4a392d0a04a92b366ab17e161"

  url "https://github.com/myersguo/musica/releases/download/v#{version}/Musica-#{version}-macos-arm64.zip"
  name "Musica"
  desc "Music player for local files, Subsonic, Navidrome, WebDAV and online music"
  homepage "https://github.com/myersguo/musica"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Musica.app"

  zap trash: [
    "~/Library/Caches/io.github.myersguo.musica",
    "~/Library/Preferences/io.github.myersguo.musica.plist",
    "~/Library/Saved Application State/io.github.myersguo.musica.savedState",
    "~/Library/WebKit/io.github.myersguo.musica",
  ]

  caveats <<~EOS
    Musica #{version} is ad-hoc signed and has not been notarized by Apple.
    Your music library and downloaded files are preserved on uninstall.
  EOS
end
