cask "repeat-and-crop" do
  version "1.0.2"
  sha256 "b0b0066729cc81d029b697db330bca5281907a1d62d71f5df8ac1bdf2efd528c"

  url "https://github.com/tombigel/RepeatAndCrop/releases/download/v#{version}/RepeatAndCrop-#{version}-homebrew.zip"
  name "Repeat & Crop"
  desc "Fill a sheet with artwork, add bleed and crop marks, export a print-ready PDF"
  homepage "https://github.com/tombigel/RepeatAndCrop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "RepeatAndCrop.app"
  binary "#{appdir}/RepeatAndCrop.app/Contents/MacOS/RepeatAndCrop", target: "repeatcrop"
  binary "#{appdir}/RepeatAndCrop.app/Contents/MacOS/RepeatAndCrop", target: "rnc"

  uninstall quit: "com.tombigel.RepeatAndCrop"

  zap trash: [
    "~/Library/Application Support/RepeatAndCrop",
    "~/Library/Caches/com.tombigel.RepeatAndCrop",
    "~/Library/Preferences/com.tombigel.RepeatAndCrop.plist",
    "~/Library/Saved Application State/com.tombigel.RepeatAndCrop.savedState",
  ]

  caveats <<~EOS
    To let AI agents such as Claude Code and Codex use the repeatcrop command, add its skill:
      repeatcrop skill install
    More: https://crop.tombigel.com/docs.html#agents
  EOS
end
