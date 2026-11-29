// SHOWPIC POP-UP : a picture in the corner of the screen you are on, with a box she can type her answer into.
// embedded-by-n, 23 November 2026: "can you please make the pic pop up in the corner of the screen i am currently on with
// a chat i can tyoe intoand then it closes so i can go back to what i am doing with disturbed."
// It does not take the keyboard by itself (her cursor stays where it is). Click the box to type; Enter sends and
// closes; Esc closes without an answer. Run by `showpic`, not by hand.
import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import QtQuick

ShellRoot {
    id: root
    readonly property string pic: Quickshell.env("SHOWPIC_FILE") || ""
    readonly property string question: Quickshell.env("SHOWPIC_Q") || "What do you think?"
    readonly property string outPath: Quickshell.env("SHOWPIC_OUT") || "/tmp/showpic-answer.txt"
    readonly property string outputName: Quickshell.env("SHOWPIC_OUTPUT") || ""
    readonly property int maxMinutes: parseInt(Quickshell.env("SHOWPIC_MINUTES") || "30")
    property bool done: false

    function finish(answer) {
        if (done) return;
        done = true;
        saver.command = ["sh", "-c", "printf '%s' \"$1\" > \"$2\"", "sh", answer, outPath];
        saver.running = true;
    }

    Process { id: saver; onExited: Qt.quit() }
    Timer { interval: root.maxMinutes * 60000; running: true; onTriggered: root.finish("") }

    PanelWindow {
        id: pop
        screen: {
            for (var i = 0; i < Quickshell.screens.length; i++)
                if (Quickshell.screens[i].name === root.outputName) return Quickshell.screens[i];
            return Quickshell.screens[0];
        }
        anchors { bottom: true; right: true }
        margins { bottom: 28; right: 28 }
        implicitWidth: 560
        implicitHeight: card.implicitHeight
        color: "transparent"
        exclusiveZone: 0
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.OnDemand
        WlrLayershell.namespace: "showpic"

        Rectangle {
            id: card
            width: parent.width
            implicitHeight: col.implicitHeight + 28
            color: "#090909"
            radius: 18
            border.color: "#ff4fcf"
            border.width: 3

            Column {
                id: col
                x: 14; y: 14
                width: parent.width - 28
                spacing: 10

                Row {
                    width: parent.width
                    Text {
                        width: parent.width - 28
                        text: root.question
                        color: "#ffd6f2"
                        font.pixelSize: 15
                        font.bold: true
                        wrapMode: Text.WordWrap
                    }
                    Text {
                        text: "×"; color: "#ff4fcf"; font.pixelSize: 22
                        MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: root.finish("") }
                    }
                }

                Image {
                    id: img
                    source: root.pic ? "file://" + root.pic : ""
                    width: parent.width
                    height: Math.min(420, sourceSize.height > 0 ? width * sourceSize.height / sourceSize.width : 300)
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    asynchronous: true
                }

                Rectangle {
                    width: parent.width
                    height: 40
                    radius: 20
                    color: "#1a1020"
                    border.color: field.activeFocus ? "#ff4fcf" : "#8a5fd0"
                    border.width: 2
                    TextInput {
                        id: field
                        anchors { fill: parent; leftMargin: 16; rightMargin: 16 }
                        verticalAlignment: TextInput.AlignVCenter
                        color: "#ffffff"
                        font.pixelSize: 15
                        clip: true
                        Keys.onReturnPressed: root.finish(text)
                        Keys.onEnterPressed: root.finish(text)
                        Keys.onEscapePressed: root.finish("")
                    }
                    Text {
                        anchors { fill: parent; leftMargin: 16 }
                        verticalAlignment: Text.AlignVCenter
                        visible: field.text.length === 0 && !field.activeFocus
                        text: "click here and type · Enter sends · Esc closes"
                        color: "#7fbf8f"
                        font.pixelSize: 13
                    }
                    MouseArea { anchors.fill: parent; cursorShape: Qt.IBeamCursor; onClicked: field.forceActiveFocus() }
                }
            }
        }
    }
}
