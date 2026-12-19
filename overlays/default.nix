{ inputs, ... }:

final: prev: {
  unstable = import inputs.nixpkgs-unstable {
    system = prev.stdenv.hostPlatform.system;
    config.allowUnfree = prev.config.allowUnfree;
  };

  astro-cli = prev.callPackage ../pkgs/astro-cli/package.nix { };

  brave = prev.brave.overrideAttrs (oldAttrs: {
    preFixup =
      builtins.replaceStrings
        # Enable swipe gestures for page navigation
        [ "--enable-features=" ] [ "--enable-features=TouchpadOverscrollHistoryNavigation," ]
        (oldAttrs.preFixup or "");
  });

  # Rename nvim.desktop to org.neovim.nvim.desktop for unstable neovim (0.13.0+)
  wrapNeovimUnstable =
    neovim-unwrapped:
    let
      desktopFileName =
        if prev.lib.versionAtLeast (prev.lib.getVersion neovim-unwrapped) "0.13" then
          "org.neovim.nvim.desktop"
        else
          "nvim.desktop";
    in
    wrapperArgs:
    let
      wrapped = prev.wrapNeovimUnstable neovim-unwrapped wrapperArgs;
    in
    wrapped.overrideAttrs (oldAttrs: {
      postBuild =
        prev.lib.replaceStrings
          [ "share/applications/nvim.desktop" ]
          [ "share/applications/${desktopFileName}" ]
          (oldAttrs.postBuild or "");
    });
}
