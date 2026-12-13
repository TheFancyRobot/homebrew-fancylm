# FancyLM for Homebrew

Install [FancyLM](https://github.com/TheFancyRobot/FancyLM) from the latest
source on `main` with Go and Node.js as build dependencies.

```sh
brew tap thefancyrobot/fancylm
brew install --HEAD --formula thefancyrobot/fancylm/fancylm
fancylm -version
```

## Release builds

After the first [FancyLM release](https://github.com/TheFancyRobot/FancyLM/releases),
the tap imports its generated cask and archive checksums every six hours.
Maintainers can also run the Sync FancyLM cask workflow manually.
Use the cask for a prebuilt binary. Uninstall the source formula first if it is
already installed, since both provide the same executable.

```sh
brew install --cask thefancyrobot/fancylm/fancylm
```

FancyLM runs the router and dashboard. Supply your own inference engine.
See the [setup instructions](https://github.com/TheFancyRobot/FancyLM#readme)
for configuring models and GPU placement.
