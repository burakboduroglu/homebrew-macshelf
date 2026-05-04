cask "macshelf" do
  version "0.1.0"
  sha256 "69e4d1091daa6c1f03d846bd51e69f6b0b78a1548af0438f97098b3b2a434c85"

  url "https://github.com/burakboduroglu/macshelf/releases/download/v#{version}/MacShelf-#{version}.dmg"
  name "MacShelf"
  desc "Clipboard shelf for text and images"
  homepage "https://github.com/burakboduroglu/macshelf"

  depends_on macos: ">= :sonoma"

  app "MacShelf.app"

  zap trash: [
    "~/Library/Application Support/com.macshelf.app",
    "~/Library/Preferences/com.macshelf.app.plist",
  ]
end
