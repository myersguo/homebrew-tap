cask "musica" do
  version "0.4.1"
  sha256 "c7964e287b1b475035f051a8fcb1aa92e7f201d83c389f65f0047323ea75ad78"

  url "https://github.com/myersguo/musica/releases/download/v#{version}/Musica-#{version}-macos-arm64.zip"
  name "Musica"
  desc "Music player for local files, NetEase Cloud Music, QQ Music and Qishui Music"
  homepage "https://github.com/myersguo/musica"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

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
