import QtQuick

Rectangle{
    id: rect
    property alias  ractText: rectTextArea.text
    property alias  rectWidth: rect.width
    property alias  rectHeight: rect.height
    property var activeInput: null
    Text {
        id: rectTextArea
        text: qsTr(rectText)
        font.bold: true
        font.pixelSize: parent.height / 3
        color: "#CFCFCF"
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.leftMargin: 20
    }
}
