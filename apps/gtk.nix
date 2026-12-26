# Makes the top-bar smaller :)
{
  gtk = {
    enable = true;

    gtk3.extraCss = ''
      /* Compact GTK 3 window header bars */
      headerbar {
        min-height: 28px;
        padding-top: 0;
        padding-bottom: 0;
      }

      headerbar button {
        min-height: 24px;
        min-width: 24px;
        padding: 0;
      }

      .default-decoration {
        min-height: 24px;
        padding: 2px;
      }
    '';

    gtk4.extraCss = ''
      /* Compact GTK 4 window header bars */
      headerbar {
        min-height: 28px;
        padding-top: 0;
        padding-bottom: 0;
      }

      headerbar button {
        min-height: 24px;
        min-width: 24px;
        padding: 0;
      }
    '';
  };
}
