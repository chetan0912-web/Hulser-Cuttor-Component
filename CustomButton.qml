import QtQuick
import QtQuick.Controls.Basic

Button {
    id: customButton

    property alias buttonText:customButton.text
    property bool selected: false
    background: Rectangle {
        anchors.fill: parent
        radius: 10
        color: customButton.pressed ? "#f6b235" : "white"
    }

    implicitHeight: parent.height / 2
    implicitWidth: height * 1.8
}
