# Split-Flap Board

A KDE Plasma 6 desktop widget with animated flip tiles for the time, date, and seconds.

## Install

Download `split-flap-board.plasmoid` from this repository. In Plasma, open **Add Widgets → Get New Widgets → Install Widget From Local File**, then select the downloaded package and add **Split-Flap Board**.

To upgrade an existing installation, run this from the directory containing the package:

```bash
kpackagetool6 -t Plasma/Applet -u ./split-flap-board.plasmoid
```

## Appearance

Right-click the widget and open **Configure Split-Flap Board → Appearance**. You can switch between 12-hour and 24-hour time, hide the weekday, date, or seconds, and disable flip animations. Use **Extra background transparency** to reveal more of your wallpaper and **Line transparency** to fade or hide the borders, divider, and tile seams independently.

Choose **Tile font** to use the system default or one of the bundled fonts: Chakra Petch Bold, Orbitron Bold, or Barlow Condensed Bold. Their licenses are included in `split-flap-board/contents/fonts/`.

Themes include Teal, Amber, Midnight, Wallpaper Accent, AMOLED Black, and Glass. For Wallpaper Accent, select **From current wallpaper** in Plasma's Colors settings. If Modern Clock is installed, Split-Flap Board uses its Anurati font for the weekday heading.

The widget source is in `split-flap-board/`.
