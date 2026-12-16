{
  autoPatchelfHook,
  dbus,
  dpkg,
  fetchurl,
  glib,
  gtk3,
  kdePackages,
  lib,
  libayatana-appindicator,
  libsoup_3,
  stdenv,
  webkitgtk_4_1,
  wrapGAppsHook3,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "clash-verge-rev";
  version = "2.6.0";

  src = fetchurl {
    url = "https://github.com/clash-verge-rev/clash-verge-rev/releases/download/v${finalAttrs.version}/Clash.Verge_${finalAttrs.version}_amd64.deb";
    hash = "sha256-Cy93q7sf0MS7+QabXKpTfkP8eFERddp/v8bebePUbm0=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    dpkg
    wrapGAppsHook3
  ];

  buildInputs = [
    dbus
    gtk3
    libsoup_3
    stdenv.cc.cc.lib
    webkitgtk_4_1
  ];

  # The tray loads this library with dlopen.
  runtimeDependencies = [ libayatana-appindicator ];

  dontUnpack = true;
  dontBuild = true;
  dontStrip = true;
  dontWrapGApps = true;

  installPhase = ''
    runHook preInstall
    dpkg-deb -x "$src" release
    mv release/usr "$out"
    mv "$out/share/applications/Clash Verge.desktop" "$out/share/applications/clash-verge.desktop"
    runHook postInstall
  '';

  preFixup = ''
    wrapGApp "$out/bin/clash-verge" --prefix PATH : ${
      lib.makeBinPath [
        glib.bin
        kdePackages.kconfig
      ]
    }
  '';

  meta = {
    description = "Desktop client for Mihomo";
    homepage = "https://github.com/clash-verge-rev/clash-verge-rev";
    changelog = "https://github.com/clash-verge-rev/clash-verge-rev/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.gpl3Only;
    mainProgram = "clash-verge";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
})
