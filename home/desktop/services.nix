{
  config,
  inputs,
  lib,
  osConfig,
  pkgs,
  ...
}:
let
  inherit (lib.meta) getExe getExe';
  inherit (lib.modules) mkIf;
in
{
  services = {
    easyeffects = {
      enable = true;
      preset =
        if osConfig.myOptions.isLaptop then
          "Advanced Auto Gain"
        else
          "Bass Enhancing + Perfect EQ - Low Latency";
    };
    udiskie.enable = true;
    wl-clip-persist.enable = true;
  };

  systemd.user.services = {
    easyeffects.Unit.After = [ "dms.service" ];
    fumon = {
      Unit = {
        PartOf = [ "graphical-session.target" ];
        After = [ "graphical-session.target" ];
      };
      Service = {
        ExecStart = "${getExe' osConfig.programs.uwsm.package "fumon"}";
        Restart = "on-failure";
      };
      Install.WantedBy = [ "graphical-session.target" ];
    };
    slack = {
      Unit = {
        PartOf = [ "graphical-session.target" ];
        After = [
          "graphical-session.target"
          "dms.service"
        ];
      };
      Service = {
        ExecStart = "${getExe pkgs.slack} --startup";
        Restart = "on-failure";
      };
      Install.WantedBy = [ "graphical-session.target" ];
    };
    steam = mkIf (osConfig.myOptions.enableGaming && !osConfig.myOptions.isLaptop) {
      Unit = {
        PartOf = [ "graphical-session.target" ];
        After = [
          "graphical-session.target"
          "dms.service"
        ];
      };
      Service = {
        ExecStart = "${getExe osConfig.programs.steam.package} -silent";
        Restart = "on-failure";
      };
      Install.WantedBy = [ "graphical-session.target" ];
    };
    vesktop = mkIf (osConfig.myOptions.enableGaming && !osConfig.myOptions.isLaptop) {
      Unit = {
        PartOf = [ "graphical-session.target" ];
        After = [
          "graphical-session.target"
          "dms.service"
        ];
      };
      Service = {
        ExecStart = "${getExe config.programs.vesktop.package} --start-minimized";
        Restart = "on-failure";
      };
      Install.WantedBy = [ "graphical-session.target" ];
    };
  };

  xdg = {
    configFile."easyeffectsrc".text = ''
      [UiSettings]
      ColorScheme=DankMatugen
    '';
    dataFile = {
      "easyeffects/irs".source = "${inputs.easyeffects-presets}/irs";
      "easyeffects/output/Advanced Auto Gain.json".source =
        "${inputs.easyeffects-presets}/Advanced Auto Gain.json";
      "easyeffects/output/Bass Enhancing + Perfect EQ - Low Latency.json".source =
        "${inputs.easyeffects-presets}/Bass Enhancing + Perfect EQ - Low Latency.json";
    };

    desktopEntries."uuctl" = {
      name = "uuctl";
      genericName = "User unit manager";
      comment = "Select and perform actions on user systemd units";
      exec = "uuctl dms dmenu -p uuctl";
      icon = "applications-system";
      terminal = false;
      type = "Application";
      categories = [
        "Utility"
        "Settings"
      ];
    };
  };
}
