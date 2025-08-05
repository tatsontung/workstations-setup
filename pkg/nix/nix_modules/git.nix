{ ... }: {

  programs.git = {
    enable = true;
    userName = "default";
    userEmail = "default@example.com";
    aliases = {
      ci = "commit";
      co = "checkout";
      st = "status";
      po = "config --global http.proxy http://127.0.0.1:3128";
      px = "config --global http.proxy --remove-section http";
      ru = "rebase master@{u}";
      sa = "stash";
      llog = "log --date=local";
      flog = "log --pretty=fuller --decorate";
      lg = "log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --date=relative";
      lol = "log --graph --decorate --oneline";
      lola = "log --graph --decorate --oneline --all";
      blog = "log origin/master... --left-right";
      ds = "diff";
      squash = "commit";
      unstage = "reset";
    };
    extraConfig = {
      init.defaultBranche = "main";
      core.editor = "nvim";
      push.default = "simple";
      pull.rebase = "true";
      credential.helper = "/usr/local/share/gcm-core/git-credential-manager";
      merge.tool = "nvimdiff";
      diff.tool = "nvimdiff";
    };
  };
}
