import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    id: root

    property int openedMachine: 0

    ScrollView {
        anchors.fill: parent
        clip: true

        ColumnLayout {
            width: parent.width
            spacing: 12
            anchors.margins: 12

            Repeater {
                model: 6

                delegate: MachineCard {
                    Layout.fillWidth: true

                    machineName: "Machine " + (index + 1)

                    expanded: root.openedMachine === index

                    onToggleExpand: {
                        root.openedMachine =
                                root.openedMachine === index
                                ? -1
                                : index
                    }
                }
            }
        }
    }
}
