import QtQuick
import QtQuick.Controls

Column {
    id: root
    anchors.centerIn: parent
    width: parent.width * 0.7
    height: parent.height * 0.8

    CustomRectangle {
        id: header
        width: root.width
        height: root.height * 0.117
        ractText: "CUT PLAN DETAILS"
        topRightRadius: 20
        topLeftRadius: 20
        color: "#4D4D4D"
    }

    MenuArea {
        width: root.width
        height: root.height * 0.705
    }

    BottomArea {
        width: root.width
        height: root.height * 0.178
        bottomLeftRadius: 20
        bottomRightRadius: 20
    }
}
