cask "sup" do
  version "0.1.6"
  sha256 "2132db6c3a0b99431ffbff815ac7b7b75c0444d39fe24302e08b48c63b9a585e"

  url "https://api.usesup.dev/v1/downloads/file/releases/v#{version}/sup-v#{version}-macos-universal.zip"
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
