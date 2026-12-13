{ config, ... }:

let persist = p: {
  source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/Persist/${p}";
}; in {
  home.file.Documents = persist "documents";
  home.file.Pictures = persist "pictures";
  home.file.Repos = persist "repos";
  xdg.dataFile = {
    Baba_Is_You = persist "baba-is-you";
    fonts = persist "fonts";
    games = persist "games";
    minecraft = persist "minecraft";
    PrismLauncher = persist "prism-launcher";
  };
}
