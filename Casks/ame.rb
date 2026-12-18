cask "ame" do
  arch arm: "arm64"

  version "1.0.0"
  sha256 "9e68c6a81cc11c53186871fd8dfc43c08e687f81dfeb2884c73de6e7f8566af5"

  url "https://github.com/amesh-dev/A.ME/releases/download/v#{version}/A.ME-#{version}-#{arch}.dmg",
      verified: "github.com/amesh-dev/A.ME/"
  name "A.ME"
  desc "Local-first multi-machine AI coding agent control plane for Claude Code, Codex & Antigravity"
  homepage "https://amesh.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "A.ME.app"

  zap trash: [
    "~/Library/Application Support/@agentmesh",
    "~/Library/Logs/A.ME",
    "~/Library/Preferences/dev.agentmesh.desktop.plist",
    "~/Library/Saved Application State/dev.agentmesh.desktop.savedState",
  ]

  caveats <<~EOS
    Until Apple Developer ID notarization is enabled, install with:
      brew install --cask --no-quarantine amesh-dev/tap/ame

    Or if macOS Gatekeeper flags first launch:
      xattr -dr com.apple.quarantine /Applications/A.ME.app

    Quickstart & agent-first migration protocol:
      https://amesh.dev/guide
  EOS
end
