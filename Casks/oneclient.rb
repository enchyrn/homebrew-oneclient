cask "oneclient" do
  arch arm: "aarch64", intel: "x64"

  version "2.13.0"
  sha256 arm:   "6d67998c6517e88e3ccb4a3bf85dc540659aea1f37b3b39322fd180f9d3648a7",
         intel: "97ea47fd0096dee60657fba78732e071d6d0837fce59957b56a1a42afadbd013"

  url "https://github.com/Polyfrost/OneLauncher/releases/download/oneclient-#{version}/OneClient_#{version}_#{arch}.dmg"
  name "OneClient"
  desc "Minecraft launcher and client"
  homepage "https://polyfrost.org/projects/oneclient"

  livecheck do
    url :url
    regex(/^oneclient[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on :macos

  app "OneClient.app"

  zap trash: [
        "~/Library/Application Support/Polyfrost/OneClient",
        "~/Library/Preferences/org.polyfrost.OneClient.plist",
      ],
      rmdir: "~/Library/Application Support/Polyfrost"
end
