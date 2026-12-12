import QtQuick.Controls as QQC
import org.kde.kcmutils as KCM
import org.kde.kirigami as Kirigami

KCM.SimpleKCM {
    property alias cfg_use24Hour: format.checked
    property alias cfg_showWeekday: weekday.checked
    property alias cfg_showDate: dateTile.checked
    property alias cfg_showSeconds: secondsTile.checked
    property alias cfg_animateTiles: animation.checked
    property alias cfg_backgroundTransparency: transparency.value
    property alias cfg_lineTransparency: lines.value
    property alias cfg_tileFont: tileFont.currentIndex
    property alias cfg_colorTheme: theme.currentIndex

    Kirigami.FormLayout {
        QQC.ComboBox {
            id: theme
            Kirigami.FormData.label: i18n("Color theme")
            model: [
                i18n("Teal"),
                i18n("Amber"),
                i18n("Midnight"),
                i18n("Wallpaper Accent"),
                i18n("AMOLED Black"),
                i18n("Glass")
            ]
        }

        QQC.ComboBox {
            id: tileFont
            Kirigami.FormData.label: i18n("Tile font")
            model: [
                i18n("System default"),
                "Chakra Petch Bold",
                "Orbitron Bold",
                "Barlow Condensed Bold"
            ]
        }

        QQC.Slider {
            id: transparency
            Kirigami.FormData.label: i18n("Extra background transparency (%1%)", value)
            from: 0
            to: 100
            stepSize: 1
            snapMode: QQC.Slider.SnapAlways
        }

        QQC.Slider {
            id: lines
            Kirigami.FormData.label: i18n("Line transparency (%1%)", value)
            from: 0
            to: 100
            stepSize: 1
            snapMode: QQC.Slider.SnapAlways
        }

        QQC.CheckBox {
            id: format
            text: i18n("Use 24-hour time")
        }

        QQC.CheckBox {
            id: weekday
            text: i18n("Show weekday heading")
        }

        QQC.CheckBox {
            id: dateTile
            text: i18n("Show date")
        }

        QQC.CheckBox {
            id: secondsTile
            text: i18n("Show seconds")
        }

        QQC.CheckBox {
            id: animation
            text: i18n("Animate tile changes")
        }
    }
}
