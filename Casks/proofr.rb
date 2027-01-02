cask "proofr" do
  version "1.0.6"
  sha256 "8baa4b892d8e781326686d16ccd438388797d601bf43b304ef46e50df70fe74f"

  url "https://github.com/a1ex-var1amov/homebrew-proofr/releases/download/v#{version}/Proofr-#{version}.dmg"
  name "Proofr"
  desc "Offline grammar and spelling checker with rewriting and translation"
  homepage "https://github.com/a1ex-var1amov/homebrew-proofr"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Proofr.app"

  uninstall quit: "com.proofr.app"

  zap trash: [
    "~/Library/Application Support/Proofr",
    "~/Library/Caches/com.proofr.app",
    "~/Library/HTTPStorages/com.proofr.app",
    "~/Library/Preferences/com.proofr.app.plist",
    "~/Library/Saved Application State/com.proofr.app.savedState",
  ]

  caveats <<~EOS
    Proofr is not notarized by Apple, so macOS blocks its first launch.
    Open it once, then choose Open Anyway in
    System Settings > Privacy & Security.
  EOS
end
