cask "rex-app-preview" do
  version "1.0.1,2338"
  sha256 "406a35296148169e227a43eaa1b3a76f48c42e080442b0031433f7cfe1e0cb7a"

  url "https://blob.superlogical.com/public/rex-app/preview/Rex-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Rex"
  desc "Terminal with a built-in multiplexer, built on the libghostty core"
  homepage "https://www.superlogical.com/rex"

  livecheck do
    url "https://blob.superlogical.com/public/rex-app/preview/appcast.xml"
    strategy :sparkle do |items|
      items.map { |item| "#{item.short_version},#{item.bundle_version.version}" }
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Rex.app"

  zap trash: [
    "~/Library/Application Support/com.superlogical.rex",
    "~/Library/Caches/com.superlogical.rex",
    "~/Library/HTTPStorages/com.superlogical.rex",
    "~/Library/Preferences/com.superlogical.rex.plist",
    "~/Library/Saved Application State/com.superlogical.rex.savedState",
    "~/Library/WebKit/com.superlogical.rex",
  ]
end
