{
  perSystem = { pkgs, ... }: {
    packages.niks = pkgs.writeShellApplication {
      name = "niks";
      text = /* BASH */ ''
        ACTION="''${1:-}"
        FLAKE="''${2:-$HOSTNAME}"

        # Interactive menu
        if [[ -z "$ACTION" ]]; then
          ACTION=$(
            printf '%s\n' \
              Test Lint Iso Switch Clean Check Vm \
              Rollback Update Diff Generations | \
              ${pkgs.fzf}/bin/fzf
          )
        fi

        ACTION="''${ACTION,,}"

        if [[ -z "$ACTION" ]]; then
          exit 0
        fi

        case "$ACTION" in
          help|-h|--help)
            cat <<'EOF'
        niks - NixOS management utility

        Usage: niks [ACTION] [FLAKE]

        Actions:
          check       Check flake
          lint        Format and lint
          test        Test configuration
          switch      Switch configuration
          iso         Build ISO
          vm          Build and run VM
          clean       Garbage collect
          update      Update flake inputs
          rollback    Roll back generation
          generations List system generations
          diff        Compare system generations
          help        Show this help
        EOF
            ;;

          # Flake validation
          check)
            echo
            echo =================
            echo "nix flake check"
            echo =================
            ${pkgs.nix}/bin/nix flake check
            ;;

          # Formatting and linting
          lint)
            set +e

            echo
            echo =========
            echo "nix fmt"
            echo =========
            ${pkgs.nix}/bin/nix fmt

            echo
            echo =========
            echo "deadnix"
            echo =========
            ${pkgs.deadnix}/bin/deadnix -e .

            echo
            echo ========
            echo "statix"
            echo ========
            ${pkgs.statix}/bin/statix fix

            echo
            echo ===================
            echo "end-of-file-fixer"
            echo ===================
            ${pkgs.pre-commit}/bin/pre-commit run end-of-file-fixer --all-files

            echo
            echo ==========================
            echo "trim-trailing-whitespace"
            echo ==========================
            ${pkgs.pre-commit}/bin/pre-commit run trim-trailing-whitespace --all-files

            set -e

            echo
            echo =================
            echo "nix flake check"
            echo =================
            ${pkgs.nix}/bin/nix flake check
            ;;

          # Test configuration without switching
          test)
            echo
            echo ==========================================
            echo "sudo nixos-rebuild test --flake .#$FLAKE"
            echo ==========================================
            sudo ${pkgs.nixos-rebuild}/bin/nixos-rebuild test --flake ".#$FLAKE"
            ;;

          # Build and activate configuration
          switch)
            echo
            echo ============================================
            echo "sudo nixos-rebuild switch --flake .#$FLAKE"
            echo ============================================
            sudo ${pkgs.nixos-rebuild}/bin/nixos-rebuild switch --flake ".#$FLAKE"
            ;;

          # Garbage collection
          clean)
            echo
            echo ============================================
            echo "nix-collect-garbage --delete-older-than 3d"
            echo ============================================
            sudo ${pkgs.nix}/bin/nix-collect-garbage --delete-older-than 3d
            ;;

          # Build ISO
          iso)
            echo
            echo =====================================================================
            echo "nix build .#nixosConfigurations.$FLAKE.config.system.build.isoImage"
            echo =====================================================================
            ${pkgs.nix}/bin/nix build ".#nixosConfigurations.$FLAKE.config.system.build.isoImage"
            ;;

          # Roll back system generation
          rollback)
            echo
            echo ======================================
            echo "sudo nixos-rebuild switch --rollback"
            echo ======================================
            sudo ${pkgs.nixos-rebuild}/bin/nixos-rebuild switch --rollback
            ;;

          # Update flake inputs
          update)
            echo
            echo ==============================================
            echo "Please use the GitHub workflow for updating."
            echo ==============================================
            ${pkgs.tack}/bin/tack update
            ;;

          # Compare current and new system generations
          diff)
            echo
            echo ================================================================================
            echo "nixos-rebuild build --flake .#$FLAKE diff && diff /run/current-system ./result"
            echo ================================================================================
            ${pkgs.nixos-rebuild}/bin/nixos-rebuild build --flake ".#$FLAKE"
            ${pkgs.nvd}/bin/nvd diff /run/current-system ./result
            ;;

          # List system generations
          generations)
            echo
            echo ===================================================================
            echo "nix-env --list-generations --profile /nix/var/nix/profiles/system"
            echo ===================================================================
            sudo ${pkgs.nix}/bin/nix-env \
              --list-generations \
              --profile /nix/var/nix/profiles/system
            ;;

          # Build and run VM
          vm)
            echo
            echo =======================================================================
            echo "nixos-rebuild build-vm --flake .#$FLAKE && ./result/bin/run-$FLAKE.vm"
            echo =======================================================================
            ${pkgs.nixos-rebuild}/bin/nixos-rebuild build-vm --flake ".#$FLAKE"

            VM="./result/bin/run-$FLAKE-vm"

            if [[ ! -x "$VM" ]]; then
              echo "Could not find executable VM: $VM" >&2
              exit 1
            fi

            "$VM"
            ;;

          # Unknown action
          *)
            echo "Unknown action: $ACTION" >&2
            echo "Run 'niks help' for usage." >&2
            exit 1
            ;;
        esac
      '';
    };
  };
}
