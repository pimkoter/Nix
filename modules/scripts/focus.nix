{
  perSystem = { pkgs, ... }: {
    packages.focus = pkgs.writeShellApplication {
      name = "focus";
      text = ''
        APP_MATCH="''${1:?Usage: focus <app_name|app_id> [command...]}"
        shift

        APP_CMD=("$@")

        if [[ ''${#APP_CMD[@]} -eq 0 ]]; then
          APP_CMD=("$APP_MATCH")
        fi

        WINDOW_ID=$(${pkgs.niri}/bin/niri msg --json windows |
          ${pkgs.jq}/bin/jq -r --arg app "$APP_MATCH" '
            [.[] | select(
              (.app_id // "") as $id |
              $id == $app or ($id | endswith("." + $app))
            )] |
            if length == 0 then
              empty
            else
              sort_by([
                (.focus_timestamp.secs // 0),
                (.focus_timestamp.nanos // 0)
              ]) as $windows |
              ($windows | map(select(.is_focused)) | .[0].id) as $focused |
              if $focused != null then
                ([$windows[].id] | index($focused)) as $idx |
                $windows[(($idx + 1) % ($windows | length))].id
              else
                $windows[-1].id
              end
            end
          ')

        if [[ -n "$WINDOW_ID" ]]; then
          ${pkgs.niri}/bin/niri msg action focus-window --id "$WINDOW_ID"
        else
          ${pkgs.util-linux}/bin/setsid "''${APP_CMD[@]}" >/dev/null 2>&1 &
        fi
      '';
    };
  };
}
