import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Popup {
    id: root

    width: 260
    height: 320

    modal: false
    focus: false
    closePolicy: Popup.NoAutoClose
    padding: 0

    property string inputText: ""

    signal moveCursor(int direction)
    signal valueChanged(string text)
    function handleInput(val) {

        let input = menuArea.activeInput.inputItem

        if (val === "◀") {
            moveCursor(-1)
            menuArea.activeInput.inputItem.forceActiveFocus()
            return
        }

        if (val === "▶") {
            moveCursor(1)
            menuArea.activeInput.inputItem.forceActiveFocus()
            return
        }

        if (val === "CLEAR") {
            input.text = ""
        }
        else if (val === "⌫") {
            input.text = input.text.slice(0,-1)
        }
        else if (val === "ENTER") {
            valueChanged(input.text)
            root.close()
            return
        }
        else {
            input.text += val
        }

        input.forceActiveFocus()
    }
    // function handleInput(val) {

    //     let input = menuArea.activeInput.inputItem

    //     if (val === "◀") {
    //         moveCursor(-1)
    //         return
    //     }

    //     if (val === "▶") {
    //         moveCursor(1)
    //         return
    //     }

    //     if (val === "CLEAR") {
    //         input.text = ""
    //     }
    //     else if (val === "⌫") {
    //         input.text = input.text.slice(0,-1)
    //     }
    //     else if (val === "ENTER") {
    //         valueChanged(input.text)
    //         root.close()
    //         return
    //     }
    //     else {
    //         input.text += val
    //     }

    //     input.forceActiveFocus()
    // }

    background: Rectangle {
        color: "#585858"
        radius: 10
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            Layout.fillWidth: true
            height: 30
            color: "#6a6a6a"
            radius: 10

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.SizeAllCursor

                property real startMouseX
                property real startMouseY

                onPressed: {
                    startMouseX = mouseX
                    startMouseY = mouseY
                }

                onPositionChanged: {
                    root.x += mouseX - startMouseX
                    root.y += mouseY - startMouseY
                }
            }

        }

        GridLayout {
            id: numPad
            rows: 5
            columns: 4
            Layout.fillWidth: true
            Layout.fillHeight: true
            anchors.margins: 10

            NumberButton { btnText: "CLEAR"; onSendValue: (v)=> root.handleInput(v) }
            NumberButton { btnText: "◀"; onSendValue: (v)=> root.handleInput(v) }
            NumberButton { btnText: "▶"; onSendValue: (v)=> root.handleInput(v) }
            NumberButton { btnText: "/"; onSendValue: (v)=> root.handleInput(v) }

            NumberButton { btnText: "7"; onSendValue: (v)=> root.handleInput(v) }
            NumberButton { btnText: "8"; onSendValue: (v)=> root.handleInput(v) }
            NumberButton { btnText: "9"; onSendValue: (v)=> root.handleInput(v) }
            NumberButton { btnText: "*"; onSendValue: (v)=> root.handleInput(v) }

            NumberButton { btnText: "4"; onSendValue: (v)=> root.handleInput(v) }
            NumberButton { btnText: "5"; onSendValue: (v)=> root.handleInput(v) }
            NumberButton { btnText: "6"; onSendValue: (v)=> root.handleInput(v) }
            NumberButton { btnText: "-"; onSendValue: (v)=> root.handleInput(v) }

            NumberButton { btnText: "1"; onSendValue: (v)=> root.handleInput(v) }
            NumberButton { btnText: "2"; onSendValue: (v)=> root.handleInput(v) }
            NumberButton { btnText: "3"; onSendValue: (v)=> root.handleInput(v) }
            NumberButton { btnText: "+"; onSendValue: (v)=> root.handleInput(v) }

            NumberButton { btnText: "⌫"; onSendValue: (v)=> root.handleInput(v) }
            NumberButton { btnText: "0"; onSendValue: (v)=> root.handleInput(v) }
            NumberButton { btnText: "."; onSendValue: (v)=> root.handleInput(v) }
            NumberButton { btnText: "ENTER"; onSendValue: (v)=> root.handleInput(v) }
        }
    }
}