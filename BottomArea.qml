import QtQuick

Rectangle{
    id: bottomRect
    property alias  bottomWidth: bottomRect.width
    property alias  bottomHeight: bottomRect.height

    color: "#929393"

    Row{

        height: parent.height
        anchors.right: parent.right
        anchors.rightMargin: 10
        anchors.top: parent.top
        anchors.topMargin: 30
        spacing: 10

        CustomButton{
            id: abbrechenbtn
            buttonText: "ABBRECHEN"


        }

        CustomButton{
            id: okButton
            buttonText: "OKAY"
        }

    }

}
// f6b235
