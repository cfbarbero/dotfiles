#!/bin/sh
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Check for Homebrew and install if we don't have it
if test ! $(which brew); then
  /usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"
fi

# Update Homebrew recipes
brew update

# Homebrew ignores formulae from third-party taps until they are trusted
brew trust --formula \
  aws/tap/copilot-cli \
  datadog-labs/pack/pup \
  denisidoro/tools/navi \
  infisical/get-cli/infisical \
  mike-engel/jwt-cli/jwt-cli \
  kandji-inc/iructl/iructl

# Install all our dependencies with bundle (See Brewfile)
brew bundle --file="$DIR/Brewfile" --verbose
