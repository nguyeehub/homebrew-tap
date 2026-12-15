cask "notch-drawer" do
  version "0.1.3"
  sha256 "da598623990696c05fb21d5411c429117ad2669b5a1a683b27eb741a00345a1b"

  url "https://github.com/nguyeehub/notch-drawer/archive/refs/tags/v#{version}.tar.gz"
  name "Notch Drawer"
  desc "Open hidden menu bar apps from the MacBook notch or a menu bar button"
  homepage "https://github.com/nguyeehub/notch-drawer/"

  depends_on macos: :sonoma

  preflight do
    Dir.mktmpdir("notch-drawer-swift") do |cache|
      system_command "/bin/bash",
                     args: [staged_path/"notch-drawer-#{version}/build.sh"],
                     env:  { "SIGN_IDENTITY" => "-", "SWIFT_MODULE_CACHE_PATH" => cache }
    end
  end

  app "notch-drawer-#{version}/build/Notch Drawer.app"

  caveats <<~EOS
    Open Notch Drawer from Applications and enable Accessibility when prompted.
    Open at Login is enabled by default. Right-click Refresh to change it.
  EOS
end
