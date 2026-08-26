{...}: {
  programs.nixvim.plugins = {
    conform-nvim.settings = {
      formatters_by_ft = {
        rust = ["rustfmt"];
      };
    };

    lsp.servers = {
      rust_analyzer.enable = true;
    };

    
  };
}
