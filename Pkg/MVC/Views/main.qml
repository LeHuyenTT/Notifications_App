import QtQuick 2.6
import QtQuick.Window 2.2
import QtQuick.Controls 2.0

Window {
    visible: true
    width: 720   // hoặc khai báo readonly property WIDTH = 720 và dùng width: WIDTH
    height: 600
    title: "Demo APP"

    StackView {
        id: mainSV
        anchors.fill: parent
        Component.onCompleted: {
            mainSV.push("qrc:/Pages/Noti.qml")
        }
    }
}
