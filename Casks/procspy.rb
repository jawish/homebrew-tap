cask "procspy" do
  version "1.0.0"
  sha256 "2ee127bbe470f656761086c71ffc777e6c988fab28683d93569ee8c58cdbfeb9"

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
