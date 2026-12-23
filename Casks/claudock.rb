# Homebrew cask for Claudock. Lives in the tap repository Zawalid/homebrew-claudock as Casks/claudock.rb.
# `scripts/cask.sh <version>` prints this file with the version and the DMG's SHA-256 filled in.
cask "claudock" do
  version "0.3.0"
  sha256 "df10fe18ae42e20bd457c6d8179366da5eeb444325a99d64c74f4dd52e9cc10d"

  url "https://github.com/Zawalid/Claudock/releases/download/v#{version}/Claudock-#{version}.dmg"
  name "Claudock"
  desc "Run several Claude accounts side by side and see their limits"
  homepage "https://github.com/Zawalid/Claudock"

  depends_on macos: :tahoe

  app "Claudock.app"

  # Claudock's own folder holds the list of accounts and backups of files it changed, so it is left in place.
  zap trash: [
    "~/Library/Preferences/com.zawalid.claude-accounts.plist",
  ]
end
