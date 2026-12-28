{
  plugins = {
    none-ls = {
      enable = true;
      settings = {
        diagnostics_format = "[#{c}] #{m} (#{s})";
      };
      sources = {
        code_actions = {
          gitsigns.enable = true;
        };
        formatting = {
          prettier.enable = true;
          alejandra.enable = true;
          gofumpt.enable = true;
          goimports.enable = true;
          stylua.enable = true;
          prettier.disableTsServerFormatter = true;
        };
      };
    };

    conform-nvim = {
      enable = true;
      settings = {
        notify_on_error = true;
        formatters_by_ft = {
          css = ["prettier"];
          html = ["prettier"];
          json = ["prettier"];
          lua = ["stylua"];
          markdown = ["prettier"];
          nix = ["alejandra"];
          javascript = ["prettier"];
          typescript = ["prettier"];
          svelte = ["prettier"];
        };
      };
    };
  };
}
