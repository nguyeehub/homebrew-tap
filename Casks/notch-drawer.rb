cask "notch-drawer" do
  version "0.1.2"
  sha256 "98c3c77f257d41dfb0d021c01e3d5893803b82f83cf86ceb818ceceba3abf381"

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
  EOS
end
