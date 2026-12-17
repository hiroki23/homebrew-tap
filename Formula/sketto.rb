class Sketto < Formula
  desc "Capture and annotate screenshots, images and PDFs on macOS"
  homepage "https://github.com/hiroki23/Sketto"
  url "https://github.com/hiroki23/Sketto/releases/download/v0.1.1/Sketto-0.1.1.tar.gz"
  sha256 "be2555037118ef3b34e15e1e0e151c320f70775aea69ae6fc79f76c706e08125"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    system "make", "app", "SWIFT_BUILD_FLAGS=#{std_swift_args.join(" ")}"
    libexec.install "build/Sketto.app"

    (bin/"sketto").write <<~SH
      #!/bin/sh
      app="#{opt_libexec}/Sketto.app"
      if [ "$#" -eq 1 ] && [ "$1" = "--version" ]; then
        exec /usr/bin/plutil -extract CFBundleShortVersionString raw -o - "$app/Contents/Info.plist"
      fi
      if [ "$#" -eq 0 ]; then
        exec /usr/bin/open "$app"
      fi
      exec /usr/bin/open -a "$app" -- "$@"
    SH
  end

  def caveats
    <<~EOS
      Run sketto to launch the editor or sketto <file> to open an image or PDF.
      For a Finder shortcut, run this once if /Applications/Sketto.app is unused:
        ln -s "#{opt_libexec}/Sketto.app" /Applications/Sketto.app
      The link follows formula upgrades. Remove it when uninstalling the formula.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/sketto --version").strip
    assert_path_exists libexec/"Sketto.app/Contents/MacOS/Sketto"
    system "/usr/bin/codesign", "--verify", "--strict", libexec/"Sketto.app"
  end
end
