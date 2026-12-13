{
  stdenv,
  lib,
  fetchurl,
}:

let
  inherit (stdenv.hostPlatform) system;
  throwSystem = throw "Unsupported system: ${system}";
  systemToPlatform = {
    "x86_64-linux" = {
      name = "linux_amd64";
      hash = "sha256-b2MXx+r1a5SZK7vney4AJPXw2b8mFc2Qe7vEm02h1PU=";
    };
    "aarch64-linux" = {
      name = "linux_arm64";
      hash = "sha256-+cKreaiNTPrlXyq2xQrTN01xc9NJf0yW8Petqg9iEQQ=";
    };
    "x86_64-darwin" = {
      name = "darwin_amd64";
      hash = "sha256-Yk4215M6T5rxnR081T4tIpE/JGakXU145+Lc+LgvhPE=";
    };
    "aarch64-darwin" = {
      name = "darwin_arm64";
      hash = "sha256-0+pDzZg5KbHWKN7SI9UrC+F92QpXUFUU7fASA5gzlOI=";
    };
  };
  platform = systemToPlatform.${system} or throwSystem;
in
stdenv.mkDerivation (finalAttrs: {
  pname = "astro-cli";
  version = "1.48.1";

  src = fetchurl {
    url = "https://github.com/astronomer/astro-cli/releases/download/v${finalAttrs.version}/astro_${finalAttrs.version}_${platform.name}.tar.gz";
    hash = platform.hash;
  };

  sourceRoot = ".";

  installPhase = ''
    runHook preInstall
    install -m755 -D astro $out/bin/astro
    runHook postInstall
  '';

  passthru.updateScript = ./update.sh;

  meta = {
    changelog = "https://github.com/astronomer/astro-cli/releases/tag/v${finalAttrs.version}";
    description = "CLI that makes it easy to create, test and deploy Airflow DAGs to Astronomer";
    homepage = "https://github.com/astronomer/astro-cli";
    license = lib.licenses.asl20;
    mainProgram = "astro";
    maintainers = with lib.maintainers; [ dbreyfogle ];
    platforms = lib.attrNames systemToPlatform;
  };
})
