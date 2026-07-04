import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import SddmComponents 2.0

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: "#1a1a1a"

    property color accent: "#61afef"
    property color fg: "#e0e0e0"
    property color fgDim: "#888888"
    property color panelBg: "#242424"

    Image {
        anchors.fill: parent
        source: "background.jpg"
        fillMode: Image.PreserveAspectCrop
    }

    Rectangle {
        anchors.fill: parent
        color: "#000000"
        opacity: 0.35
    }

    // Годинник
    Column {
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 90
        spacing: 6

        Text {
            id: clockText
            anchors.horizontalCenter: parent.horizontalCenter
            color: root.fg
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 72
            font.bold: true
            text: Qt.formatTime(new Date(), "HH:mm")
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            color: root.fgDim
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 18
            text: Qt.formatDate(new Date(), "dddd, d MMMM")
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: clockText.text = Qt.formatTime(new Date(), "HH:mm")
    }

    // Логін-панель
    Rectangle {
        id: loginPanel
        width: 340
        height: 260
        radius: 12
        color: root.panelBg
        opacity: 0.95
        border.width: 2
        border.color: root.accent
        anchors.centerIn: parent

        Column {
            anchors.fill: parent
            anchors.margins: 24
            spacing: 16

            Text {
                text: "Вхід у систему"
                color: root.fg
                font.family: "JetBrainsMono Nerd Font"
                font.pixelSize: 16
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }

            ComboBox {
                id: userCombo
                width: parent.width
                model: userModel
                textRole: "name"
                currentIndex: userModel.lastIndex

                background: Rectangle {
                    radius: 8
                    color: "#1a1a1a"
                    border.width: 1
                    border.color: root.accent
                }
                contentItem: Text {
                    text: userCombo.currentText
                    color: root.fg
                    leftPadding: 10
                    verticalAlignment: Text.AlignVCenter
                    font.family: "JetBrainsMono Nerd Font"
                }
            }

            TextField {
                id: passwordField
                width: parent.width
                echoMode: TextInput.Password
                placeholderText: "Пароль"
                focus: true

                background: Rectangle {
                    radius: 8
                    color: "#1a1a1a"
                    border.width: 1
                    border.color: root.accent
                }
                color: root.fg
                placeholderTextColor: root.fgDim
                font.family: "JetBrainsMono Nerd Font"
                leftPadding: 10

                Keys.onReturnPressed: sddm.login(userCombo.currentText, passwordField.text, sessionCombo.currentIndex)
            }

            RowLayout {
                width: parent.width

                ComboBox {
                    id: sessionCombo
                    Layout.fillWidth: true
                    model: sessionModel
                    textRole: "name"
                    currentIndex: sessionModel.lastIndex

                    background: Rectangle {
                        radius: 8
                        color: "#1a1a1a"
                        border.width: 1
                        border.color: "#3a3a3a"
                    }
                    contentItem: Text {
                        text: sessionCombo.currentText
                        color: root.fgDim
                        leftPadding: 8
                        font.pixelSize: 12
                        verticalAlignment: Text.AlignVCenter
                        font.family: "JetBrainsMono Nerd Font"
                    }
                }

                Button {
                    text: "Увійти"
                    onClicked: sddm.login(userCombo.currentText, passwordField.text, sessionCombo.currentIndex)

                    background: Rectangle {
                        radius: 8
                        color: root.accent
                    }
                    contentItem: Text {
                        text: "Увійти"
                        color: "#1a1a1a"
                        font.bold: true
                        font.family: "JetBrainsMono Nerd Font"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }
        }
    }

    // Кнопки живлення (вимкнення/перезавантаження)
    Row {
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.margins: 24
        spacing: 12

        Button {
            text: "⏻"
            width: 44
            height: 44
            onClicked: sddm.powerOff()
            background: Rectangle { radius: 22; color: root.panelBg; border.color: root.accent; border.width: 1 }
            contentItem: Text { text: "⏻"; color: root.fg; anchors.centerIn: parent; font.pixelSize: 18 }
        }

        Button {
            text: "⟲"
            width: 44
            height: 44
            onClicked: sddm.reboot()
            background: Rectangle { radius: 22; color: root.panelBg; border.color: root.accent; border.width: 1 }
            contentItem: Text { text: "⟲"; color: root.fg; anchors.centerIn: parent; font.pixelSize: 18 }
        }
    }

    Text {
        visible: sddm.loginFailed
        text: "Невірний пароль"
        color: "#e06c75"
        font.family: "JetBrainsMono Nerd Font"
        anchors.top: loginPanel.bottom
        anchors.topMargin: 12
        anchors.horizontalCenter: parent.horizontalCenter
    }

    Component.onCompleted: passwordField.forceActiveFocus()
}
