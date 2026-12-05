# Homebrew tap

Homebrew casks by [Tom Bigelajzen](https://tombigel.com).

## Choose With

**Don't just open with. Choose with.** Choose which app opens a file, every time you open it.

```bash
brew tap tombigel/tap
brew trust tombigel/tap        # Homebrew asks you to trust third-party taps once
brew install --cask choose-with
```

Update with `brew upgrade --cask choose-with`. Before uninstalling, run
`choosewith --unregister-all` to give your extensions back to their previous apps,
then `brew uninstall --cask choose-with` (add `--zap` to remove its settings too).

This installs the app and the `choosewith` command line. See the
[Choose With repo](https://github.com/tombigel/ChooseWith) for details.

## Repeat & Crop

**Fill a sheet with your artwork, add bleed and crop marks, export a print-ready PDF. Three clicks.**

```bash
brew tap tombigel/tap
brew trust tombigel/tap        # Homebrew asks you to trust third-party taps once
brew install --cask repeat-and-crop
```

Update with `brew upgrade --cask repeat-and-crop`. This installs the app and the
`repeatcrop` command line (also available as `rnc`). See the
[Repeat & Crop repo](https://github.com/tombigel/RepeatAndCrop) for details.
