{
  config,
  lib,
  pkgs,
  ...
}: let
  tms = lib.getExe pkgs.tmux-sessionizer;
in {
  programs.tmux = {
    enable = true;
    mouse = true;
    aggressiveResize = true;
    baseIndex = 1;
    newSession = true;
    shortcut = "f";
    terminal = "xterm-256color";
    keyMode = "vi";
    plugins = with pkgs.tmuxPlugins; [
      {
        plugin = dracula;
        extraConfig = ''
          set -g @dracula-plugins "git"
          set -g @dracula-show-left-icon session
          set -g @dracula-show-fahrenheit false
        '';
      }
      {
        plugin = resurrect;
        extraConfig = "set -g @resurrect-strategy-nvim 'session'";
      }
      {
        plugin = continuum;
        extraConfig = ''
          set -g @continuum-restore 'off'
          set -g @continuum-save-interval '5' # minutes
        '';
      }
      {
        plugin = open;
      }
      {
        plugin = yank;
        extraConfig = ''
          bind Enter copy-mode # enter copy mode

          set -g @shell_mode 'vi'
          set -g @yank_selection_mouse 'clipboard'

          bind -T copy-mode-vi v send-keys -X begin-selection
          bind -T copy-mode-vi C-v send-keys -X rectangle-toggle
          bind -T copy-mode-vi y send-keys -X copy-selection-and-cancel
          bind -T copy-mode-vi Escape send-keys -X cancel
          bind -T copy-mode-vi H send-keys -X start-of-line
          bind -T copy-mode-vi L send-keys -X end-of-line
        '';
      }
      {
        plugin = copycat;
      }
      {
        plugin = logging;
      }
    ];
    extraConfig = ''
      set-option -ga terminal-overrides ",xterm-256color:Tc"

      bind b split-window -h -c "#{pane_current_path}"
      bind v split-window -v -c "#{pane_current_path}"

      bind r source-file "${config.xdg.configHome}/tmux/tmux.conf" \; display-message "Loaded tmux config"

      color_status_text="colour245"
      color_window_off_status_bg="colour238"
      color_light="white" #colour015
      color_dark="colour232" # black= colour232
      color_window_off_status_current_bg="colour254"

      bind -r k select-pane -U
      bind -r j select-pane -D
      bind -r h select-pane -R
      bind -r l select-pane -L

      bind-key -r f new-window "${tms}"
      bind-key -r M-h new-window "${tms} marks 0"
      bind-key -r M-t new-window "${tms} marks 1"
      bind-key -r M-n new-window "${tms} marks 2"
      bind-key -r M-s new-window "${tms} marks 3"
    '';
  };
}
