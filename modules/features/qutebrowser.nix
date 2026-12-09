{ inputs, moduleWithSystem, ... }: {
  flake.nixosModules.qutebrowser = moduleWithSystem (
    { self', ... }: {
      environment.systemPackages = [ self'.packages.qutebrowser ];
    }
  );

  perSystem =
    { colorPalette, pkgs, ... }:
    let
      version = "150.0.0.0";
      startpage = pkgs.writeText "qutebrowser-startpage.html" /* HTML */ ''
        <!DOCTYPE html>
        <html lang="en">
        <head>
          <meta charset="UTF-8">
          <meta name="viewport" content="width=device-width, initial-scale=1">
          <title>Start</title>

          <style>
            :root {
              /* Base16 color palette */
              --base00: ${colorPalette.b00};
              --base01: ${colorPalette.b01};
              --base02: ${colorPalette.b02};
              --base03: ${colorPalette.b03};
              --base04: ${colorPalette.b04};
              --base05: ${colorPalette.b05};
              --base06: ${colorPalette.b06};
              --base07: ${colorPalette.b07};
              --base08: ${colorPalette.b08};
              --base0A: ${colorPalette.b0A};
              --base0B: ${colorPalette.b0B};
              --base0C: ${colorPalette.b0C};
              --base0D: ${colorPalette.b0D};
              --base0E: ${colorPalette.b0E};
              --base0F: ${colorPalette.b0F};

              /* Text colors */
              --text-primary: var(--base06);
              --text-secondary: var(--base05);
              --text-accent: var(--base0F);
              --text-icon: var(--base05);
            }

            * {
              box-sizing: border-box;
            }

            body {
              margin: 0;
              min-height: 100vh;
              display: flex;
              align-items: center;
              justify-content: center;
              background: var(--base00);
              color: var(--text-primary);
              font-family: "JetBrains Mono", monospace;
            }

            .container {
              width: min(700px, 90vw);
              text-align: center;
              transform: translateY(-4vh);
              display: flex;
              flex-direction: column;
              gap: 14px;
            }

            /* Shared card styling */
            .card {
              background: var(--base02);
              border: 1px solid var(--base04);
              padding: 20px;
              box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
              transition: border-color 150ms ease,
                          background 150ms ease,
                          box-shadow 150ms ease;
            }

            .card:hover {
              border-color: var(--base0D);
              box-shadow: 0 4px 16px rgba(0, 0, 0, 0.25);
            }

            /* Clock */
            .clock-card {
              padding: 24px 20px 12px;
              border-top: 3px solid var(--base0D);
            }

            .clock {
              font-size: clamp(64px, 12vw, 112px);
              font-weight: 700;
              letter-spacing: -0.09em;
              color: var(--text-primary);
              font-variant-numeric: tabular-nums;
              line-height: 1.2;
            }

            /* Date */
            .date-card {
              padding: 14px;
              border-left: 3px solid var(--base0C);
            }

            .date {
              font-size: 13px;
              letter-spacing: 0.12em;
              color: var(--text-secondary);
              text-transform: uppercase;
            }

            /* Search */
            .search-card {
              padding: 8px 14px;
              background: var(--base02);
              border: 1px solid var(--base04);
              transition: border-color 150ms ease,
                          box-shadow 150ms ease;
            }

            .search-card:focus-within {
              border-color: var(--base0D);
              box-shadow: 0 0 0 2px var(--base02),
                          0 0 0 3px var(--base0D);
            }

            .search {
              display: flex;
              align-items: center;
              justify-content: center;
              width: 100%;
              height: 48px;
              padding: 0 10px;
            }

            .search-icon {
              color: var(--text-accent);
              margin-right: 14px;
              font-size: 20px;
              font-weight: bold;
            }

            .search input {
              width: 100%;
              border: none;
              outline: none;
              background: transparent;
              color: var(--text-primary);
              font: inherit;
              font-size: 14px;
              text-align: center;
            }

            .search input::placeholder {
              color: var(--text-secondary);
              text-align: center;
            }

            /* Shortcuts */
            .shortcuts {
              display: grid;
              grid-template-columns: repeat(5, 1fr);
              gap: 12px;
              margin-top: 4px;
            }

            .shortcut {
              display: flex;
              flex-direction: column;
              align-items: center;
              justify-content: center;
              gap: 10px;
              padding: 18px 4px;
              background: var(--base02);
              border: 1px solid var(--base04);
              text-decoration: none;
              color: var(--text-secondary);
              font-size: 11px;
              box-shadow: 0 3px 8px rgba(0, 0, 0, 0.12);
              transition: all 150ms ease;
            }

            .shortcut:hover {
              background: var(--base02);
              border-color: var(--base0D);
              color: var(--text-accent);
              transform: translateY(-3px);
              box-shadow: 0 5px 14px rgba(0, 0, 0, 0.25);
            }

            .shortcut:focus-visible {
              outline: 2px solid var(--base0D);
              outline-offset: 3px;
            }

            .shortcut-icon {
              display: flex;
              align-items: center;
              justify-content: center;
              width: 38px;
              height: 38px;
              border: 1px solid var(--base01);
              background: var(--base04);
              color: var(--text-icon);
              font-size: 15px;
              font-weight: bold;
              transition: all 150ms ease;
            }

            .shortcut:hover .shortcut-icon {
              border-color: var(--base0D);
              background: var(--base03);
              color: var(--text-accent);
            }

            /* Responsive */
            @media (max-width: 480px) {
              .shortcuts {
                grid-template-columns: repeat(3, 1fr);
                gap: 8px;
              }

              .shortcut {
                font-size: 9px;
              }

              .container {
                width: 94vw;
              }
            }
          </style>
        </head>

        <body>
          <main class="container">

            <!-- Clock -->
            <div class="card clock-card">
              <div class="clock" id="clock">00:00</div>
            </div>

            <!-- Date -->
            <div class="card date-card">
              <div class="date" id="date"></div>
            </div>

            <!-- Search -->
            <div class="search-card">
              <form class="search"
                    action="https://duckduckgo.com/"
                    method="GET">
                <span class="search-icon">›</span>
                <input
                  type="text"
                  name="q"
                  placeholder="Search the web..."
                  autocomplete="off"
                  autofocus
                  id="search"
                >
              </form>
            </div>

            <!-- Shortcuts -->
            <nav class="shortcuts">

              <a class="shortcut" href="https://github.com/pimkoter">
                <span class="shortcut-icon">GH</span>
                GitHub
              </a>

              <a class="shortcut" href="https://youtube.com">
                <span class="shortcut-icon">YT</span>
                YouTube
              </a>

              <a class="shortcut" href="https://eenetwork.notion.site/EE-Network-1d7e16c224e140fd825b068cf5f87286#3d3002c47e6d80efb518e02d889872b0">
                <span class="shortcut-icon">RD</span>
                EE-net
              </a>

              <a class="shortcut" href="https://brightspace.tudelft.nl">
                <span class="shortcut-icon">HN</span>
                Brightspace
              </a>

              <a class="shortcut" href="https://app.grasple.com/#/courses">
                <span class="shortcut-icon">GM</span>
                Grasple
              </a>

            </nav>
          </main>

          <script>
            function updateClock() {
              const now = new Date();

              document.getElementById("clock").textContent =
                now.toLocaleTimeString("en-GB", {
                  hour: "2-digit",
                  minute: "2-digit",
                  hour12: false
                });

              document.getElementById("date").textContent =
                now.toLocaleDateString("en-GB", {
                  weekday: "long",
                  day: "2-digit",
                  month: "long",
                  year: "numeric"
                });
            }

            updateClock();
            setInterval(updateClock, 1000);

            document.addEventListener("keydown", (event) => {
              if (event.key === "/" &&
                  document.activeElement.tagName !== "INPUT") {
                event.preventDefault();
                document.getElementById("search").focus();
              }
            });
          </script>
        </body>
        </html>
      '';
    in
    {
      packages = {
        qutebrowser = inputs.wrappers.lib.wrapPackage {
          inherit pkgs;
          package = pkgs.qutebrowser;
          flags = {
            "-C" = pkgs.writeText "config.py" /* PYTHON */ ''
              # Darkmode
              c.colors.webpage.darkmode.enabled = True
              c.colors.webpage.darkmode.algorithm = 'lightness-cielab'
              c.colors.webpage.darkmode.policy.images = 'never'
              c.colors.webpage.preferred_color_scheme = 'dark'
              config.set('colors.webpage.darkmode.enabled', False, 'file://*')

              # Font
              c.fonts.default_family = "JetBrains Mono"

              # Ad blocker
              c.content.blocking.enabled = True;

              # Tab settings
              c.tabs.position = "left"
              c.tabs.width = 125
              c.tabs.padding = {
                  "top": 8,
                  "bottom": 8,
                  "left": 5,
                  "right": 5
              }

              # Add default bangs for certain apps
              c.url.searchengines = {
                'DEFAULT': 'https://duckduckgo.com/?q={}',
                'yt': 'https://youtube.com/results?/search_query={}',
                'gh': 'https://github.com/search?o=desc&q={}&s=stars',
              };

              # Allow clipboard copying
              c.content.javascript.clipboard = "access"

              # Add yu keybind for yanking url
              c.aliases['yu'] = 'yank url'

              # Unbind passthrough mode
              config.unbind('<Ctrl-v>')

              # Allow PDF rendering
              c.content.pdfjs = True

              # Hints config
              config.bind('f', "set hints.chars 'qweruiop' ;; hint")
              config.bind('t', "set hints.chars 'qwfpluy;' ;; hint")

              # Theming
              c.colors.webpage.bg = "${colorPalette.b00}"

              c.colors.completion.fg = "${colorPalette.b05}"
              c.colors.completion.odd.bg = "${colorPalette.b00}"
              c.colors.completion.even.bg = "${colorPalette.b01}"
              c.colors.completion.category.fg = "${colorPalette.b0D}"
              c.colors.completion.category.bg = "${colorPalette.b02}"
              c.colors.completion.category.border.top = "${colorPalette.b03}"
              c.colors.completion.category.border.bottom = "${colorPalette.b03}"
              c.colors.completion.item.selected.fg = "${colorPalette.b00}"
              c.colors.completion.item.selected.bg = "${colorPalette.b0D}"
              c.colors.completion.item.selected.border.top = "${colorPalette.b0D}"
              c.colors.completion.item.selected.border.bottom = "${colorPalette.b0D}"
              c.colors.completion.match.fg = "${colorPalette.b0B}"
              c.colors.completion.scrollbar.bg = "${colorPalette.b01}"
              c.colors.completion.scrollbar.fg = "${colorPalette.b04}"

              c.colors.statusbar.normal.bg = "${colorPalette.b01}"
              c.colors.statusbar.normal.fg = "${colorPalette.b05}"

              c.colors.statusbar.insert.bg = "${colorPalette.b0B}"
              c.colors.statusbar.insert.fg = "${colorPalette.b00}"

              c.colors.statusbar.command.bg = "${colorPalette.b01}"
              c.colors.statusbar.command.fg = "${colorPalette.b05}"

              c.colors.statusbar.caret.bg = "${colorPalette.b0E}"
              c.colors.statusbar.caret.fg = "${colorPalette.b00}"

              c.colors.statusbar.passthrough.bg = "${colorPalette.b0C}"
              c.colors.statusbar.passthrough.fg = "${colorPalette.b00}"

              c.colors.statusbar.url.success.https.fg = "${colorPalette.b0B}"
              c.colors.statusbar.url.error.fg = "${colorPalette.b08}"
              c.colors.statusbar.url.hover.fg = "${colorPalette.b0D}"

              c.colors.tabs.bar.bg = "${colorPalette.b01}"

              c.colors.tabs.even.bg = "${colorPalette.b01}"
              c.colors.tabs.even.fg = "${colorPalette.b05}"

              c.colors.tabs.odd.bg = "${colorPalette.b00}"
              c.colors.tabs.odd.fg = "${colorPalette.b05}"

              c.colors.tabs.selected.even.bg = "${colorPalette.b0D}"
              c.colors.tabs.selected.even.fg = "${colorPalette.b00}"

              c.colors.tabs.selected.odd.bg = "${colorPalette.b0D}"
              c.colors.tabs.selected.odd.fg = "${colorPalette.b00}"

              c.colors.tabs.indicator.start = "${colorPalette.b0B}"
              c.colors.tabs.indicator.stop = "${colorPalette.b0C}"
              c.colors.tabs.indicator.error = "${colorPalette.b08}"

              c.colors.hints.bg = "${colorPalette.b0A}"
              c.colors.hints.fg = "${colorPalette.b00}"
              c.colors.hints.match.fg = "${colorPalette.b08}"

              c.colors.contextmenu.menu.bg = "${colorPalette.b01}"
              c.colors.contextmenu.menu.fg = "${colorPalette.b05}"
              c.colors.contextmenu.selected.bg = "${colorPalette.b0D}"
              c.colors.contextmenu.selected.fg = "${colorPalette.b00}"

              c.colors.downloads.bar.bg = "${colorPalette.b01}"
              c.colors.downloads.start.bg = "${colorPalette.b0D}"
              c.colors.downloads.start.fg = "${colorPalette.b00}"
              c.colors.downloads.stop.bg = "${colorPalette.b0B}"
              c.colors.downloads.stop.fg = "${colorPalette.b00}"
              c.colors.downloads.error.bg = "${colorPalette.b08}"
              c.colors.downloads.error.fg = "${colorPalette.b00}"

              c.colors.messages.info.bg = "${colorPalette.b0D}"
              c.colors.messages.info.fg = "${colorPalette.b00}"

              c.colors.messages.warning.bg = "${colorPalette.b0A}"
              c.colors.messages.warning.fg = "${colorPalette.b00}"

              c.colors.messages.error.bg = "${colorPalette.b08}"
              c.colors.messages.error.fg = "${colorPalette.b00}"

              # Startup page
              c.url.start_pages = ["file://${startpage}"]
              c.url.default_page = "file://${startpage}"

              # Allow search widget to actually search
              c.content.local_content_can_access_remote_urls = True

              # Disable 'old browser warnings'
              ua = "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/${version} Safari/537.36"
              config.set('content.headers.user_agent', ua, 'https://*.tudelft.nl/*')

              # Disable 'welcome page' on first launch
              config.set('content.mute', True, 'qute://*')
            '';
          };
        };
      };
    };
}
