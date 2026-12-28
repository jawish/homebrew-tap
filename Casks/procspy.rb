# Rendered by `cargo xtask release cask`. Do not edit the tap's copy by hand:
# change this template, or the release data it reads from releases.json.
cask "procspy" do
  version "1.1.2"
  sha256 "89ede1e515082f31fa660217065f9e8b58e7484c66253e7e2fbdde219808d680"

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
