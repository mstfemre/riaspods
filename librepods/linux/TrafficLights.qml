import QtQuick 2.15

// macOS-style window controls (red / yellow / green). The symbols appear when the
// pointer is over the group, and the lights turn grey while the window is unfocused.
// The window has a fixed size, so the green light is shown disabled, as macOS does.
Row {
    id: lights
    property bool active: true
    property bool zoomable: false
    signal closeClicked()
    signal minimizeClicked()
    signal zoomClicked()

    spacing: 7
    property bool hovered: hover.hovered
    HoverHandler { id: hover }

    component Light: Rectangle {
        id: light
        property color tint
        property string glyph    // "close", "minimize" or "zoom"
        property color ink
        property bool usable: true
        signal clicked()
        // 13 px (odd) so the centre lands on a pixel and the 1 px strokes stay sharp
        width: 13; height: 13; radius: 6.5
        color: !light.usable ? Qt.rgba(1, 1, 1, 0.16)
             : lights.active || lights.hovered ? tint : Qt.rgba(142/255, 142/255, 147/255, 0.44)
        border.width: 1
        border.color: Qt.rgba(0, 0, 0, 0.18)
        // The symbols are drawn as bars, not font glyphs: "×" and "−" sit off-centre
        // in most fonts.
        Item {
            anchors.fill: parent
            visible: lights.hovered && light.usable
            Rectangle {
                anchors.centerIn: parent
                width: light.glyph === "close" ? 8 : 7
                height: 1.15; radius: 0.5
                antialiasing: true
                color: light.ink
                rotation: light.glyph === "close" ? 45 : 0
            }
            Rectangle {
                visible: light.glyph !== "minimize"
                anchors.centerIn: parent
                width: light.glyph === "close" ? 8 : 7
                height: 1.15; radius: 0.5
                antialiasing: true
                color: light.ink
                rotation: light.glyph === "close" ? -45 : 90
            }
        }
        Rectangle {
            anchors.fill: parent
            radius: parent.radius
            color: "black"
            opacity: tap.pressed && light.usable ? 0.22 : 0
        }
        TapHandler {
            id: tap
            enabled: light.usable
            onTapped: light.clicked()
        }
    }

    Light { tint: "#FF5F57"; ink: "#8c1a10"; glyph: "close"; onClicked: lights.closeClicked() }
    Light { tint: "#FEBC2E"; ink: "#985712"; glyph: "minimize"; onClicked: lights.minimizeClicked() }
    Light { tint: "#28C840"; ink: "#0b650d"; glyph: "zoom"; usable: lights.zoomable; onClicked: lights.zoomClicked() }
}
