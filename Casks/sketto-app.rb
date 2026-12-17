cask "sketto-app" do
  version "0.1.3"
  sha256 "358232884c98a44e2f407354e5f8639e4b9a6da3fb940d8484c612674381fb74"

  url "https://github.com/hiroki23/Sketto/releases/download/v#{version}/Sketto-#{version}-arm64.dmg"
  name "Sketto"
  desc "Capture and annotate screenshots, images and PDFs"
  homepage "https://github.com/hiroki23/Sketto"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Sketto.app"
  command_wrapper "sketto", content: <<~SH
    #!/bin/sh
    app=#{Shellwords.escape("#{appdir}/Sketto.app")}
    if [ "$#" -eq 1 ] && [ "$1" = "--version" ]; then
      exec /usr/bin/plutil -extract CFBundleShortVersionString raw -o - "$app/Contents/Info.plist"
    fi
    if [ "$#" -eq 0 ]; then
      exec /usr/bin/open "$app"
    fi
    exec /usr/bin/open -a "$app" -- "$@"
  SH

  caveats <<~EOS
    Sketto is ad hoc signed and has not been notarized by Apple.
    macOS may block the first launch. See https://support.apple.com/102445
  EOS
end
