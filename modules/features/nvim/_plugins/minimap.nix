{
  vim.minimap = {
    "minimap-vim".enable = false;
  };

  vim.keymaps = [
    {
      key = "<leader>mo";
      mode = "n";
      silent = true;
      lua = true;
      action = "require('codewindow').open_minimap";
      desc = "Minimap open";
    }
    {
      key = "<leader>mc";
      mode = "n";
      silent = true;
      lua = true;
      action = "require('codewindow').close_minimap";
      desc = "Minimap close";
    }
    {
      key = "<leader>mm";
      mode = "n";
      silent = true;
      lua = true;
      action = "require('codewindow').toggle_minimap";
      desc = "Minimap toggle";
    }
    {
      key = "<leader>mf";
      mode = "n";
      silent = true;
      lua = true;
      action = "require('codewindow').toggle_focus";
      desc = "Minimap toggle focus";
    }
  ];
}
