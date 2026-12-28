{
  ###### telescope ######
  plugins.telescope = {
    enable = true;
    settings.defaults.preview.treesitter = false;

    # Enable Telescope extensions
    extensions = {
      fzf-native.enable = true;
      ui-select.enable = true;
    };

    # You can put your default mappings / updates / etc. in here
    #  See `:help telescope.builtin`
    keymaps = {
      "<leader>sk" = {
        mode = "n";
        action = "keymaps";
        options = {
          desc = "[S]earch [K]eymaps";
        };
      };
      "<leader>sf" = {
        mode = "n";
        action = "find_files";
        options = {
          desc = "[S]earch [F]iles";
        };
      };
      "<leader>sb" = {
        mode = "n";
        action = "builtin";
        options = {
          desc = "[S]earch Telescope [B]uiltin";
        };
      };
      "<leader>sr" = {
        mode = "n";
        action = "registers";
        options = {
          desc = "[S]earch [R]egisters";
        };
      };
      "<leader>sg" = {
        mode = "n";
        action = "live_grep";
        options = {
          desc = "[S]earch by [G]rep";
        };
      };
      "<leader>sd" = {
        mode = "n";
        action = "diagnostics";
        options = {
          desc = "[S]earch [D]iagnostics";
        };
      };
      "<leader>ss" = {
        mode = "n";
        action = "treesitter";
        options = {
          desc = "[S]earch [S]ymbols";
        };
      };
      "<leader>sm" = {
        mode = "n";
        action = "marks";
        options = {
          desc = "[S]earch [M]arks";
        };
      };
      "<leader>sl" = {
        mode = "n";
        action = "resume";
        options = {
          desc = "[S]earch resume [L]ast";
        };
      };
    };
    settings = {
      extensions.__raw = "{ ['ui-select'] = { require('telescope.themes').get_dropdown() } }";
    };
  };
  ###### surround & matchup ######
  plugins.vim-surround.enable = true;
  plugins.vim-matchup = {
    enable = true;
    settings.surround_enabled = 1;
  };

  # using patched version in extraplugins
  # plugins.vim-hypr-nav.enable = true;

  # repl support
  plugins.vim-slime = {
    enable = true;
    settings = {
      target = "kitty";
      no_mappings = 1;
      bracketed_paste = 1;

    };
  };
}
