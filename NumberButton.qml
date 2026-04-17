import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

Button {
    id: custBtn

    property string btnText: "BTN"
    signal sendValue(string value)

    property color hoverColor: "#FFB366"
    property color startColor: "#4D4D4D"
    property color endColor: "#3C3C3C"

    property string fontFamily: "Arial"
    property int fontWeight: Font.Bold

    Layout.fillWidth: true
    Layout.fillHeight: true
    Layout.preferredWidth: 70
    Layout.preferredHeight: 50

    property int fontSize: height * 0.3

    hoverEnabled: true

    onClicked: {
        sendValue(btnText)
    }

    background: Rectangle {
        anchors.fill: parent
        radius: 6

        border.width: custBtn.hovered ? 2 : 0
        border.color: custBtn.hoverColor

        gradient: Gradient {
            GradientStop { position: 0.0; color: custBtn.startColor }
            GradientStop { position: 1.0; color: custBtn.endColor }
        }
    }

    contentItem: Text {
        text: custBtn.btnText
        anchors.fill: parent
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter

        font.family: custBtn.fontFamily
        font.pixelSize: custBtn.fontSize
        font.weight: custBtn.fontWeight
        color: "#FFFFFF"
    }
}
