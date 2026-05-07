// MainProgressBar.qml
import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    id: root

    property int currentStep: 0

    property var stepNames: [
        "AC",
        "SB",
        "FI",
        "WG"
    ]

    height: 60

    Row {
        anchors.centerIn: parent

        spacing:
            (parent.width - (stepNames.length * 40))
            / (stepNames.length - 1)

        Repeater {
            model: stepNames.length

            delegate: Item {

                width: 40
                height: 40

                Rectangle {

                    width: 40
                    height: 40
                    radius: 20

                    color:
                        index <= currentStep
                        ? "#6200ee"
                        : "#3a3a3a"

                    border.color: "#ffffff"

                    Text {
                        anchors.centerIn: parent

                        text:
                            index < currentStep
                            ? "✓"
                            : stepNames[index]

                        color: "white"
                        font.bold: true
                        font.pixelSize: 12
                    }

                    Behavior on color {
                        ColorAnimation {
                            duration: 250
                        }
                    }
                }

                Rectangle {

                    visible:
                        index < stepNames.length - 1

                    width:
                        (parent.parent.width - 160)
                        / 3

                    height: 3

                    anchors.left: parent.right
                    anchors.verticalCenter: parent.verticalCenter

                    color:
                        index < currentStep
                        ? "#6200ee"
                        : "#555555"

                    Behavior on color {
                        ColorAnimation {
                            duration: 250
                        }
                    }
                }
            }
        }
    }
}
