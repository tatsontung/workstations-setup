{ config , pkgs, ... }:
{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "default";
  home.homeDirectory = "/home/default";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "25.05"; # Please read the comment before changing.

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = [
    # # Adds the 'hello' command to your environment. It prints a friendly
    # # "Hello, world!" when run.
    # pkgs.hello

    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')
    pkgs.bat
    # htop alternative
    pkgs.btop
    pkgs.bun
    pkgs.colima
    pkgs.dos2unix
    pkgs.duf
    pkgs.eza
    pkgs.fasd
    pkgs.fastfetch
    # find alternative
    pkgs.fd
    pkgs.fzf
    pkgs.git
    pkgs.git-lfs
    pkgs.git-secret
    # gitlab cli
    pkgs.glab
    pkgs.glow
    pkgs.gnupg
    pkgs.gradle
    pkgs.httpie
    pkgs.jq
    # count lines of code
    pkgs.kondo
    pkgs.lazydocker
    pkgs.lazygit
    pkgs.lnav
    pkgs.lsof
    pkgs.mise
    pkgs.neovim
    pkgs.nerd-fonts.iosevka
    pkgs.nerd-fonts.monofur
    pkgs.nushell
    pkgs.oh-my-posh
    pkgs.powershell
    # ps alternative
    pkgs.procs
    pkgs.ripgrep
    # sed alternative
    pkgs.sd
    # fzf alternative
    pkgs.skim
    pkgs.sshs
    pkgs.tcat
    pkgs.termshark
    pkgs.tldr
    pkgs.tig
    pkgs.tmux
    # clean build directories
    pkgs.tokei
    pkgs.vimv-rs
    pkgs.wakeonlan
    pkgs.yazi
    # tmux alternative
    pkgs.zellij
    pkgs.zsh
    pkgs.zig
    # The following packages are specific to my Hyprland setup.
    # pkgs.hyprshot
    # pkgs.brightnessctl
    # pkgs.mako
    # pkgs.skim
    # pkgs.swaybg
    # pkgs.waybar
    # pkgs.wl-clipboard
    # pkgs.rofi-wayland
    # pkgs.rofi-power-menu
  ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
    ".tmux.conf".source = ../../conf/home/.tmux.conf;
    ".bash_aliases".source = ../../conf/home/.bash_aliases;
    ".bashrc".source = ../../conf/home/.bashrc;
    ".zshrc".source = ../../conf/home/.zshrc;
  };
  xdg.configFile."nvim" = { source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/nix/nvim"; recursive = true; };
  xdg.configFile."fastfetch".source = ../../conf/fastfetch;
  xdg.configFile."ghostty".source = ../../conf/ghostty;
  xdg.configFile."git-mit".source = ../../conf/git-mit;
  xdg.configFile."kitty".source = ../../conf/kitty;
  xdg.configFile."yazi".source = ../../conf/yazi;


  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. If you don't want to manage your shell through Home
  # Manager then you have to manually source 'hm-session-vars.sh' located at
  # either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/tatsontung/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    EDITOR = "nvim";
    PATH = "/usr/bin:/usr/local/bin:$HOME/.local/bin:$HOME/.bun/bin";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
  # wayland.windowManager.hyprland.enable = true; # enable Hyprland
}
