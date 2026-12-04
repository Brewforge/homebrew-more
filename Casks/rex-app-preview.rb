cask "rex-app-preview" do
  version "1.0.0,2275"
  sha256 "6c3919eec1b5cca825a98fcbbcc49369d9663ae091cf3ec81db4a14d40a46dbd"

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
