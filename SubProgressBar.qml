// SubProgressBar.qml

import QtQuick 2.15
import QtQuick.Controls 2.15

Item {

    id: root

    property int currentSubStep: 0

    /*
        IMPORTANT:
        REAL COMPLETION COUNT
        derived from backend enum state
    */

    property int completedCount: 0

    property var stepLabels: []

    property int totalSteps:
        stepLabels.length

    implicitHeight: 70

    Column {

        width: parent.width

        spacing: 10

        /*
            ====================================================
            LABELS
            ====================================================
        */

        Row {

            width: parent.width

            property real slotWidth:
                width / totalSteps

            Repeater {

                model: totalSteps

                delegate: Text {

                    width: parent.slotWidth

                    text: stepLabels[index]

                    color: "#bbbbbb"

                    font.pixelSize: 10

                    horizontalAlignment:
                        Text.AlignHCenter

                    wrapMode: Text.WordWrap
                }
            }
        }

        /*
            ====================================================
            PROGRESS
            ====================================================
        */

        Row {

            anchors.horizontalCenter:
                parent.horizontalCenter

            spacing:
                totalSteps > 1
                ? (parent.width - (totalSteps * 18))
                  / (totalSteps - 1)
                : 0

            Repeater {

                model: totalSteps

                delegate: Item {

                    width: 18

                    height: 18

                    Rectangle {

                        width: 18

                        height: 18

                        radius: 9

                        color:
                            index < completedCount
                            ? "#03A9F4"
                            : "#3a3a3a"

                        border.color: "white"

                        Text {

                            anchors.centerIn: parent

                            text:
                                index < completedCount
                                ? "✓"
                                : ""

                            color: "white"

                            font.pixelSize: 10
                        }

                        Behavior on color {

                            ColorAnimation {

                                duration: 250
                            }
                        }
                    }

                    Rectangle {

                        visible:
                            index < totalSteps - 1

                        width:
                            (parent.parent.width
                             - (totalSteps * 18))
                            / (totalSteps - 1)

                        height: 2

                        anchors.left: parent.right

                        anchors.verticalCenter:
                            parent.verticalCenter

                        color:
                            index < completedCount - 1
                            ? "#03A9F4"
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
}
