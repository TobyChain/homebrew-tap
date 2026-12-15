cask "noteone" do
  version "0.3.1"
  sha256 "19ee7b8e574287dcb39fcce5e63cbf0ff65d056aa016f0707f2106223522b8e6"

  url "https://github.com/TobyChain/noteone/releases/download/v#{version}/NoteOne.dmg"
  name "NoteOne"
  desc "本机优先的开源顺手记工具"
  homepage "https://github.com/TobyChain/noteone"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "NoteOne.app"

  zap trash: "~/Library/Application Support/NoteOne"
end
