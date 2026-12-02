{ ... }:
{
  flake.nixosModules.homelab-immich =
    { config, lib, ... }:
    let
      cfg = config.homelab.household.immich;
      kanidmGroup = "immich_users";
      kanidmAdminGroup = "immich_admins";
      kanidmGroups = [
        kanidmGroup
        kanidmAdminGroup
      ];
      groupsClaim = "immich_role";
      clientId = "immich";
    in
    {
      options.homelab.household.immich = config.lib.homelab.mkServiceOptionSet "Immich" "immich" cfg // {
        clientSecretFile = lib.mkOption {
          type = lib.types.path;
          description = "File containing the Immich client secret";
        };
      };

      config = lib.mkIf cfg.enable {
        services.immich = {
          enable = true;
          settings = {
            server.externalDomain = cfg.url;
            oauth = {
              enabled = true;
              autoLaunch = true;
              autoRegister = true;
              inherit clientId;
              clientSecret._secret = cfg.clientSecretFile;
              issuerUrl = "https://${config.homelab.infra.kanidm.domain}/oauth2/openid/${clientId}";
              scope = "openid profile email ${groupsClaim}";
              signingAlgorithm = "RS256";
              storageLabelClaim = "preferred_username";
            };
          };
          mediaLocation = "${config.homelab.media.mediaRoot}/immich";
          accelerationDevices = null;
        };

        services.nginx.virtualHosts.${cfg.domain} = {
          forceSSL = true;
          useACMEHost = config.homelab.domain;
          locations."/" = {
            proxyPass = "http://[::1]:${toString config.services.immich.port}";
            recommendedProxySettings = true;
          };
        };

        services.kanidm.provision.groups.${kanidmGroup} = {
          overwriteMembers = false;
        };
        services.kanidm.provision.groups.${kanidmAdminGroup} = {
          overwriteMembers = false;
        };
        services.kanidm.provision.systems.oauth2.${clientId} = {
          displayName = cfg.name;
          originUrl = [
            "${cfg.url}/auth/login"
            "${cfg.url}/user-settings"
            "app.immich:///oauth-callback"
          ];
          originLanding = cfg.url;
          preferShortUsername = true;
          basicSecretFile = cfg.clientSecretFile;
          scopeMaps = lib.genAttrs kanidmGroups (group: [
            "email"
            "openid"
            "profile"
            groupsClaim
          ]);
          claimMaps.${groupsClaim} = {
            joinType = "array";
            valuesByGroup = {
              ${kanidmGroup} = [ "user" ];
              ${kanidmAdminGroup} = [ "admin" ];
            };
          };
          # immich requires RS256
          enableLegacyCrypto = true;
        };

        homelab.household.homepageConfig.${cfg.name} = {
          priority = lib.mkDefault 7;
          config = {
            description = "Photo and video backup";
            href = cfg.url;
            icon = "immich.png";
            siteMonitor = cfg.url;
          };
        };
      };
    };
}
