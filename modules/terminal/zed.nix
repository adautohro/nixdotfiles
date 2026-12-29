{
  ...
}:
{
  flake.modules.homeManager.zed = {
    programs.zed-editor = {
      enable = true;
      defaultEditor = true;

      userSettings = {
        vim_mode = true;
        vim = {
          user_smartcase_find = true;
          toggle_relative_numbers = true;
        };

        buffer_font_family = "JetBrainsMono Nerd Font Mono";
        use_smartcase_search = true;
        remove_trailing_whitespace_on_save = true;
        ensure_final_newline_on_save = true;
        format_on_save = "on";

        completion_menu_item_kind = "symbol";

        which_key.enabled = true;

        languages = {
          Nix = {
            language_servers = [
              "nixd"
              "!nil"
            ];
          };
        };
      };

      userKeymaps = [
        {
          context = "vim_operator == a || vim_operator == i || vim_operator == cs";
          bindings = {
            "q" = "vim::MiniQuotes";
            "b" = "vim::MiniBrackets";
          };
        }
      ];

      extensions = [
        # Misc
        "color-highlight"
        "comment"
        "git-firefly"

        # Languages
        "html"
        "nix"

        # Themes
        "catppuccin"
        "one-dark-pro-enhanced"
        "dracula"
      ];
    };
  };
}
