import QtQuick 2.12
import QtQuick.Controls 2.12

Rectangle {
    width: 400
    height: 600
    color: "#f0f0f0"

    property var arr_noti: []

    Component.onCompleted: {
        NotiController.getNotiFromServer()
    }

    Connections {
        target: NotiController
        onQmlNotiIFChanged: function() {
            arr_noti = NotiController.getQmlNotiIF()
        }
    }

    ListView {
        anchors.fill: parent
        model: arr_noti

        delegate: Rectangle {
            width: parent.width
            height: implicitHeight
            color: "white"
            border.color: "#ccc"
            radius: 5
            anchors.margins: 10

            Text {
                text: modelData.content
                wrapMode: Text.Wrap
                font.pixelSize: 16
                anchors.fill: parent
                anchors.margins: 10
            }
        }
    }
}
