{ pkgs, ... }:
{
  extraPlugins = [

    (pkgs.vimUtils.buildVimPlugin {
      pname = "julia-vim";
      version = "1.0.0";
      src = pkgs.fetchFromGitHub {
        owner = "JuliaEditorSupport";
        repo = "julia-vim";
        rev = "52b30547346b21bc93acda28d626795667f9e087";
        hash = "sha256-IiYX8sBzAvbMSzZhMBbam7xh8znK8qVSVWppZLKkemk=";
      };
    })

    # (pkgs.vimUtils.buildVimPlugin {
    #   pname = "vim-hypr-nav";
    #   version = "0.0.1";
    #   src = pkgs.fetchFromGitHub {
    #     owner = "bileamScheuvens";
    #     repo = "vim-hypr-nav";
    #     rev = "278451847496514bdf11e2bf28998697f070236a";
    #     hash = "sha256-czZbgvd0OWtDevRN7l0GDlEDjXQ43FcCqjvlmCRTCkU=";
    #   };
    # })
  ];
}
