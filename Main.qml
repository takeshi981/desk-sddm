import QtQuick 2.15
import QtQuick.Controls 2.15 as QQC
import Qt5Compat.GraphicalEffects 1.15
import org.kde.kirigami 2.20 as Kirigami
import org.kde.plasma.components 3.0 as PlasmaComponents
import org.kde.breeze.components
import "assets"
import "components"

Item {
    id: root
    width: 1080
    height: 1920

    function doLogin() {
           sddm.login(username.text.toLowerCase(), password.text, sessionButton.currentIndex)
       }
    Shortcut {
        sequences: ["Return", "Enter"]
        context: Qt.ApplicationShortcut
        onActivated: root.doLogin()
    }

    QtObject {
        readonly property var localFont: FontLoader {
            id: localFont
            source: "assets/fonts/Raleway-Medium.ttf"
        }
    }
    QQC.StackView {
                id: mainStack
                anchors {
                    left: parent.left
                    right: parent.right
                }
                height: root.height

    }
    BorderImage{
        anchors.fill:parent
        source:"assets/bg.png"
        horizontalTileMode: BorderImage.Repeat
        verticalTileMode: BorderImage.Repeat
        border { left: 0; right : 0; top: 0; bottom: 0 }
    }


    Rectangle {
        anchors.fill: parent
        color: "transparent"
        clip: false

        layer.enabled: true
        layer.effect: InnerShadow {
            radius: 100
            samples: 32
            color: "black"
        }
    }



    Rectangle {
        id: loginPanel
        width: 450
        height: 300
        anchors.centerIn: parent
        radius: 4
        clip: false

        gradient: Gradient {
            GradientStop { position: 0.0; color: "#ffffff" }
            GradientStop { position: 1.0; color: "#f4f4f4" }
        }


        layer.enabled: true
        layer.effect: DropShadow {
            horizontalOffset: 0
            verticalOffset: 6
            radius: 12
            samples: 32
            color: "#80000000"
        }





        Column {
            id: form
            width: parent.width * 0.7
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 30
            spacing: 10



            Row {
                id: titleRow
                spacing: 15
                anchors.horizontalCenter: parent.horizontalCenter


                Rectangle { width: 60; height: 1; color: "#333" ; anchors.verticalCenter: titleText.verticalCenter}


                Text {
                    id: titleText
                    text: "LOGIN"
                    font.pixelSize: 18
                    font.bold: true
                    font.family: localFont.name
                    color: "#333"
                }


                Rectangle { width: 60; height: 1; color: "#333" ; anchors.verticalCenter: titleText.verticalCenter }
            }



            QQC.TextField {
                id: username
                placeholderText: "Username"
                width: 300
                height: 40
                font.pixelSize: 16
                font.family: localFont.name

                background: Rectangle {
                    radius: 5
                    border.color: "#e1e1e1"
                    border.width: 1
                }


                layer.enabled: activeFocus
                layer.effect: DropShadow {
                    radius: 3
                    samples: 16
                    color: "#a2d7fc"
                }
            }



            QQC.TextField {
                id: password
                placeholderText: "Password"
                echoMode: TextInput.Password
                width: 300
                height: 40
                font.pixelSize: 16
                font.family: localFont.name

                background: Rectangle {
                    radius: 5
                    border.color: "#e1e1e1"
                    border.width: 1
                }
            }



            QQC.Button {
                id: loginButton
                text: "Login"
                width: 300
                height: 40
                font.pixelSize: 16
                font.bold: true
                font.family: localFont.name
                hoverEnabled: true

                DropShadow {
                    id: shadow
                    radius: 4
                    samples: 16
                    color: "#70000000"
                                    }
                background: Rectangle {
                    id: bg
                    radius: 5
                    border.color: "#b6dffd"
                    border.width: 1


                    gradient: Gradient {
                        GradientStop { id: g1; position: 0.0; color: "#e0f3fa" }
                        GradientStop { id: g2; position: 0.5; color: "#d8f0fc" }
                        GradientStop { id: g3; position: 0.51; color: "#b8e2f6" }
                        GradientStop { id: g4; position: 1.0; color: "#b6dffd" }
                    }




                }


                onHoveredChanged: {
                    shadow.color = hovered ? "#555555" : "#70000000"
                }

                onPressed: {
                    g1.color = "#a2d7fc"
                    g2.color = "#a4dbf4"
                    g3.color = "#c2e7fa"
                    g4.color = "#cbebf7"
                }


                onClicked: doLogin()
}


            PlasmaComponents.Label {
                id: notificationMessage
                width: 240
                visible:true
                color: "red"
                text: ""
                font.family: localFont.name
            }
    }
}

    Rectangle {
        width: 100
        height: 30
        color: "#1A000000"
        x:loginPanel.x -45
        y: loginPanel.y -12
        rotation: -25
        z: loginPanel.z +1
    }



    Rectangle {
        width: 100
        height: 30
        color: "#1A000000"
        x: loginPanel.x + loginPanel.width - 60
        y: loginPanel.y -12
        rotation: 32
        z:loginPanel.z +1
    }

    AnalogClock {
        id: clock
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.topMargin: 20
        anchors.rightMargin: 20
        width: 220
        height: 220
    }
    PlasmaComponents.ToolButton {
            id: virtualKeyboardButton


            text: "Virtual Keyboard"

            font.family: localFont.name
            font.pixelSize: 18
            anchors.left: root.left
            anchors.leftMargin: 10
            icon.name: "input-keyboard"
            icon.color: "white"
            onClicked: {

                    password.forceActiveFocus();
                    inputPanel.showHide()
                    }
            visible: inputPanel.status === Loader.Ready


            containmentMask: Item {
            parent: virtualKeyboardButton
            anchors.fill: parent


                 }
          }
    KeyboardButton {
        id: keyboardButton

        onKeyboardLayoutChanged: {

                            password.forceActiveFocus();
                        }


                        containmentMask: Item {
                            parent: keyboardButton
                            anchors.fill: parent
                            anchors.leftMargin: virtualKeyboardButton.visible
                        }
                    }

    VirtualKeyboardLoader {
                id: inputPanel

                z: 1

                screenRoot: root
                mainStack: root
                mainBlock: root
                passwordField: password
            }
    SessionButton {
        id: sessionButton

            anchors.fill: parent.fill
            anchors.bottom: parent.bottom
            anchors.right: parent.right

        }



    Connections {
        target: sddm
        function onLoginFailed() {
            notificationMessage.text = i18nd("plasma_lookandfeel_org.kde.lookandfeel", "Login Failed")

        }
        function onLoginSucceeded() {

        }
    }
}

