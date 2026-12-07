#!/bin/zsh

# ╔════════════════════╗
# ║    Set up Rex      ║
# ║    Preferences     ║
# ╚════════════════════╝

echo -e "Setting Rex preferences...\n\n"

# Rex > Settings > Theme: Ember Hollow (dark), Merino Light (light), dark appearance
echo "Setting theme..."
defaults write com.superlogical.rex Workspace.appearance -string "dark"
defaults write com.superlogical.rex Workspace.darkThemeID -string "ember-hollow"
defaults write com.superlogical.rex Workspace.lightThemeID -string "merino-light"
defaults write com.superlogical.rex Workspace.interfaceStyle -string "blendTheme"
echo -e "\tTheme set! \n"

# Rex > Settings > Appearance > Advanced customization: 10% transparency, 120% blur
echo "Setting window transparency and blur..."
defaults write com.superlogical.rex Workspace.experiments.isAdvancedAppearanceEnabled -bool true
defaults write com.superlogical.rex Workspace.usesAdvancedCustomization -bool true
defaults write com.superlogical.rex Workspace.windowTransparencyPercent -int 10
defaults write com.superlogical.rex Workspace.windowBlurPercent -int 120
echo -e "\tTransparency and blur set! \n"

# Rex > Settings > Layout: sidebar on the right, horizontal tabs along the bottom
echo "Setting layout..."
defaults write com.superlogical.rex Workspace.sidebarPosition -string "right"
defaults write com.superlogical.rex Workspace.sidebarCollapsed -bool false
defaults write com.superlogical.rex Workspace.tabStyle -string "horizontal"
defaults write com.superlogical.rex Workspace.tabBarEdge -string "bottom"
defaults write com.superlogical.rex Workspace.tabIconTintMode -string "off"
defaults write com.superlogical.rex Workspace.activityGrouping -string "priority"
echo -e "\tLayout set! \n"

# Rex > Settings > Terminal: 16pt font, block cursor, padding, copy on select
echo "Setting terminal..."
defaults write com.superlogical.rex Workspace.terminalFontPointSize -float 16
defaults write com.superlogical.rex Workspace.terminalCursorStyle -string "block"
defaults write com.superlogical.rex Workspace.terminalPaddingX -float 10
defaults write com.superlogical.rex Workspace.terminalPaddingY -float 6
defaults write com.superlogical.rex Workspace.terminalCopyOnSelect -bool true
echo -e "\tTerminal set! \n"

# Rex > Settings > Agents: let agents name their sessions
echo "Setting agent session names..."
defaults write com.superlogical.rex rex.agents.names-sessions -bool true
echo -e "\tAgent session names set! \n"

# Rex > Settings > Developer mode
echo "Enabling developer mode..."
defaults write com.superlogical.rex rex.developer-mode-enabled -bool true
echo -e "\tDeveloper mode enabled! \n"

killall Rex 2>/dev/null; sleep 1; open -a Rex
