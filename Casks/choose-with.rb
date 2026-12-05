cask "choose-with" do
  version "1.3.1"
  sha256 "ed601e325b4e92e64ecbcc52940570c3467594d4669715a9a1f62babaffaa56b"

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
