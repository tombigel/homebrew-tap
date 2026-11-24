cask "choose-with" do
  version "1.0.0"
  sha256 "bacc2abecbad75050bf9975e1ad38f17dedf8701393eed41b99f3b0442845073"

  url "https://github.com/tombigel/ChooseWith/releases/download/v#{version}/ChooseWith-#{version}.zip"
  name "Choose With"
  desc "Choose which app opens a file, every time you open it"
  homepage "https://github.com/tombigel/ChooseWith"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "ChooseWith.app"
  binary "#{appdir}/ChooseWith.app/Contents/MacOS/ChooseWith", target: "choosewith"

  uninstall quit: "com.tombigel.ChooseWith"

  zap trash: [
    "~/Library/Caches/com.tombigel.ChooseWith",
    "~/Library/HTTPStorages/com.tombigel.ChooseWith",
    "~/Library/Preferences/com.tombigel.ChooseWith.plist",
    "~/Library/Saved Application State/com.tombigel.ChooseWith.savedState",
  ]

  caveats <<~EOS
    Open Choose With to pick the file extensions it should handle, or run:
      choosewith --register md txt

    Before uninstalling, give your extensions back to their previous apps:
      choosewith --unregister-all
  EOS
end
