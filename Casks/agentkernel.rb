cask "agentkernel" do
  version "0.21.6"

  on_arm do
    sha256 "d68f74aee9cd9b5e5ce3daac0a07e11db38736c5da7565fdf91888ec4b9b31b2"
    url "https://github.com/thrashr888/agentkernel/releases/download/v#{version}/AgentKernel_#{version}_aarch64-arm64.dmg"
  end
  on_intel do
    sha256 "e302f6369f386d6f3f1244ad302b0f68d255ad2b61a2f9769cd2cbb8a3779a47"
    url "https://github.com/thrashr888/agentkernel/releases/download/v#{version}/AgentKernel_#{version}_x64-x64.dmg"
  end

  name "AgentKernel"
  desc "Desktop app for managing AI coding agent sandboxes"
  homepage "https://thrashr888.github.io/agentkernel/"

  depends_on macos: :ventura

  app "AgentKernel.app"

  zap trash: [
    "~/Library/Application Support/com.agentkernel.desktop",
    "~/Library/Caches/com.agentkernel.desktop",
  ]
end
