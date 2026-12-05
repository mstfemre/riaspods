import QtQuick
import QtQuick.Controls as Controls

Controls.AbstractButton {
    id: control

    implicitWidth: 32
    implicitHeight: 26
    hoverEnabled: true
    focusPolicy: Qt.StrongFocus
    Accessible.name: qsTr("Hide to tray")
    Controls.ToolTip.text: Accessible.name
    Controls.ToolTip.visible: hovered || visualFocus
    Controls.ToolTip.delay: 450

    background: Rectangle {
        radius: 7
        color: control.down ? "#36ffffff" : control.hovered ? "#23ffffff" : "#12ffffff"
        border.width: control.visualFocus ? 1 : 0
        border.color: "#dcffffff"
    }

    contentItem: Item {
        Canvas {
            anchors.centerIn: parent
            width: 16
            height: 16
            onPaint: {
                const ctx = getContext("2d")
                ctx.clearRect(0, 0, width, height)
                ctx.lineWidth = 1.5
                ctx.lineCap = "round"
                ctx.lineJoin = "round"
                ctx.strokeStyle = "#eeeeef"
                ctx.beginPath()
                ctx.moveTo(8, 2)
                ctx.lineTo(8, 9)
                ctx.moveTo(5, 6)
                ctx.lineTo(8, 9)
                ctx.lineTo(11, 6)
                ctx.moveTo(2, 10)
                ctx.lineTo(2, 13)
                ctx.lineTo(14, 13)
                ctx.lineTo(14, 10)
                ctx.stroke()
            }
        }
    }
}
