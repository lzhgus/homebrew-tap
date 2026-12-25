cask "agent-kanban" do
  version "0.1.5"
  sha256 "b24aec19f11430cc60ea0325a47c9156473221e1442b8770ecc2a10226e0e35e"

  url "https://dl.lzhgus.com/agent-kanban/v#{version}/agent-kanban-#{version}.dmg?src=brew"
  name "Agent Kanban"
  desc "Kanban board for coding agents, each task on its own git branch"
  homepage "https://agent-kanban.lzhgus.com/"

  livecheck do
    url "https://github.com/lzhgus/agent-kanban/releases"
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Agent Kanban.app"

  uninstall quit: "io.github.lzhgus.agent-kanban"
end
