{
  config = {
    diagnostic.settings = {
      signs.text.__raw = ''
        {
          [vim.diagnostic.severity.ERROR] = " ",
          [vim.diagnostic.severity.WARN] = " ",
          [vim.diagnostic.severity.HINT] = "󰌵",
          [vim.diagnostic.severity.INFO] = " ",
        }
      '';
      jump.on_jump.__raw = ''
        function(diagnostic, bufnr)
          if diagnostic then
            vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
          end
        end
      '';
    };

    opts = {
      number = true;
      tabstop = 2;
      softtabstop = 2;
      showtabline = 2;
      expandtab = true;
      fileencoding = "utf-8";
      smartindent = true;
      shiftwidth = 2;
      mouse = "a";
      scrolloff = 12;
      breakindent = true;
      ignorecase = true;
      smartcase = true;
      hidden = true;
      wrap = true;
      termguicolors = true;
      swapfile = false;
      relativenumber = true;
      cmdheight = 1;
      hlsearch = false;
      completeopt = "menuone,noinsert";
      showmode = false;
      incsearch = true;
      updatetime = 50;
    };
  };
}
