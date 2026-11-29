{
  # codewindow was removed from nvf (no tree-sitter main support); mini.map replaces it.
  vim.mini.map.enable = true;

  vim.keymaps = [
    {
      key = "<leader>mo";
      mode = "n";
      silent = true;
      lua = true;
      action = "function() require('mini.map').open() end";
      desc = "Minimap open";
    }
    {
      key = "<leader>mc";
      mode = "n";
      silent = true;
      lua = true;
      action = "function() require('mini.map').close() end";
      desc = "Minimap close";
    }
    {
      key = "<leader>mm";
      mode = "n";
      silent = true;
      lua = true;
      action = "function() require('mini.map').toggle() end";
      desc = "Minimap toggle";
    }
    {
      key = "<leader>mf";
      mode = "n";
      silent = true;
      lua = true;
      action = "function() require('mini.map').toggle_focus() end";
      desc = "Minimap toggle focus";
    }
  ];
}
