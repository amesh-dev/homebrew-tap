cask "ame" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "301467a991e4333eeb6a53b82f29815f3a0fecbfe17b06538804614484b3b5b1",
         intel: "7c22c0643fb1ff163036720e9e00f8c858231c213eb916bce0355481a649df33"

  url "https://github.com/amesh-dev/A.ME/releases/download/v#{version}/A.ME-#{version}-#{arch}.dmg",
      verified: "github.com/amesh-dev/A.ME/"
  name "A.ME"
  desc "Local-first multi-machine AI coding agent control plane for Claude Code, Codex & Antigravity"
  homepage "https://amesh.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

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
