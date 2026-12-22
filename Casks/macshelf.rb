cask "macshelf" do
  version "0.3.0"
  sha256 "8dce072377d6f3b0a67994b70fe702d76f8ee4db7aea62ee10ce107daf06b1d7"

  url "https://github.com/burakboduroglu/macshelf/releases/download/v#{version}/MacShelf-#{version}.dmg"
  name "MacShelf"
  desc "Clipboard shelf for text and images"
  homepage "https://github.com/burakboduroglu/macshelf"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MacShelf.app"

  caveats <<~EOS
    MacShelf is ad-hoc signed, not notarized, so Gatekeeper refuses the first
    launch: "Apple could not verify MacShelf is free of malware". It quits
    silently, without a crash log. Clear the quarantine flag to run it:

      xattr -dr com.apple.quarantine /Applications/MacShelf.app

    macOS 26 tightened Gatekeeper and that is no longer enough on every
    machine. If it still will not open, quit it and re-sign it locally:

      xattr -cr /Applications/MacShelf.app
      codesign --force --deep --sign - /Applications/MacShelf.app

    Homebrew removed --no-quarantine and shipped no replacement, so none of
    this can be folded into the install. Notarizing needs a paid Apple
    Developer Program membership this project does not have. If you would
    rather not trust an unsigned binary, build it from source instead:
    https://github.com/burakboduroglu/macshelf#build
  EOS

  zap trash: [
    "~/Library/Application Support/MacShelf",
    "~/Library/Caches/com.macshelf.app",
    "~/Library/Preferences/com.macshelf.app.plist",
  ]
end
