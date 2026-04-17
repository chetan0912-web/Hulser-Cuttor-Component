import QtQuick
import QtQuick.Controls 2.2

Rectangle {
    id: labelRect
    anchors.fill: parent
    anchors.margins: 20
    clip: true
    color: "transparent"

    property alias inputItem: editArea
    property alias textNum: editArea.text
    property var numPad

    signal pressed()

    MouseArea {
        anchors.fill: parent
        onPressed: {
            editArea.forceActiveFocus()
            labelRect.pressed()
                numPad.open()
        }
    }

    TextField {
        id: editArea
        placeholderText: "0.0"
        placeholderTextColor: "#000000"
        background: null
        width: parent.width - mmText.width - labelRect.anchors.margins
        font.pixelSize: parent.width / 12
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: 5

        onActiveFocusChanged: {
            if (activeFocus) {
                menuArea.activeInput = labelRect;
            }
        }
        MouseArea {
            anchors.fill: parent
            onPressed: {
                editArea.forceActiveFocus()
                labelRect.pressed()
                    numPad.open()
            }
        }

        validator: DoubleValidator {
            bottom: 0
            decimals: 2
            notation: DoubleValidator.StandardNotation
        }
    }

    Text {
        id: mmText
        text: qsTr("mm")
        font.pixelSize: editArea.font.pixelSize
        anchors.verticalCenter: parent.verticalCenter
        anchors.right: parent.right
        anchors.margins: 8
    }
}
