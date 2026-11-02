cask "oneclient" do
  version "2.9.0"

  on_arm do
    url "https://github.com/Polyfrost/OneLauncher/releases/download/oneclient-2.9.0/OneClient_2.9.0_aarch64.dmg"
    sha256 :no_check
  end

  on_intel do
    url "https://github.com/Polyfrost/OneLauncher/releases/download/oneclient-2.9.0/OneClient_2.9.0_x64.dmg"
    sha256 :no_check
  end

  name "OneClient"
  desc "Minecraft launcher and client"
  homepage "https://polyfrost.org/projects/oneclient"

  app "OneClient.app"
end
