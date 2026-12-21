cask "sketto-app" do
  version "0.2.0"
  sha256 "56cc0d5faf9d5eb0ed2072b07b59064f07a31577606915626576f7581a233505"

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
