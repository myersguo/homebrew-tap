class Typo < Formula
  desc "Local Markdown editor with live preview"
  homepage "https://github.com/myersguo/typo"
  url "https://github.com/myersguo/typo/releases/download/v0.3.10/typo-0.3.10-source.tar.gz"
  sha256 "c71ac29af6c3e22b16b30291727316cec888c83d8f194f1e734eee3af2c05c12"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :ventura
  depends_on "node@24" => :build
  depends_on "rust" => :build

  def fetch
    system "npm", "ci", "--ignore-scripts", "--no-audit", "--no-fund"
    system "cargo", "fetch", *std_cargo_fetch_args, "--manifest-path", "src-tauri/Cargo.toml"
  end

  def install
    ENV["CARGO_TARGET_DIR"] = buildpath/"target"
    ENV["CARGO_NET_OFFLINE"] = "true"
    ENV["NPM_CONFIG_OFFLINE"] = "true"
    ENV["APPLE_SIGNING_IDENTITY"] = "-"
    %w[
      APPLE_CERTIFICATE APPLE_CERTIFICATE_PASSWORD APPLE_ID APPLE_PASSWORD APPLE_TEAM_ID
      APPLE_API_KEY APPLE_API_ISSUER APPLE_API_KEY_PATH
    ].each { |key| ENV.delete(key) }

    system "npm", "run", "tauri", "--", "build", "--ci", "--target", "aarch64-apple-darwin", "--bundles", "app",
           "--", "--locked", "--offline"
    app = buildpath/"target/aarch64-apple-darwin/release/bundle/macos/typo.app"
    system "codesign", "--verify", "--deep", "--strict", app
    libexec.install app

    bin.mkpath
    (bin/"typo").write <<~SH
      #!/bin/sh
      if [ "$#" -eq 1 ] && [ "$1" = "--version" ]; then
        echo "typo #{version}"
        exit 0
      fi
      exec /usr/bin/open -a "#{opt_libexec}/typo.app" -- "$@"
    SH
    (bin/"typo").chmod(0o755)
  end

  test do
    assert_equal "typo #{version}", shell_output("#{bin}/typo --version").strip
    app = libexec/"typo.app"
    assert_path_exists app/"Contents/Resources/LICENSE"
    assert_path_exists app/"Contents/Resources/THIRD_PARTY_NOTICES.txt"
    system "codesign", "--verify", "--deep", "--strict", app
  end
end
