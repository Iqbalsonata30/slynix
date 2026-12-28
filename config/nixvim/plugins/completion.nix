{
  plugins = {
    lspkind = {
      enable = true;
      settings = {
        symbol_map = {
          Suggestion = " ";
          Error = "";
          Hint = "";
          Info = "";
          Warn = "";
          DiagnosticSignError = "";
          DiagnosticSignHint = "";
          DiagnosticSignInfo = "";
          DiagnosticSignWarn = "";
        };
        menu = {
          buffer = "";
          calc = "";
          cmdline = "";
          codeium = "󱜙";
          emoji = "󰞅";
          git = "";
          luasnip = "󰩫";
          neorg = "";
          nvim_lsp = "";
          nvim_lua = "";
          path = "";
          spell = "";
          treesitter = "󰔱";
        };
        ellipsis_char = "...";
        max_width = 50;
        mode = "symbol_text";
      };
      cmp = {
        after = ''
          function(entry, vim_item, kind)
            local strings = vim.split(kind.kind, "%s", { trimempty = true })
            kind.kind = " " .. (strings[1] or "") .. " "
            kind.menu = "   ⌈" .. (strings[2] or "") .. "⌋"
            return kind
          end
        '';
      };
    };

    # The pinned plugin registers cmp_yanky, while Nixvim maps the source as yanky.
    cmp_yanky.enable = true;
    yanky = {
      enable = true;
      settings = {
        ring.storage = "memory";
        ring.sync_with_numbered_registers = false;
        system_clipboard.sync_with_ring = false;
      };
    };
    cmp-treesitter.enable = true;

    cmp = {
      enable = true;
      autoEnableSources = true;
      settings = {
        snippet.expand = ''
          function(args)
            require('luasnip').lsp_expand(args.body)
          end
        '';
        sources = [
          {name = "nvim_lsp";}
          {name = "nvim_lsp_signature_help";}
          {name = "luasnip";}
          {name = "path";}
          {name = "cmp_yanky";}
          {name = "buffer";}
          {name = "async_path";}
        ];
        performance = {
          debounce = 60;
          fetching_timeout = 200;
          max_view_entries = 30;
        };
        window = {
          completion = {
            winhighlight = "Normal:Pmenu,FloatBorder:Pmenu,Search:None";
            zindex = 1001;
            scrolloff = 0;
            border = ["╭" "─" "╮" "│" "╯" "─" "╰" "│"];
            col_offset = 0;
            side_padding = 1;
            scrollbar = true;
          };
          documentation = {
            border = ["╭" "─" "╮" "│" "╯" "─" "╰" "│"];
            winhighlight = "Normal:Pmenu,FloatBorder:Pmenu,Search:None";
            zindex = 1001;
            max_height = 20;
          };
        };
        formatting = {
          expandable_indicator = true;
          fields = ["abbr" "kind" "menu"];
        };

        mapping = {
          "<C-u>" = "cmp.mapping.scroll_docs(-4)";
          "<C-d>" = "cmp.mapping.scroll_docs(4)";
          "<C-p>" = "cmp.mapping.complete()";
          "<C-x>" = "cmp.mapping.abort()";
          "<CR>" = "cmp.mapping.confirm({ select = true })";
          "<Tab>" = "cmp.mapping(cmp.mapping.select_prev_item(), {'i', 's'})";
          "<C-n>" = "cmp.mapping(cmp.mapping.select_next_item(), {'i', 's'})";
        };
      };
    };
  };
}
