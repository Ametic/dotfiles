{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.home.nvchad;
in
{
  imports = [ inputs.nix4nvchad.homeManagerModules.default ];

  options.home.nvchad = {
    enable = lib.mkEnableOption "edytor Neovim (NvChad / nix4nvchad)";
  };

  config = lib.mkIf cfg.enable {
    programs.nvchad = {
      enable = true;
      hm-activation = true;
      backup = false;

      chadrcConfig = ''
        ---@type ChadrcConfig
        local M = {}

        M.base46 = {
          theme = "catppuccin",
        }

        return M
      '';

      extraConfig = ''
        vim.opt.number = true
        vim.opt.relativenumber = false
        vim.opt.shiftwidth = 2
        vim.opt.tabstop = 2
        vim.opt.expandtab = true
        vim.opt.smartindent = true
        vim.opt.wrap = false
        vim.opt.swapfile = false
        vim.opt.cursorline = true
        vim.opt.clipboard = "unnamedplus"

        vim.keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode" })
      '';

      extraPackages = with pkgs; [
        ripgrep
        fd
        bat
        wl-clipboard
        lazygit
        nil
        hyprls
        typescript-language-server
        typescript
        vscode-langservers-extracted
        pyright
        lua-language-server
        clang-tools
        prettierd
        stylua
        shfmt
        alejandra
        bash-language-server
        tailwindcss-language-server
      ];
    };
  };
}
