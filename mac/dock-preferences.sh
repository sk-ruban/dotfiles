#!/bin/zsh

# Adapted from jonwest/dotfiles
# ╔════════════════════╗
# ║    Set up Dock     ║
# ║    Preferences     ║
# ╚════════════════════╝                                             

echo -e "Setting Dock preferences...\n\n"

# System Preferences > Dock > Minimize windows using: Genie effect
echo "Minimize windows with 'genie' effect..."
defaults write com.apple.dock mineffect -string "genie"
echo -e "\tGenie effect set! \n"

# System Preferences > Dock > Minimize windows into application icon
echo "Setting minimize into application icon behaviour..."
defaults write com.apple.dock minimize-to-application -bool false
echo -e "\tMinimize into application icon disabled! \n"

# System Preferences > Dock > Automatically hide and show the Dock:
echo "Enabling dock auto-hide..."
defaults write com.apple.dock autohide -bool true
echo -e "\tDock auto-hide enabled! \n"

# System Preferences > Dock > Show indicators for open applications
echo "Enabling indicators for open applications..."
defaults write com.apple.dock show-process-indicators -bool true
echo -e "\tOpen application indicators enabled! \n"

# System Preferences > Dock > Remove Recently Opened Applications
echo "Removing recent applications in dock..."
defaults write com.apple.dock show-recents -bool false
echo -e "\tRecent applications will not be shown in dock! \n"

# Replaces whatever is in the Dock. Finder, Downloads and the Trash stay.
echo "Setting pinned dock apps..."
dock_apps=(
    "/System/Applications/Apps.app"
    "/Applications/Helium.app"
    "/Applications/Rex.app"
    "/Applications/T3 Code (Nightly).app"
    "/Applications/Thunderbird.app"
)
defaults write com.apple.dock persistent-apps -array
for app in "${dock_apps[@]}"; do
    # Same format macOS writes; string type 15 means a file:// URL, so spaces are encoded
    defaults write com.apple.dock persistent-apps -array-add "<dict><key>tile-type</key><string>file-tile</string><key>tile-data</key><dict><key>file-data</key><dict><key>_CFURLString</key><string>file://${app// /%20}/</string><key>_CFURLStringType</key><integer>15</integer></dict></dict></dict>"
done
echo -e "\tDock apps set! \n"

echo "Restarting dock to apply preferences..."
killall "Dock" > /dev/null 2>&1
