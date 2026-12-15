# Notch Drawer for Homebrew

Install [Notch Drawer](https://github.com/nguyeehub/notch-drawer) on macOS 14 or later with [Homebrew](https://brew.sh) and current Xcode Command Line Tools.

```sh
brew install nguyeehub/tap/notch-drawer
```

The formula checks the release source archive against its SHA-256 digest and builds the app locally with Swift. Homebrew manages its own copy outside Applications.

Quit any other copy, run `notch-drawer` and allow Accessibility when prompted. [Read the setup guide](https://github.com/nguyeehub/notch-drawer#install).

Quit the app before upgrading with `brew upgrade notch-drawer` or removing it with `brew uninstall notch-drawer`.

## Maintaining the formula

For each new release, update the tag and SHA-256 in `Formula/notch-drawer.rb`. Test a clean installation and run `brew test nguyeehub/tap/notch-drawer` to verify the installed version and signature.
