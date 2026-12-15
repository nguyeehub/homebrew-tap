cask "notch-drawer" do
  version "0.1.5"
  sha256 "44d5ef05c3b6633c82da37aab80bfc203e21b52afa3229b7c5aa53af9497c395"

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
    Open at Login and daily update checks are on by default. Right-click Refresh to change them.
  EOS
end
