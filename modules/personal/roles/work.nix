{ self, inputs, ... }:
{
  flake.homeModules.role-work =
    { pkgs, lib, ... }:
    let
      claude-code = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.claude-code;
      claude-personal = pkgs.writeShellScriptBin "claude-personal" ''
        export CLAUDE_CONFIG_DIR="$HOME/.claude-personal"
        exec ${claude-code}/bin/claude "$@"
      '';
    in
    {
      imports = [
        self.homeModules.cluster-admin
        self.homeModules.firefox
      ];

      home.packages =
        with pkgs;
        [
          awscli2
          claude-code
          claude-personal
          inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.codex
          inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.opencode
          ollama
          basedpyright
          rustup
          nixd
          vscode-json-languageserver
          nodejs_24
          scrcpy
          proton-vpn
          sentry-cli
        ]
        ++ (lib.lists.optionals pkgs.stdenv.hostPlatform.isLinux [
          httpie-desktop
          libreoffice
          hunspell
          hunspellDicts.en_US
          hunspellDicts.ru_RU
          bubblewrap
        ])
        ++ (lib.lists.optionals pkgs.stdenv.hostPlatform.isDarwin [
          swiftlint
          xcbeautify
          swift-format
        ]);
    };

  flake.nixosModules.role-work =
    { pkgs, config, ... }:
    {
      imports = [
        self.nixosModules.docker
        self.nixosModules.printing
        self.nixosModules.flatpak
      ];

      home-manager.sharedModules = [ self.homeModules.role-work ];

      # Android development
      users.users.${config.personal.user.name}.extraGroups = [
        "adbusers"
        "kvm"
      ];
      environment.systemPackages = [
        pkgs.android-studio
        pkgs.android-tools
      ];

      services.flatpak.packages = [
        "com.slack.Slack"
      ];
    };

  flake.darwinModules.role-work =
    { ... }:
    {
      imports = [ self.darwinModules.firefox ];

      home-manager.sharedModules = [ self.homeModules.role-work ];

      homebrew.masApps = {
        AppleDeveloper = 640199958;
        TestFlight = 899247664;
      };
      homebrew.brews = [ "xcode-build-server" ];
      homebrew.casks = [
        "figma"
        "google-chrome"
        "notion"
        "slack"
        "zoom"
        "httpie-desktop"
        "sf-symbols"
        "android-studio"
        "android-platform-tools"
        "proxyman"
        "claude"
      ];
    };
}
