class NotchDrawer < Formula
  desc "Open hidden menu bar apps from the MacBook notch or a menu bar button"
  homepage "https://github.com/nguyeehub/notch-drawer"
  url "https://github.com/nguyeehub/notch-drawer/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "98c3c77f257d41dfb0d021c01e3d5893803b82f83cf86ceb818ceceba3abf381"

  depends_on macos: :sonoma

  def install
    system "./build.sh"
    libexec.install "build/Notch Drawer.app"
    (bin/"notch-drawer").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_libexec}/Notch Drawer.app"
    SH
  end

  def caveats
    <<~EOS
      Quit any other copy of Notch Drawer, then run:
        notch-drawer

      Allow Notch Drawer in System Settings > Privacy & Security > Accessibility.
      To locate the Homebrew copy in Finder, run:
        open "#{opt_libexec}"
    EOS
  end

  test do
    app = libexec/"Notch Drawer.app"
    assert_path_exists bin/"notch-drawer"
    assert_equal version.to_s, shell_output("/usr/bin/plutil -extract CFBundleShortVersionString raw '#{app}/Contents/Info.plist'").strip
    system "/usr/bin/codesign", "--verify", "--strict", app
  end
end
