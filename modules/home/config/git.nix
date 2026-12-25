{ ... }:
{
  programs.git = {
    enable = true;
    lfs.enable = true;
    signing = {
      format = "ssh";
      key = "~/.ssh/id_ed25519.pub";
      signByDefault = true;
    };
    settings = {
      user.name = "hugoallaine";
      user.email = "hugo+github@allaine.cc";
    };
  };
}