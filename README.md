# Homebrew tap for Pyralis

[Pyralis](https://github.com/WazzoMC/pyralis): pick a theme and your whole Mac follows.

## Install

    brew install --cask wazzomc/tap/pyralis

The first time, macOS stops Pyralis because it isn't notarized by Apple yet. Open it, click Done,
then go to System Settings › Privacy & Security and click Open Anyway. You only do this once per version.

## Update and uninstall

    brew upgrade --cask pyralis
    brew uninstall --cask pyralis          # keeps your settings
    brew uninstall --cask --zap pyralis    # also removes ~/.config/pyralis (never your wallpapers)

The cask in `Casks/` is updated automatically by each Pyralis release, so please don't edit it here;
change `packaging/homebrew/pyralis.rb` in the Pyralis repo instead.
