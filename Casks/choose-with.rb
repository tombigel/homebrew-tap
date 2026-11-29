cask "choose-with" do
  version "1.2.0"
  sha256 "b1070ec8cb860c2f9e6137445174082eebb50d2d39b80491e5bf0915b2dd6b08"

  url "https://github.com/tombigel/ChooseWith/releases/download/v#{version}/ChooseWith-#{version}-homebrew.zip"
  name "Choose With"
  desc "Choose which app opens a file, every time you open it"
  homepage "https://github.com/tombigel/ChooseWith"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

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
