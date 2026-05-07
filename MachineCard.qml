// MachineCard.qml

import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root

    width: parent.width

    color: "#2a2a2a"

    radius: 8

    border.color: "#444444"

    border.width: 1

    property string machineName: "Machine"

    property bool expanded: false

    signal toggleExpand()

    /*
        ====================================================
        TEMPORARY UI STATE

        LATER REPLACE WITH:

        property int flowState:
            backend.flowStatus
        ====================================================
    */

    property int flowState: 0

    /*
        ====================================================
        BACKEND ENUM → UI MAPPING
        ====================================================
    */

    property var stateMap: ({

        // AC
        0: {
            main: 0,
            sub: 0,
            completed: 1,
            label: "EMPTY"
        },

        1: {
            main: 0,
            sub: 1,
            completed: 2,
            label: "FILLING_IN_PROGRESS"
        },

        2: {
            main: 0,
            sub: 2,
            completed: 3,
            label: "PARTIALLY_FILLED"
        },

        3: {
            main: 0,
            sub: 3,
            completed: 4,
            label: "FULL"
        },

        // SB
        4: {
            main: 1,
            sub: 0,
            completed: 1,
            label: "READY"
        },

        5: {
            main: 1,
            sub: 1,
            completed: 2,
            label: "AWAITING_FOR_LOAD"
        },

        6: {
            main: 1,
            sub: 2,
            completed: 3,
            label: "LOAD_DUMPED"
        },

        7: {
            main: 1,
            sub: 3,
            completed: 4,
            label: "RESET"
        },

        8: {
            main: 1,
            sub: 4,
            completed: 5,
            label: "SECURE"
        },

        // FI
        9: {
            main: 2,
            sub: 0,
            completed: 1,
            label: "PACKAGE_CREATION"
        },

        10: {
            main: 2,
            sub: 1,
            completed: 2,
            label: "SERVER_UPLOAD"
        },

        // WG
        11: {
            main: 3,
            sub: 0,
            completed: 1,
            label: "LOG_GENERATION"
        },

        12: {
            main: 3,
            sub: 1,
            completed: 2,
            label: "COMPLETE"
        }
    })

    /*
        ====================================================
        STEP CONFIG
        ====================================================
    */

    property var steps: [

        {
            code: "AC",

            labels: [
                "EMPTY",
                "FILLING_IN_PROGRESS",
                "PARTIALLY_FILLED",
                "FULL"
            ]
        },

        {
            code: "SB",

            labels: [
                "READY",
                "AWAITING_FOR_LOAD",
                "LOAD_DUMPED",
                "RESET",
                "SECURE"
            ]
        },

        {
            code: "FI",

            labels: [
                "PACKAGE_CREATION",
                "SERVER_UPLOAD"
            ]
        },

        {
            code: "WG",

            labels: [
                "LOG_GENERATION",
                "COMPLETE"
            ]
        }
    ]

    /*
        ====================================================
        DERIVED UI STATE
        ====================================================
    */

    property int currentMainStep:
        stateMap[flowState].main

    property int currentSubStep:
        stateMap[flowState].sub

    property int completedSubSteps:
        stateMap[flowState].completed

    property string currentStatus:
        stateMap[flowState].label

    property bool isRunning: false

    implicitHeight:
        header.height +
        (expanded
         ? contentColumn.implicitHeight + 20
         : 0)

    Behavior on implicitHeight {

        NumberAnimation {

            duration: 250

            easing.type: Easing.OutCubic
        }
    }

    /*
        ====================================================
        TEMPORARY AUTO PROGRESSION

        REMOVE LATER
        ====================================================
    */

    Timer {

        id: autoProgressTimer

        interval: 1200

        repeat: true

        onTriggered: {

            if (flowState >= 12) {

                stop()

                root.isRunning = false

                return
            }

            flowState++
        }
    }

    Column {

        anchors.fill: parent

        spacing: 0

        /*
            ====================================================
            HEADER
            ====================================================
        */

        Rectangle {

            id: header

            width: parent.width

            height: 50

            color:
                expanded
                ? "#333333"
                : "#252525"

            RowLayout {

                anchors.fill: parent

                anchors.margins: 12

                Text {

                    text: machineName

                    color: "white"

                    font.pixelSize: 16

                    font.bold: true
                }

                Rectangle {

                    radius: 4

                    color: "#444444"

                    implicitWidth:
                        statusText.implicitWidth + 16

                    implicitHeight: 26

                    Layout.leftMargin: 10

                    Text {

                        id: statusText

                        anchors.centerIn: parent

                        text: currentStatus

                        color: "#dddddd"

                        font.pixelSize: 11
                    }
                }

                Item {
                    Layout.fillWidth: true
                }

                Text {

                    text:
                        expanded
                        ? "▲"
                        : "▼"

                    color: "white"

                    font.pixelSize: 14
                }
            }

            MouseArea {

                anchors.fill: parent

                onClicked:
                    root.toggleExpand()
            }
        }

        /*
            ====================================================
            CONTENT
            ====================================================
        */

        Item {

            width: parent.width

            visible: expanded

            implicitHeight:
                contentColumn.implicitHeight + 20

            Column {

                id: contentColumn

                width: parent.width

                spacing: 18

                padding: 15

                /*
                    ====================================================
                    IMAGE SECTION
                    ====================================================
                */

                Rectangle {

                    width: parent.width - 30

                    height: 120

                    radius: 6

                    color: "#3a3a3a"

                    border.color: "#505050"

                    Text {

                        anchors.centerIn: parent

                        text: currentStatus

                        color: "white"

                        font.pixelSize: 18
                    }
                }

                /*
                    ====================================================
                    MAIN PROGRESS
                    ====================================================
                */

                MainProgressBar {

                    width: parent.width - 30

                    currentStep:
                        root.currentMainStep
                }

                /*
                    ====================================================
                    SUB PROGRESS
                    ====================================================
                */

                SubProgressBar {

                    width: parent.width - 30

                    currentSubStep:
                        root.currentSubStep

                    completedCount:
                        root.completedSubSteps

                    stepLabels:
                        root.steps[
                            root.currentMainStep
                        ].labels
                }

                Rectangle {

                    width: parent.width - 30

                    height: 1

                    color: "#444444"
                }

                /*
                    ====================================================
                    START / STOP
                    ====================================================
                */

                Row {

                    spacing: 12

                    anchors.horizontalCenter:
                        parent.horizontalCenter

                    Rectangle {

                        width: 80

                        height: 34

                        radius: 5

                        color:
                            root.isRunning
                            ? "#555555"
                            : "#4CAF50"

                        opacity:
                            root.isRunning
                            ? 0.5
                            : 1.0

                        Text {

                            anchors.centerIn: parent

                            text: "Start"

                            color: "white"
                        }

                        MouseArea {

                            anchors.fill: parent

                            enabled:
                                !root.isRunning

                            onClicked: {

                                root.isRunning = true

                                autoProgressTimer.start()
                            }
                        }
                    }

                    Rectangle {

                        width: 80

                        height: 34

                        radius: 5

                        color:
                            root.isRunning
                            ? "#f44336"
                            : "#666666"

                        opacity:
                            root.isRunning
                            ? 1.0
                            : 0.5

                        Text {

                            anchors.centerIn: parent

                            text: "Stop"

                            color: "white"
                        }

                        MouseArea {

                            anchors.fill: parent

                            enabled:
                                root.isRunning

                            onClicked: {

                                root.isRunning = false

                                autoProgressTimer.stop()
                            }
                        }
                    }
                }
            }
        }
    }
}
