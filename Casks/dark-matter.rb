cask "dark-matter" do
  version "0.1.0"
  sha256 arm:   "f4e0770efb869b1ba93ed3effc3798f00b1ecc5682ba7b71176dbd435593ab87",
         intel: "cf3b7cde0f24c3ff2c70ff8e856ee687578fb1d4ce5a2def8e643c7071aa7e48"

  arch arm: "arm64", intel: "x64"

  url "https://github.com/startfromco/dark-matter/releases/download/v#{version}/dark-matter-#{version}-#{arch}.dmg"
  name "Dark Matter"
  desc "Manage Agent Skills and MCP servers from one central console"
  homepage "https://github.com/startfromco/dark-matter"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Dark Matter.app"

  # The app is not signed or notarised, so Gatekeeper would block it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Dark Matter.app"]
  end

  # The Library at ~/.dark-matter holds the user's own Skills, so zap leaves it.
  zap trash: [
    "~/Library/Application Support/@dark-matter",
    "~/Library/Caches/io.github.cypherkunp.darkmatter",
    "~/Library/Preferences/io.github.cypherkunp.darkmatter.plist",
    "~/Library/Saved Application State/io.github.cypherkunp.darkmatter.savedState",
  ]

  caveats <<~EOS
    Dark Matter #{version} is not signed or notarised. This cask removes the
    quarantine flag so macOS will open it. Your Library of Skills and MCP
    servers lives in ~/.dark-matter and is not removed by `brew uninstall --zap`.
  EOS
end
