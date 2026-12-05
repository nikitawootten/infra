{ ... }:
{
  flake.nixosModules.homelab-sonarr =
    { lib, config, ... }:
    let
      cfg = config.homelab.media.sonarr;
      kanidmGroup = "sonarr_users";
      serviceUrl = "http://127.0.0.1:8989";
    in
    {
      options.homelab.media.sonarr = config.lib.homelab.mkServiceOptionSet "Sonarr" "sonarr" cfg;

      config = lib.mkIf cfg.enable {
        homelab.criticalServices = [ "sonarr" ];

        services.sonarr = {
          enable = true;
          group = config.homelab.media.group;
          settings.auth.method = "External";
        };

        services.nginx.virtualHosts.${cfg.domain} = {
          forceSSL = true;
          useACMEHost = config.homelab.domain;
          locations."/" = {
            proxyPass = serviceUrl;
            proxyWebsockets = true;
            recommendedProxySettings = true;
          };
        };
        services.oauth2-proxy.nginx.virtualHosts.${cfg.domain} = {
          allowed_groups = [ kanidmGroup ];
        };
        homelab.infra.oauth2-proxy.groups = [ kanidmGroup ];

        homelab.media.managementHomepageConfig.${cfg.name} = {
          priority = lib.mkDefault 3;
          config = {
            description = "TV show download manager";
            href = cfg.url;
            icon = "sonarr.png";
            siteMonitor = serviceUrl;
            widget = {
              type = "sonarr";
              url = serviceUrl;
              key = "{{HOMEPAGE_VAR_SONARR_API_KEY}}";
            };
          };
        };
      };
    };
}
