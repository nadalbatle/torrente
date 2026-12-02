import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

// A small icon (and optional label) button for the window's top bar.
Rectangle {
    id: button
    property string icon: ""
    property string text: ""
    property string tip: ""
    property bool active: true
    signal clicked()

    implicitWidth: row.implicitWidth + 14
    implicitHeight: 26
    radius: 6
    color: hover.hovered && active ? theme.hover : "transparent"
    opacity: active ? 1 : 0.4
    Layout.leftMargin: 4

    Row {
        id: row
        anchors.centerIn: parent
        spacing: 6
        Label {
            textFormat: Text.PlainText
            text: button.icon
            color: theme.foreground
            font.pixelSize: 15
            anchors.verticalCenter: parent.verticalCenter
        }
        Label {
            textFormat: Text.PlainText
            visible: button.text !== ""
            text: button.text
            color: theme.dim
            font.pixelSize: 12
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    HoverHandler { id: hover; cursorShape: button.active ? Qt.PointingHandCursor : Qt.ArrowCursor }
    TapHandler { enabled: button.active; onTapped: button.clicked() }
    ToolTip.visible: hover.hovered && button.tip !== ""
    ToolTip.text: button.tip
    ToolTip.delay: 400
}
