cask "feishu-memo" do
  release = JSON.parse(File.read(File.expand_path("../feishu-memo.json", __dir__)))
  version release.fetch("version")
  sha256 release.fetch("sha256")

  url "https://github.com/Zikai311/homebrew-tap/releases/download/v#{version}/FeishuMemo.dmg"
  name "Feishu Memo"
  desc "Menu bar app that turns Feishu conversations into tasks"
  homepage "https://github.com/Zikai311/homebrew-tap"

  depends_on arch: :arm64 if release.fetch("architectures") == ["arm64"]
  depends_on macos: :sonoma

  app "FeishuMemo.app"

  caveats "Message capture requires Google Chrome."
end
