cask "oav-gui" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:   "c73780efaea3142e4eead3b28f534c7b14e31d8a0f4974bed9cb5582dfd7ddd1",
         intel: "e7b893b975ba3ae0bf48897fd1c9f6b80a2ca0d784754110b90c8e100debc5a6"

  # version and sha256 values are updated automatically by .github/workflows/release.yml on each gui release.

  url "https://github.com/entur/openapi-validator/releases/download/gui-v#{version}/oav-gui-#{version}-#{arch}-apple-darwin.dmg"
  name "OpenAPI Validator"
  desc "Desktop GUI for linting, validating, and editing OpenAPI specs"
  homepage "https://github.com/entur/openapi-validator"

  depends_on :macos

  app "OpenAPI Validator.app"

  zap trash: [
    "~/Library/Application Support/org.entur.oav",
    "~/Library/Caches/org.entur.oav",
    "~/Library/Preferences/org.entur.oav.plist",
    "~/Library/Saved Application State/org.entur.oav.savedState",
    "~/Library/WebKit/org.entur.oav",
  ]

  caveats <<~EOS
    The app is not signed or notarized, so macOS quarantines it on first
    launch. Either install with:

      brew install --cask --no-quarantine oav-gui

    or right-click the app in Finder and choose Open the first time.
  EOS
end
