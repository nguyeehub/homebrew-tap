# Notch Drawer for Homebrew

Use [Homebrew](https://brew.sh) and current Xcode Command Line Tools on macOS 14 or later.

```sh
brew install --cask nguyeehub/tap/notch-drawer
```

The cask verifies the release archive’s SHA-256 checksum, builds locally with Swift and installs **Notch Drawer** in **Applications**. Open it in Finder or Spotlight and allow Accessibility when prompted.

Open Notch Drawer once from Applications after updating. It starts quietly when you sign in. Right-click **Refresh** or the smiling menu bar button to toggle [Open at Login](https://github.com/nguyeehub/notch-drawer#open-at-login).

Starting with v0.1.4, Notch Drawer checks GitHub daily. Click the download arrow in the drawer and choose **Update & Relaunch** to update using Homebrew. Right-click **Refresh** to check manually or disable automatic checks. [Update guide](https://github.com/nguyeehub/notch-drawer#updates).

For earlier cask installations, quit the app and run `brew update && brew upgrade --cask notch-drawer` once. To remove it, quit and run `brew uninstall --cask notch-drawer`.

## Switching from the original formula

Quit the app. If you previously installed with Homebrew without `--cask`, run `brew uninstall --formula notch-drawer` before the install command above. If you already have a manual copy in Applications, move it somewhere safe first. [Full setup guide](https://github.com/nguyeehub/notch-drawer#install).

The original Terminal launcher remains available through `brew install --formula nguyeehub/tap/notch-drawer`.

## Maintaining the tap

For each release, update the version and SHA-256 in both `Casks/notch-drawer.rb` and `Formula/notch-drawer.rb`. GitHub Actions checks both install methods on macOS.
