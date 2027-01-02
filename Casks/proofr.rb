cask "proofr" do
  version "1.0.5"
  sha256 "d03a12e164f542f4213be6fc3445410cf1f121c96166d0462c2e77df9898293d"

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
