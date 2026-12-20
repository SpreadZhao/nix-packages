{
  lib,
  appimageTools,
  fetchurl,
}:

let
  pname = "nyxt";
  version = "5.2.0";
  src = fetchurl {
    url = "https://github.com/atlas-engineer/nyxt/releases/download/${version}/Nyxt-${version}-x86_64.AppImage";
    hash = "sha256-CO/FD01hFWH/jYohEiAZ75Fp+vVaKTWg4vApI8EqX+Q=";
  };
  contents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;
  dieWithParent = false;
  extraPkgs = pkgs: [ pkgs.libffi ];

  extraInstallCommands = ''
    install -Dm644 ${contents}/nyxt.desktop "$out/share/applications/nyxt.desktop"
    install -Dm644 ${contents}/nyxt.png "$out/share/icons/hicolor/256x256/apps/nyxt.png"
  '';

  meta = {
    description = "Keyboard-driven web browser extensible in Common Lisp";
    homepage = "https://nyxt-browser.com";
    changelog = "https://github.com/atlas-engineer/nyxt/releases/tag/${version}";
    license = lib.licenses.bsd3;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    mainProgram = "nyxt";
    platforms = [ "x86_64-linux" ];
  };
}
