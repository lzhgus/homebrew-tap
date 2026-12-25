cask "agent-kanban" do
  version "0.1.6"
  sha256 "e55a3a3fa04a67e805242710ec0f27941d76291e97d15541e1753a2dd25b1bef"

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
