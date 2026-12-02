{
  flake.modules.homeManager.files =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        nemo-with-extensions

        # Thumbnails
        # Videos
        ffmpeg-headless
        ffmpegthumbnailer
        # Images
        gdk-pixbuf # General
        libheif.bin # HEIF
        libheif.out # HEIF
        libjxl # JXL (JPEG XL)
        webp-pixbuf-loader # WebP

        # 3D models
        f3d
      ];

      xdg.mimeApps.defaultApplications = {
        "inode/directory" = [ "nemo.desktop" ];
        "application/x-gnome-saved-search" = [ "nemo.desktop" ];
      };
    };
}
