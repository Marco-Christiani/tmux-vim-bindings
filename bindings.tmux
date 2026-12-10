#!/usr/bin/env bash
## tmux vim-compatible bindings

## Prefix
# Sets <Alt+a> key as prefix. While configuring keybinds, you can rely on <Alt>
# key to execute most commands (e.g. window switching).

# <keys>    <description>
# M         <Alt> (Meta key)
# M-d       <Alt+d> (Meta key + d)
# C         prefix (<Alt+a>)
# C-d       prefix + d (<Alt+a d>)

main() {
    ### Setup required options and unbind all keys

    # address vim mode switching delay (http://superuser.com/a/252717/65504)
    tmux set-option -s escape-time 0

    # fix issues with Shift+PgUp/PgDn scrolling
    tmux set-option -g terminal-overrides 'xterm*:smcup@:rmcup@'

    # unbind unused default keys
    #tmux unbind-key -a

    # <Alt+a> as prefix
    # tmux set-option -g prefix M-a

    ### Generic Hotkeys

    # <C-s> as prefix
    tmux bind-key C-s       send-prefix

    # <Alt+r> reload tmux config (source-file ~/.tmux.conf)
    tmux bind-key -n M-r    run-shell ' \
        tmux source-file ~/.tmux.conf; \
        tmux display-message "Sourced .tmux.conf!"'
    # <prefix r> reload tmux config (source-file ~/.tmux.conf)
    tmux bind-key -T prefix r         run-shell ' \
        tmux source-file ~/.tmux.conf; \
        tmux display-message "Sourced .tmux.conf!"'

    # <Alt+C> tmux cmd prompt
    tmux bind-key -n M-"C"    command-prompt -p "tmux:"
    tmux bind-key -T prefix C           command-prompt -p "tmux:"
    # <Alt+m> man prompt
    tmux bind-key -n M-"m"    command-prompt -p "man:" "split-window -h 'man %%'"
    tmux bind-key -T prefix "m"         command-prompt -p "man:" "split-window -h 'man %%'"


    # <Alt+/> list keys
    # tmux bind-key -n M-/    list-keys

    ### Session Hotkeys
    ###
    # <Alt+e> list sessions
    # disable as this conflicts with fish's equivalent of C-x C-e
    # tmux bind-key -n M-e    choose-session
    tmux bind-key e choose-session

    # <Alt+t> rename session
    # tmux bind-key -n M-t  command-prompt -I \#S "rename-session '%%'"
    tmux bind-key t   command-prompt -I \#S "rename-session '%%'"

    ### Window Hotkeys
    # <Alt+w> list windows
    tmux bind-key -n M-w    list-windows
    tmux bind-key -T prefix w list-windows

    # <Alt-\`> toggle last window
    tmux bind-key -n M-\`   last-window

    # <Alt+c> new window
    tmux bind-key -n M-c    new-window
    
    # <Alt+n> next window
    tmux bind-key -n M-n    next-window
    # <Alt+p> previous window
    tmux bind-key -n M-p    previous-window
    
    # <prefix+,> swap window backward
    tmux bind-key -T prefix "," swap-window -t -1 -d
    # <prefix+.> swap window forward
    tmux bind-key -T prefix "." swap-window -t +1 -d

    # <prefix w> kill window(s)/pane(s) (repeatable)
    tmux bind-key -n M-x  confirm-before kill-pane

    # <Alt+s> split window vertically
    tmux bind-key -n M-s    split-window -v -c "#{pane_current_path}"
    tmux bind-key -T prefix s         split-window -v -c "#{pane_current_path}"

    # <Alt+v> split window horizontally
    tmux bind-key -n M-v    split-window -h -c "#{pane_current_path}"
    tmux bind-key -T prefix v         split-window -h -c "#{pane_current_path}"

    # <Alt+w> select window
    tmux bind-key -n M-"'"  command-prompt -p index "select-window -t ':%%'"

    # <Alt+Num> select windows
    tmux bind-key -n M-1    select-window -t 1
    tmux bind-key -T prefix 1         select-window -t 1
    tmux bind-key -n M-2    select-window -t 2
    tmux bind-key -T prefix 2         select-window -t 2
    tmux bind-key -n M-3    select-window -t 3
    tmux bind-key -T prefix 3         select-window -t 3
    tmux bind-key -n M-4    select-window -t 4
    tmux bind-key -T prefix 4         select-window -t 4
    tmux bind-key -n M-5    select-window -t 5
    tmux bind-key -T prefix 5         select-window -t 5
    tmux bind-key -n M-6    select-window -t 6
    tmux bind-key -T prefix 6         select-window -t 6
    tmux bind-key -n M-7    select-window -t 7
    tmux bind-key -T prefix 7         select-window -t 7
    tmux bind-key -n M-8    select-window -t 8
    tmux bind-key -T prefix 8         select-window -t 8
    tmux bind-key -n M-9    select-window -t 9
    tmux bind-key -T prefix 9         select-window -t 9
    tmux bind-key -n M-0    select-window -t 10
    tmux bind-key -T prefix 0         select-window -t 10

    # <Alt+-> select window 11
    tmux bind-key -n M-"-"  select-window -t 11
    tmux bind-key -T prefix "-"       select-window -t 1

    # <Alt+=> select window 12
    tmux bind-key -n M-"="  select-window -t 12
    tmux bind-key -T prefix "="       select-window -t 1

    ### Pane Hotkeys
    # <Alt+Tab> toggle last pane
    tmux bind-key -n M-Tab last-pane

    # JK: Use tmux/vim navigator
    # <Alt+h/l> pane left/right
    # tmux bind-key -n M-h   select-pane -L
    # tmux bind-key -n M-l   select-pane -R

    # prefix+j/k pane up/down (use Alt-j/k in vim)
    tmux bind-key -T prefix j   select-pane -D
    tmux bind-key -T prefix k   select-pane -U

    # prefix+l/h pane right/left for continuity
    tmux bind-key -T prefix l   select-pane -R
    tmux bind-key -T prefix h   select-pane -L

    # <Alt+Left/Right/Down/Up> pane resize
    # -r argument makes it repeatable
    tmux bind-key -n M-'Left'           resize-pane -L 5
    tmux bind-key -r -T prefix 'Left'   resize-pane -L 5
    tmux bind-key -n M-'Right'          resize-pane -R 5
    tmux bind-key -r -T prefix 'Right'  resize-pane -R 5
    tmux bind-key -n M-'Down'           resize-pane -D 5
    tmux bind-key -r -T prefix 'Down'   resize-pane -D 5
    tmux bind-key -n M-'Up'             resize-pane -U 5
    tmux bind-key -r -T prefix 'Up'     resize-pane -U 5

    # <Alt+z> Toggle zoom pane
    tmux bind-key -nr M-z resize-pane -Z

    # disable as this conflicts with fish's prev argument cycling (M-.) which I need since !$ isnt a thing in fish.
    # <Alt+.> swap pane backward
    # tmux bind-key -n M-"."   swap-pane -D
    # <Alt+,> swap pane forward
    # tmux bind-key -n M-","   swap-pane -U
    # <Alt+C+.> swap pane backward
    #
    # tmux bind-key -n M-"."   swap-pane -D
    # <Alt+,> swap pane forward
    # tmux bind-key -n M-","   swap-pane -U

    # custom key table so we can get chord-like behavior
    tmux bind-key -n M-/ switch-client -T pane-swap-table

    # down/next
    tmux bind-key -T pane-swap-table Down \
      swap-pane -D \;\
      switch-client -T root
    # up/prev
    tmux bind-key -T pane-swap-table Up \
      swap-pane -U \;\
      switch-client -T root
}
main
