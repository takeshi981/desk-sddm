import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    id: clock
    width: 350
    height: 350
    property var currentDate: new Date()
        property int hours: currentDate.getHours()
        property int minutes: currentDate.getMinutes()
        property int seconds: currentDate.getSeconds()
    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: updateTime()
    }

    function updateTime() {
        currentDate = new Date()
        seconds = currentDate.getSeconds()
        minutes = currentDate.getMinutes()
        hours = currentDate.getHours()
        secondHand.value = seconds
        minuteHand.value = minutes
        hourHand.value = hours
    }


    // Quadrante vintage
    Rectangle {
        id: id_plate
        anchors.centerIn: parent
        anchors.fill: parent
        radius: width / 2
        color: "#f2e6c9"
        border.color: "#5a4632"
        border.width: 4
    }

    // ---------------------------
    //   TACCA ORE (corrette)
    // ---------------------------
    Repeater {
        model: 12
        Item {

            height: id_plate.height / 2
            transformOrigin: Item.Bottom
            rotation: index * 30
            x: id_plate.width/2
            y: 0

            Rectangle {
                width: height/4
                height: id_plate.height*0.1
                radius: width/4
                color: "#5a4632"
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 2
            }
        }
    }



    // ---------------------------
    //   TACCA MINUTI (corrette)
    // ---------------------------
    Repeater {
         model: 60
         Item{
             id: minutesContainer

             property int minutes: index
             height: id_plate.height/2
             transformOrigin: Item.Bottom
             rotation: index * 6
             x: id_plate.width/2
             y: 0
             Rectangle {
                 height: id_plate.height*0.04
                 width: height/12
                 radius: width*2
                 color: "#5a4632"

                 anchors.top: parent.top
                 anchors.topMargin: 2
             }
         }
     }



    // ---------------------------
    //   LANCETTE (corrette)
    // ---------------------------

    // Lancetta ore
    Item {
        id: hourHand
            property int value: 0
            property int valueminute: 0
            property int granularity: 12

            width: clock.width
           height: clock.height
            property real centerX : (width / 2);
            property real centerY : (height / 2);

            Rectangle {
                id: hoursHandle
                width: 6
                height: hourHand.height * 0.24
                color: "#3b2f23"
                anchors {
                    horizontalCenter: hourHand.horizontalCenter
                    bottom: hourHand.verticalCenter
                }

            }

            rotation: 360/granularity * (value%granularity) + 360/granularity * (valueminute / 60)

            antialiasing: true
    }

    // Lancetta minuti
    Item {
        id: minuteHand
        width: clock.width
        height: clock.height
        property int value: 0
        property int granularity: 60


        property real centerX : (width / 2);
        property real centerY : (height / 2);

        Rectangle {
            id: minutesHandle
            width: 4
            height: minuteHand.height * 0.32
            color: "#3b2f23"
            anchors {
                horizontalCenter: parent.horizontalCenter
                bottom: minuteHand.verticalCenter
            }





            }


        rotation: 360/granularity * (value % granularity)

        antialiasing: true
    }


    // Lancetta secondi
    Item {
        id: secondHand
        width: clock.width
        height: clock.height
        property int value: 0
        property int granularity: 60

        Rectangle {

            width: 2
            height: secondHand.height * 0.50
            color: "#8b2e2e"
            anchors {
                horizontalCenter: parent.horizontalCenter
            }

            y: secondHand.height * 0.12
        }

        rotation: 360/granularity * (value % granularity)

        antialiasing: true
    }


    // Punto centrale
    Rectangle {
        id: pivotPoint
        z: 2
        width: (parent.width / 10)
        height: (parent.width / 10)
        radius: 8
        color: "#3b2f23"
        border.color: "#2a1f17"
        border.width: 2
        anchors.centerIn: parent
    }

    Component.onCompleted: updateTime()
}
