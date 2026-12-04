#!/usr/bin/env bash
# Rex interface settings (Rex > Settings) that init.lua can't express yet.
# Keybindings live in rex/.config/rex/init.lua; this covers the rest.
#
# Rex writes its in-memory settings back on quit, so this refuses to run while
# Rex is open. Quit Rex, run `make rex-defaults`, relaunch.
#
# After changing something in the app, re-capture with:
#   defaults read com.superlogical.rex | grep Workspace.
set -euo pipefail

DOMAIN=com.superlogical.rex

if pgrep -xq Rex; then
  echo "rex-defaults: quit Rex first; it overwrites these on quit" >&2
  exit 1
fi

set_pref() { defaults write "$DOMAIN" "Workspace.$1" "-$2" "$3"; }

# theme
set_pref appearance                           string dark
set_pref darkThemeID                          string moss-cathedral
set_pref lightThemeID                         string buttercream-diner
set_pref interfaceStyle                       string useTheme
set_pref animationStyle                       string snappy

# tabs and sidebar
set_pref tabStyle                             string vertical
set_pref tabBarEdge                           string top
set_pref tabIconTintMode                      string off
set_pref sidebarPosition                      string left
set_pref sidebarWidth                         float  167
set_pref sidebarTextPointSize                 float  13
set_pref preservesWindowWidthOnSidebarToggle  bool   true
set_pref activityGrouping                     string priority

# panes
set_pref paneDensity                          string compact
set_pref showsActivePaneBorder                bool   true
set_pref activePaneBorderColor                string red
set_pref inactivePaneFadeMode                 string both
set_pref inactivePaneContentOpacity           float  1
set_pref inactivePaneSurfaceOpacity           float  1
set_pref usesStandardInactiveWindowPaneStyles bool   true

echo "rex-defaults: applied; launch Rex"
