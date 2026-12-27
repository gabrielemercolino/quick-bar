{
  perSystem =
    { pkgs, ... }:
    {
      devShells.default = pkgs.mkShell {
        packages = with pkgs; [
          quickshell
          python3
          qt6.qtdeclarative
        ];

        shellHook =
          #sh
          ''
            # for qmlss
            if [ -f shell.qml ] && [ ! -e .qmlls.ini ]; then
              rm -f .qmlls.ini
              touch .qmlls.ini
            fi

            echo
            echo "qs -p $(pwd) for local testing"
            echo
          '';

        QSG_RHI_BACKEND = "vulkan"; # vulkan renderer by default
      };
    };

}
