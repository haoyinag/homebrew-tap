cask "agent-quota" do
  version "0.6.5"
  sha256 "0523d9fb9021a4e83efcd73f63c260533a0879b2fea0fac1954ba34af7547b39"

  url "https://github.com/haoyinag/AgentQuota/releases/download/v#{version}/AgentQuota-macos-universal.dmg",
      verified: "github.com/haoyinag/AgentQuota/"
  name "Agent Quota"
  desc "Lightweight native multi-AI Coding Agent quota and balance monitor"
  homepage "https://haoyinag.github.io/AgentQuota/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "AgentQuota.app"

  zap trash: [
    "~/Library/Application Support/agent-quota",
    "~/Library/LaunchAgents/com.agent-quota.plist",
  ]

  caveats <<~EOS
    AgentQuota.app is ad-hoc signed without an Apple Developer notarization certificate.
    If macOS Gatekeeper blocks the first launch, run:
      xattr -cr /Applications/AgentQuota.app && open /Applications/AgentQuota.app
  EOS
end
