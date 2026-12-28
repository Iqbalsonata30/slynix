{
  plugins = {
    lsp = {
      enable = true;
      keymaps = {
        silent = true;
        extra = [
          {
            key = "<leader>k";
            action.__raw = "function() vim.diagnostic.jump({ count = -1 }) end";
            options = {
              silent = true;
              desc = "Previous diagnostic";
            };
          }
          {
            key = "<leader>j";
            action.__raw = "function() vim.diagnostic.jump({ count = 1 }) end";
            options = {
              silent = true;
              desc = "Next diagnostic";
            };
          }
        ];
        lspBuf = {
          gd = "definition";
          gD = "references";
          gt = "type_definition";
          gi = "implementation";
          K = "hover";
          "<F2>" = "rename";
        };
      };
      servers = {
        svelte = {
          enable = true;
          autostart = true;
        };

        marksman = {
          enable = true;
          autostart = true;
        };

        ts_ls = {
          enable = true;
          autostart = true;
        };

        tailwindcss = {
          enable = true;
          autostart = true;
        };

        rust_analyzer = {
          enable = true;
          installCargo = false;
          installRustc = false;
        };

        gopls = {
          enable = true;
          autostart = true;
          extraOptions.settings.gopls.hints = {
            assignVariableTypes = true;
            compositeLiteralFields = true;
            compositeLiteralTypes = true;
            constantValues = true;
            functionTypeParameters = true;
            parameterNames = true;
            rangeVariableTypes = true;
          };
        };
        nixd = {
          enable = true;
          autostart = true;
          settings.formatting.command = ["alejandra"];
        };
        lua_ls = {
          enable = true;
          autostart = true;
        };

        yamlls = {
          enable = true;
          autostart = true;
        };

        dockerls.enable = true;
        dockerls.autostart = true;

        jsonls = {
          enable = true;
          autostart = true;
        };

        html = {
          enable = true;
          autostart = true;
        };
      };
    };
    lsp-lines = {
      enable = true;
    };

    lspsaga = {
      enable = true;
      settings = {
        ui.code_action = "⛭";
        lightbulb.sign = false;
        lightbulb.virtual_text = true;
        lightbulb.debounce = 40;
      };
    };
    colorizer.enable = true;
  };
}
