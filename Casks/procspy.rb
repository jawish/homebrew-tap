# Rendered by `cargo xtask release cask`. Do not edit the tap's copy by hand:
# change this template, or the release data it reads from releases.json.
cask "procspy" do
  version "1.1.0"
  sha256 "664ca8bd093d96e5d21ea4b6e672864fa3fef2ccef613405b9a5433e67cf817e"

  url "https://procspy.app/dl/ProcSpy-#{version}.dmg"
  name "ProcSpy"
  desc "Process monitor that names every process and rewinds to earlier moments"
  homepage "https://procspy.app/"

  livecheck do
    url "https://procspy.app/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ProcSpy.app"

  zap trash: [
    "~/Library/Application Support/ProcSpy",
    "~/Library/Preferences/org.jawish.procspy.plist",
  ]
end
