cask "swarmhub" do
  version "0.8.264,296,09f96eb3f8b5"
  sha256 "f58c73b9f0ed7bedb5c971e3e45d0454c6f87b918f0ea096dfd9d6fb75b00fde"

  url "https://github.com/conrader/swarmhub/releases/download/v#{version.csv.first}/SwarmHub-#{version.csv.first}-#{version.csv.second}-#{version.csv.third}-x86_64-arm64.dmg"
  name "SwarmHub"
  desc "Chat app for running a team of AI coding agents"
  homepage "https://swarmhub.org/"

  livecheck do
    url "https://github.com/conrader/swarmhub/releases/download/updates/appcast.xml"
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
