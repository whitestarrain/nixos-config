{ helper, ... }:

{
  imports = helper.lib.scanNixPaths ./.;
  xdg.userDirs.setSessionVariables = true;
}
