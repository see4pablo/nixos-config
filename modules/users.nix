{ pkgs, ... }:

{
  users.users.pablo = {
    isNormalUser = true;
    description = "pablo";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  programs.git = {
    enable = true;
    config.user = {
      name = "see4pablo";
      email = "pablooaliaga@gmail.com";
    };
  };
}
