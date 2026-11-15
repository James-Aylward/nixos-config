_: {
  flake.homeModules.media =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    {
      home.packages = with pkgs; [
        slskd
        beets
        yt-dlp
        imagemagick
      ];

      # Music daemon, with library as music dir
      #services.mpd = {
      #  enable = true;
      #  musicDirectory = "${config.home.homeDirectory}/Music";
      #  extraConfig = ''
      #    audio_output {
      #      type "pipewire"
      #      name "PipeWire"
      #    }
      #  '';
      #};

      # Exposes mpd over MPRIS so the media keys (dux-shell ipc mpris) control it
      services.mpd-mpris.enable = true;
    };

}
