import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import QtQuick.Dialogs
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM

KCM.SimpleKCM {
    id: page

    property alias cfg_ramColor: ramSwatch.color
    property color cfg_ramColorDefault
    property alias cfg_swapColor: swapSwatch.color
    property color cfg_swapColorDefault
    property alias cfg_gpuColor: gpuSwatch.color
    property color cfg_gpuColorDefault
    property alias cfg_trackColor: trackSwatch.color
    property color cfg_trackColorDefault
    property alias cfg_updateInterval: intervalSpin.value
    property int cfg_updateIntervalDefault
    property alias cfg_barLength: barLengthSpin.value
    property int cfg_barLengthDefault
    property alias cfg_barThickness: barThicknessSpin.value
    property int cfg_barThicknessDefault
    property alias cfg_displayOrientation: orientationCombo.currentIndex
    property int cfg_displayOrientationDefault
    property int cfg_popupWidth
    property int cfg_popupWidthDefault
    property int cfg_popupHeight
    property int cfg_popupHeightDefault

    component ColorRow: RowLayout {
        id: colorRow
        property alias color: swatch.color
        property alias dialog: colorDialog

        Rectangle {
            id: swatch
            width: Kirigami.Units.gridUnit * 1.6
            height: Kirigami.Units.gridUnit * 1.6
            radius: 4
            border.width: 1
            border.color: Kirigami.Theme.disabledTextColor

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: colorDialog.open()
            }
        }

        QQC2.Button {
            text: i18n("Choose…")
            onClicked: colorDialog.open()
        }

        ColorDialog {
            id: colorDialog
            options: ColorDialog.ShowAlphaChannel
            selectedColor: swatch.color
            onAccepted: swatch.color = selectedColor
        }
    }

    Kirigami.FormLayout {
    ColorRow {
        id: ramSwatch
        Kirigami.FormData.label: i18n("RAM used color:")
    }

    ColorRow {
        id: swapSwatch
        Kirigami.FormData.label: i18n("Swap/zram used color:")
    }

    ColorRow {
        id: gpuSwatch
        Kirigami.FormData.label: i18n("GPU VRAM used color:")
    }

    ColorRow {
        id: trackSwatch
        Kirigami.FormData.label: i18n("Unused bar (track) color:")
    }

    QQC2.SpinBox {
        id: intervalSpin
        Kirigami.FormData.label: i18n("Update interval (seconds):")
        from: 1
        to: 60
        stepSize: 1
    }

    QQC2.SpinBox {
        id: barLengthSpin
        Kirigami.FormData.label: i18n("Panel bar length (px):")
        from: 30
        to: 300
        stepSize: 10
    }

    QQC2.SpinBox {
        id: barThicknessSpin
        Kirigami.FormData.label: i18n("Panel bar thickness (px):")
        from: 2
        to: 40
        stepSize: 1
    }

    QQC2.ComboBox {
        id: orientationCombo
        Kirigami.FormData.label: i18n("Bar orientation:")
        textRole: "text"
        valueRole: "value"
        model: [
            { text: i18n("Auto (Follow panel orientation)"), value: 0 },
            { text: i18n("Always Horizontal"), value: 1 },
            { text: i18n("Always Vertical"), value: 2 }
        ]
    }
    }
}
