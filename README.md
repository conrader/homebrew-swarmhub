# homebrew-swarmhub

Personal Homebrew tap for [SwarmHub](https://github.com/conrader/swarmhub) —
the free, MIT-licensed Mac chat app for your team of AI coding agents.

**[Star SwarmHub on GitHub ★](https://github.com/conrader/swarmhub)** if it
earns a place in your Dock. Stars help more Mac users discover the app.

```sh
brew install --cask conrader/swarmhub/swarmhub
```

The fully qualified command adds the tap automatically and installs only the
named cask. To tap first and install by short name, trust the cask in between
(Homebrew 6 and later refuse short names from a tap you have not trusted):

```sh
brew tap conrader/swarmhub
brew trust --cask conrader/swarmhub/swarmhub
brew install --cask swarmhub
```

Each cask revision installs a specific notarized release with a verified
checksum. SwarmHub also updates itself in place via Sparkle, so Homebrew
upgrades aren't required day to day. To upgrade through Homebrew instead:

```sh
brew update
brew upgrade --cask --greedy swarmhub
```

`brew uninstall --cask swarmhub` removes the app and keeps your chats and
settings. Adding `--zap` also moves the app's caches, preferences and
backups to the Trash, but even `--zap` preserves your workspace data:
conversations, bots, attachments, the workspace access key and the
"This Mac" background service all stay. To retire that service, run
`~/.local/bin/swarmhub-herdr service remove`; it removes the service and its
key and keeps your conversations and bot files.

See [swarmhub.org](https://swarmhub.org) and the
[main repository](https://github.com/conrader/swarmhub) for everything else.
