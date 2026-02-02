import QtQuick 2.12
import QtQuick.Window 2.12
import QtQuick.Controls 2.12

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

    Rectangle{
        id:rect1
        color: "purple"
        width: 50
        height: 50


        PropertyAnimation on x{
            from:0
            to:width-rect1.width
            duration: 1000
            easing.type: Easing.InBounce
        }

    }

    Rectangle{
        id:rect2
        color: "pink"
        width: 50
        height: 50

        PropertyAnimation on y {
            from:0
            to:height-rect2.height
            duration:1000
            easing.type: Easing.outBounce
        }

    }

    Rectangle{
        id:rect3
        anchors.centerIn: parent
        color: "blue"
        width: 50
        height: 50

        PropertyAnimation on rotation {
            from: 0
            to:360

            loops: Animation.Infinite
            duration: 1000
            easing.type: Easing.InOutBounce
        }
    }
}
