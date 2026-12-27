import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland

PopupWindow {
    id: root

    property bool open: false
    visible: open || body.opacity > 0

    required property var anchorItem
    property color background
    property int contentWidth: 300
    default property alias content: column.data

    function toggle() {
        open = !open;
    }

    anchor.item: anchorItem
    anchor.rect.x: (anchorItem.width - implicitWidth) / 2
    anchor.rect.y: anchorItem.height

    implicitWidth: contentWidth + 24
    implicitHeight: column.implicitHeight + 28

    color: "transparent"

    Item {
        id: body

        property real reveal: 0

        focus: true
        Keys.onEscapePressed: root.open = false

        anchors.horizontalCenter: parent.horizontalCenter
        width: root.contentWidth
        height: (column.implicitHeight + 16) * reveal
        clip: true
        opacity: 0
        scale: 0.7
        transformOrigin: Item.Top

        states: State {
            name: "open"
            when: root.open
            PropertyChanges {
                body.reveal: 1
                body.scale: 1
                body.opacity: 1
            }
        }

        transitions: [
            Transition {
                to: "open"
                NumberAnimation {
                    properties: "reveal,opacity"
                    duration: 280
                    easing.type: Easing.OutCubic
                }
                NumberAnimation {
                    property: "scale"
                    duration: 280
                    easing.type: Easing.OutBack
                }
            },
            Transition {
                from: "open"
                NumberAnimation {
                    properties: "reveal,opacity,scale"
                    duration: 150
                    easing.type: Easing.InCubic
                }
            }
        ]

        Rectangle {
            anchors.fill: parent
            color: root.background
            radius: 16
        }

        ColumnLayout {
            id: column
            x: 8
            y: 8
            width: parent.width - 16
            spacing: 4
        }
    }

    onOpenChanged: Qt.callLater(() => focusGrab.active = root.open)

    HyprlandFocusGrab {
        id: focusGrab
        windows: [root]
        onCleared: root.open = false
    }
}
