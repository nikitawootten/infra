{ self, ... }:
{
  flake.homeModules.role-security =
    { pkgs, lib, ... }:
    {
      home.packages =
        with pkgs;
        [
          nmap
          sqlmap
          dbeaver-bin
        ]
        ++ lib.lists.optionals pkgs.stdenv.hostPlatform.isLinux (
          with pkgs;
          [
            burpsuite
            aircrack-ng
            macchanger
            kismet
            iw
            hashcat
            ghidra
          ]
        );
      # Fix font rendering for burpsuite
      home.sessionVariables._JAVA_OPTIONS = "-Dawt.useSystemAAFontSettings=lcd";
    };

  flake.nixosModules.role-security =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    {
      home-manager.sharedModules = [ self.homeModules.role-security ];

      users.users.${config.personal.user.name}.extraGroups = [ "wireshark" ];
      programs.wireshark.enable = lib.mkForce true;
      programs.wireshark.package = lib.mkDefault pkgs.wireshark;
    };

  flake.darwinModules.role-security =
    { ... }:
    {
      home-manager.sharedModules = [ self.homeModules.role-security ];

      homebrew.brews = [ "ipsw" ];
    };
}
