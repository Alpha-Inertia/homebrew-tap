cask "sup" do
  version "0.1.5"
  sha256 "add03e181613214719800546809168f09c040063dcbc3553308c602d0675fb76"

  url "https://usesup.dev/releases/v#{version}/sup-v#{version}-macos-universal.zip"
  name "Sup"
  desc "AI-powered terminal automator"
  homepage "https://usesup.dev/"

  livecheck do
    url "https://usesup.dev/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  binary "sup"

  zap trash: [
    "~/.sup",
    "~/Library/LaunchAgents/dev.usesup.task.*.plist",
  ]
end
