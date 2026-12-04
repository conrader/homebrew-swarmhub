cask "swarmhub" do
  version "0.8.155,189,6d6b114a4657"
  sha256 "b5897911a1c0fc982cfcb85b64e6f6ca5c4b9ce0282523c5a982534b6001458f"

  url "https://github.com/conrader/swarmhub/releases/download/v#{version.csv.first}/SwarmHub-#{version.csv.first}-#{version.csv.second}-#{version.csv.third}-x86_64-arm64.dmg"
  name "SwarmHub"
  desc "Chat app for running a team of AI coding agents"
  homepage "https://swarmhub.org/"

  livecheck do
    url "https://github.com/conrader/swarmhub/releases/latest/download/appcast.xml"
    strategy :sparkle do |item|
      commit = item.url[/-(\h{12})-x86_64-arm64\.zip/i, 1]
      next if commit.blank?

      "#{item.short_version},#{item.version},#{commit}"
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "SwarmHub.app"

  uninstall quit: "com.konrad.agentapp"

  zap trash: [
    "~/Library/Application Support/SwarmHub-App-Backups",
    "~/Library/Caches/com.konrad.agentapp",
    "~/Library/HTTPStorages/com.konrad.agentapp",
    "~/Library/Preferences/com.konrad.agentapp.plist",
    "~/Library/Saved Application State/com.konrad.agentapp.savedState",
  ]

  caveats <<~EOS
    If you set up "This Mac" as a workspace server, its background service
    and your conversations, bots and attachments are kept, even with --zap.
    To stop and remove the service (conversations and bot files stay), run:
      ~/.local/bin/swarmhub-herdr service remove
  EOS
end
