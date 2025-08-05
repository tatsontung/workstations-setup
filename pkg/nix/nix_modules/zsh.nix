{ config, pkgs, ... }: {

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    zplug = {
      enable = true;
      plugins = [
        { name = "nix-community/nix-zsh-completions"; } # Simple plugin installation
        { name = "zsh-users/zsh-completions"; }
        { name = "zsh-users/zsh-history-substring-search"; }
        { name = "zsh-users/zsh-syntax-highlighting"; }
        { name = "zsh-users/zsh-autosuggestions"; }
        { name = "lib/completion"; tags = ["from:oh-my-zsh"]; } # Installations with additional options. For the list of options, please refer to Zplug README.
        { name = "lib/directories"; tags = ["from:oh-my-zsh"]; }
        { name = "lib/functions"; tags = ["from:oh-my-zsh"]; }
        { name = "lib/history"; tags = ["from:oh-my-zsh"]; }
        { name = "plugins/command-not-found"; tags = ["from:oh-my-zsh"]; }
        { name = "plugins/fzf"; tags = ["from:oh-my-zsh"]; }
        { name = "plugins/fasd"; tags = ["from:oh-my-zsh"]; }
        { name = "plugins/git"; tags = ["from:oh-my-zsh"]; }
      ];
    };

    plugins = [
      {
        name = "zsh-nix-shell";
        file = "nix-shell.plugin.zsh";
        src = pkgs.fetchFromGitHub {
          owner = "chisui";
          repo = "zsh-nix-shell";
          rev = "v0.8.0";
          sha256 = "1lzrn0n4fxfcgg65v0qhnj7wnybybqzs4adz7xsrkgmcsr0ii8b7";
        };
      }
    ];

    shellAliases = {
      nixhome-update = "home-manager switch";
      nixhome-edit = "nvim ~/.config/home-manager/home.nix";
    };

    envExtra = "";

    initContent = builtins.readFile ../../../conf/home/.zshrc;

    history = {
      size = 10000;
      path = "${config.xdg.dataHome}/zsh/history";
    };
  };
}
