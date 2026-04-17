import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Controls.Basic

SpinBox {
    id: control

    validator: RegularExpressionValidator {
        regularExpression: /^\d*\.?\d*$/
    }
    contentItem: TextInput {
        id: textInput
        text: control.textFromValue(control.value, control.locale)
         validator: control.validator

        anchors.left: parent.left
        anchors.right: parent.right
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        anchors.leftMargin: control.down.indicator.width
        anchors.rightMargin: control.up.indicator.width

        onAccepted: {
            let val = parseInt(text)
            if (!isNaN(val)) {
                control.value = Math.max(control.from, Math.min(val, control.to))
            }
        }
    }


    down.indicator: Rectangle {
        width: control.width * 0.25
        height: control.height
        anchors.left: parent.left
        color: control.down.pressed ? "#f6b235" : "#e0e0e0"
        Text { text: "—"; anchors.centerIn: parent }
    }

    up.indicator: Rectangle {
        width: control.width * 0.25
        height: control.height
        anchors.right: parent.right
        color: control.up.pressed ? "#f6b235" : "#e0e0e0"
        Text { text: "+"; anchors.centerIn: parent }

    }
}

