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
