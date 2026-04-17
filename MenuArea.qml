import QtQuick
import QtQuick.Controls

CustomRectangle {
    id: menuArea

    property alias menuAreaWidth: menuArea.width
    property alias menuAreaHeight: menuArea.height

    signal buttonClicked()
    property var selectedArea: null
    property var activeInput: null
    property var inputFields: [schnittlangeInput, werkstuckdickeInput, werkstucklangeInput, sensormesspositionInput]

    color: "white"

    Column {
        id: menuAreacolumn
        anchors.fill: parent
        anchors.topMargin: 14
        anchors.margins: 10
        spacing: 15

        ToolTextRectangle {
            id: planeArea
            width: parent.width
            height: menuArea.height / 1.9
            title: "Plane 1"
            textColor: "#808080"
            fontSize: parent.width / 60
            borderColor: "#868686"
            borderColorShow: false

            Image {
                width: parent.width / 2
                height: parent.height / 1.2
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                anchors.leftMargin: 20
                source: "qrc:/qml/FigmaComponent/Myimages/Myimages/blankImage.png"
                fillMode: Image.PreserveAspectFit

            }
        }

        ToolTextRectangle{
            width: parent.width
            height: menuArea.height - planeArea.height - menuAreacolumn.spacing * 3
            title: "BOARD DETAILS"
            textColor: "#808080"
            fontSize: parent.width / 60
            borderColor: "#868686"
            borderColorShow: false

            Grid {
                id: boardInnerArea
                anchors.fill: parent
                anchors.margins: 20
                columns: 3
                rows: 2
                spacing: 30

                // Schnittlange
                ToolTextRectangle {
                    id: schnittlangeArea
                    title: "Schnittlange"
                    width: (boardInnerArea.width / 2.9) - boardInnerArea.spacing
                    height: boardInnerArea.height / 2.5
                    fontSize: parent.width / 60


                    onButtonClicked: {
                        schnittlangeArea.borderColor = "#f6b235"
                        werkstuckdickeArea.borderColor = "#868686"
                        werkstucklangeArea.borderColor = "#868686"
                        sensormesspositionArea.borderColor = "#868686"

                        menuArea.selectedArea = schnittlangeArea
                        menuArea.activeInput = schnittlangeInput
                        schnittlangeInput.inputItem.forceActiveFocus()
                        numberPad.open()
                    }
                    LabelArea {
                        id: schnittlangeInput
                        numPad: numberPad

                        onPressed:
                        {
                            schnittlangeArea.buttonClicked()
                        }
                    }
                }

                // Werkstuckdicke
                ToolTextRectangle {
                    id: werkstuckdickeArea
                    title: "Werkstuckdicke"
                    width: schnittlangeArea.width
                    height: schnittlangeArea.height
                    fontSize: parent.width / 60


                    LabelArea{
                        id: werkstuckdickeInput

                        numPad: numberPad
                        onPressed: {
                            werkstuckdickeArea.buttonClicked();
                        }
                    }
                    onButtonClicked: {
                        werkstuckdickeArea.borderColor = "#f6b235"
                        schnittlangeArea.borderColor = "#868686"
                        werkstucklangeArea.borderColor = "#868686"
                        sensormesspositionArea.borderColor = "#868686"
                        menuArea.selectedArea = werkstuckdickeArea
                        menuArea.activeInput = werkstuckdickeInput
                        werkstuckdickeInput.inputItem.forceActiveFocus()
                        numberPad.open()
                    }
                }

                // Werkstucklange
                ToolTextRectangle {
                    id: werkstucklangeArea
                    title: "Werkstucklange"
                    width: schnittlangeArea.width
                    height: schnittlangeArea.height
                    fontSize: parent.width / 60


                    onButtonClicked: {
                        werkstucklangeArea.borderColor = "#f6b235"
                        schnittlangeArea.borderColor = "#868686"
                        werkstuckdickeArea.borderColor = "#868686"
                        sensormesspositionArea.borderColor = "#868686"
                        menuArea.selectedArea = werkstucklangeArea
                        menuArea.activeInput = werkstucklangeInput
                        werkstucklangeInput.inputItem.forceActiveFocus()
                        numberPad.open()
                    }

                    LabelArea {
                        id: werkstucklangeInput
                        numPad: numberPad
                        onPressed: {
                            werkstucklangeArea.buttonClicked();
                        }
                    }
                }

                // Sensormessposition
                ToolTextRectangle {
                    id: sensormesspositionArea
                    title: "Sensormessposition"
                    width: schnittlangeArea.width
                    height: schnittlangeArea.height
                    fontSize: parent.width / 60


                    onButtonClicked: {
                        sensormesspositionArea.borderColor = "#f6b235"
                        schnittlangeArea.borderColor = "#868686"
                        werkstuckdickeArea.borderColor = "#868686"
                        werkstucklangeArea.borderColor = "#868686"
                        menuArea.selectedArea = sensormesspositionArea
                        menuArea.activeInput = sensormesspositionInput
                        sensormesspositionInput.inputItem.forceActiveFocus()
                        numberPad.open()
                    }

                    LabelArea {
                        id: sensormesspositionInput
                        numPad: numberPad
                        onPressed: {
                            sensormesspositionArea.buttonClicked();
                        }
                    }
                }
            }

            Row {
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                anchors.margins: 25
                spacing: parent.width * 0.1

                Text {
                    text: qsTr("Anzahl")
                    font.pixelSize: parent.height * 0.35
                    anchors.verticalCenter: parent.verticalCenter
                }

                CustomSpinIncrimentButton {
                    width: schnittlangeArea.width / 2.3
                    height: schnittlangeArea.height / 1.8
                }
            }
        }
    }

    // Click outside to clear selection
    MouseArea {
        anchors.fill: parent
        propagateComposedEvents: true
        z: -1

        onClicked: {
            menuArea.selectedArea = null
        }
    }

    NumPad {
        id: numberPad
        visible: false
        onMoveCursor: (direction) => {
                          let inputs = menuArea.inputFields
                          let index = inputs.indexOf(menuArea.activeInput)

                          if (index === -1) index = 0

                          if (direction > 0)
                          index = (index + 1) % inputs.length
                          else if (direction < 0)
                          index = (index - 1 + inputs.length) % inputs.length

                          menuArea.activeInput = inputs[index]
                          menuArea.activeInput.inputItem.forceActiveFocus()
                          numberPad.inputText = menuArea.activeInput.inputItem.text

                          if (index === 0) menuArea.selectedArea = schnittlangeArea
                          else if (index === 1) menuArea.selectedArea = werkstuckdickeArea
                          else if (index === 2) menuArea.selectedArea = werkstucklangeArea
                          else if (index === 3) menuArea.selectedArea = sensormesspositionArea
                      }
    }
}