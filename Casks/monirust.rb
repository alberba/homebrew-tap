# Template for Casks/monirust.rb in alberba/homebrew-tap. The release workflow
# fills in the version and checksum below and pushes the result to the tap.
# Edit this file, not the copy in the tap.
cask "monirust" do
  version "0.2.0"
  sha256 "814d77e9860931a35ce2de89a49f27f18389ada7c0550f5e79b5e9d6f1a55d5b"

  url "https://github.com/alberba/monirust/releases/download/v#{version}/monirust.zip"
  name "monirust"
  desc "Activity monitor that groups processes by application"
  homepage "https://github.com/alberba/monirust"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "monirust.app"
  # CLI inside the app bundle.
  binary "#{appdir}/monirust.app/Contents/MacOS/monirust-cli"

  # The app has an ad hoc signature, not a Developer ID, so Gatekeeper would
  # refuse to open it while it carries the quarantine Homebrew puts on every
  # download. A declared step, unlike a postflight block, is not deprecated.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/monirust.app"]
  end

  zap trash: "~/Library/Preferences/io.github.alberba.monirust.plist"
end
