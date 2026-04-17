import QtQuick
import QtQuick.Controls

Item {
    id: root

    property string title: ""
    property alias textColor: titleLabel.color
    property alias borderColor: borderBox.border.color
    property alias toolTextWidth: borderBox.width
    property alias toolTextHeight: borderBox.height
    property alias fontSize: titleLabel.font.pixelSize
    property bool borderColorShow: true

    signal buttonClicked()

    implicitWidth: borderBox.width
    implicitHeight: borderBox.height

    Rectangle {
        id: borderBox
        anchors.fill: parent
        border.width: 2
        border.color: "#868686"
        color: "transparent"

        MouseArea {
            id: areaClicked
            anchors.fill: parent
            visible: root.borderColorShow

            onClicked: {
                root.buttonClicked()
            }
        }
    }

    Label {
        id: titleLabel
        text: root.title
        anchors.left: borderBox.left
        anchors.leftMargin: 15
        anchors.verticalCenter: borderBox.top

        background: Rectangle {
            color: "white"
        }
    }
}