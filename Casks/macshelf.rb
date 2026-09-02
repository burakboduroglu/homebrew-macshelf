cask "macshelf" do
  version "0.2.0"
  sha256 "55298707cfce233a42546ca23f2cc12b8966d7602e633c57b70cd4e8d850a0ef"

  url "https://github.com/burakboduroglu/macshelf/releases/download/v#{version}/MacShelf-#{version}.dmg"
  name "MacShelf"
  desc "Clipboard shelf for text and images"
  homepage "https://github.com/burakboduroglu/macshelf"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "MacShelf.app"

  zap trash: [
    "~/Library/Application Support/MacShelf",
    "~/Library/Caches/com.macshelf.app",
    "~/Library/Preferences/com.macshelf.app.plist",
  ]
end
