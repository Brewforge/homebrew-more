cask "rex-app@preview" do
  version "1.0.1,2420"
  sha256 "eef5b809ad5660164842ffd44dbd396d1915a73ba6adb14b37faa5a15ce068cb"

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
  # 与官方 tap 的 `rex-app` / `rex-app@snapshot` 装的是同一个 Rex.app（同 bundle id），
  # 官方 `rex-app` 只声明了与 `@snapshot` 冲突，这边补上与它们的互斥。
  conflicts_with cask: "rex-app"
  conflicts_with cask: "rex-app@snapshot"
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
