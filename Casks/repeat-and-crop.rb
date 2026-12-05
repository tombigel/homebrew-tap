cask "repeat-and-crop" do
  version "1.0.0"
  sha256 "cf66030d5726c1bad481f268331b526a1e8b844537cc2e0614c7f5937cc7d938"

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
    More: https://tombigel.github.io/RepeatAndCrop/docs.html#agents
  EOS
end
