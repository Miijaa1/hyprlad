// ═══════════════════════════════════════════════════════════════
//  Frieren SDDM login theme
//  ЗҮҮН тал = цаг + огноо   |   БАРУУН тал = нэвтрэх (нууц үг)
// ═══════════════════════════════════════════════════════════════
import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    color: "#060807"

    // Тохиргооны утгууд (theme.conf-оос)
    property color cText:   config.textColor   ? config.textColor   : "#e9f2d6"
    property color cAccent: config.accentColor ? config.accentColor : "#cfe3a8"
    property color cError:  config.errorColor  ? config.errorColor  : "#e0394b"
    property int   sessionIndex: sessionModel.lastIndex

    LayoutMirroring.enabled: false

    // ── Дэвсгэр зураг (Frieren) ─────────────────────────────────
    Image {
        anchors.fill: parent
        source: config.background ? config.background : "assets/frieren.png"
        fillMode: Image.PreserveAspectCrop
        clip: true
    }
    // Доод талд бага зэрэг харанхуйлж текстийг тодруулна
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: "#99060807" }
            GradientStop { position: 0.4; color: "#00060807" }
            GradientStop { position: 0.6; color: "#00060807" }
            GradientStop { position: 1.0; color: "#99060807" }
        }
    }

    // ════════════════════════ ЗҮҮН: ЦАГ ════════════════════════
    Column {
        anchors.left: parent.left
        anchors.leftMargin: parent.width * 0.10
        anchors.verticalCenter: parent.verticalCenter
        spacing: 2

        Text {
            id: timeLabel
            color: cText
            font.family: config.font ? config.font : "JetBrainsMono Nerd Font"
            font.pixelSize: Math.round(root.height * 0.13)
            font.bold: true
            style: Text.Raised
            styleColor: "#aa000000"
        }
        Text {
            id: dateLabel
            color: cAccent
            font.family: config.font ? config.font : "JetBrainsMono Nerd Font"
            font.pixelSize: Math.round(root.height * 0.022)
            opacity: 0.9
        }
    }

    function updateClock() {
        timeLabel.text = Qt.formatDateTime(new Date(), "HH:mm")
        dateLabel.text = Qt.formatDateTime(new Date(), "dddd, dd MMMM")
    }
    Timer { interval: 1000; running: true; repeat: true; onTriggered: updateClock() }
    Component.onCompleted: { updateClock(); passField.forceActiveFocus() }

    // ════════════════════════ БАРУУН: НЭВТРЭХ ═══════════════════
    Rectangle {
        id: card
        width: 340
        height: loginCol.implicitHeight + 56
        radius: 18
        color: "#40000000"
        border.color: "#22ffffff"
        border.width: 1
        anchors.right: parent.right
        anchors.rightMargin: parent.width * 0.08
        anchors.verticalCenter: parent.verticalCenter

        ColumnLayout {
            id: loginCol
            anchors.centerIn: parent
            width: parent.width - 48
            spacing: 14

            Text {
                text: "Тавтай морил"
                color: cText
                font.family: config.font
                font.pixelSize: 22
                font.bold: true
                Layout.alignment: Qt.AlignHCenter
            }

            // ── Хэрэглэгчийн нэр ──
            ComboBox {
                id: userBox
                Layout.fillWidth: true
                visible: userModel.count > 1
                model: userModel
                textRole: "name"
                currentIndex: userModel.lastIndex
                font.family: config.font
            }
            TextField {
                id: userField
                Layout.fillWidth: true
                visible: userModel.count <= 1
                text: userModel.lastUser
                placeholderText: "Хэрэглэгч"
                color: cText
                font.family: config.font
                background: Rectangle {
                    radius: 11; color: "#12ffffff"
                    border.color: userField.activeFocus ? cAccent : "#33ffffff"
                    border.width: 1
                }
                leftPadding: 14; topPadding: 11; bottomPadding: 11
            }

            // ── Нууц үг ──
            TextField {
                id: passField
                Layout.fillWidth: true
                echoMode: TextInput.Password
                placeholderText: "Нууц үг"
                color: cText
                font.family: config.font
                background: Rectangle {
                    radius: 11; color: "#12ffffff"
                    border.color: passField.activeFocus ? cAccent : "#33ffffff"
                    border.width: 1
                }
                leftPadding: 14; topPadding: 11; bottomPadding: 11
                Keys.onReturnPressed: doLogin()
                Keys.onEnterPressed: doLogin()
            }

            // ── Алдааны мессеж ──
            Text {
                id: errorLabel
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignHCenter
                color: cError
                font.family: config.font
                font.pixelSize: 13
                text: ""
                visible: text.length > 0
                wrapMode: Text.WordWrap
            }

            // ── Нэвтрэх товч ──
            Button {
                id: loginBtn
                Layout.fillWidth: true
                text: "Нэвтрэх"
                font.family: config.font
                font.bold: true
                onClicked: doLogin()
                contentItem: Text {
                    text: loginBtn.text
                    color: "#1a1a14"
                    font: loginBtn.font
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
                background: Rectangle {
                    radius: 12
                    color: loginBtn.down ? Qt.darker(cAccent, 1.15) : cAccent
                    implicitHeight: 44
                }
            }

            // ── Session сонголт ──
            RowLayout {
                Layout.fillWidth: true
                spacing: 8
                Text { text: "Орчин:"; color: cText; opacity: 0.7; font.family: config.font; font.pixelSize: 12 }
                ComboBox {
                    id: sessionBox
                    Layout.fillWidth: true
                    model: sessionModel
                    textRole: "name"
                    currentIndex: sessionModel.lastIndex
                    font.family: config.font
                    font.pixelSize: 12
                    onCurrentIndexChanged: root.sessionIndex = currentIndex
                }
            }
        }
    }

    // ── Цахилгаан (унтраах / дахин асаах) — баруун доод ─────────
    Row {
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: 24
        spacing: 16
        Text {
            text: "⏻ Унтраах"; color: cText; opacity: 0.75; font.family: config.font
            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: sddm.powerOff() }
        }
        Text {
            text: "⟳ Дахин"; color: cText; opacity: 0.75; font.family: config.font
            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: sddm.reboot() }
        }
    }

    // ── CapsLock анхааруулга ───────────────────────────────────
    Text {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.margins: 24
        visible: keyboard.capsLock
        text: "⇪ CapsLock асаалттай байна"
        color: cError
        font.family: config.font
    }

    // ── Нэвтрэх функц ──────────────────────────────────────────
    function doLogin() {
        errorLabel.text = ""
        var user = (userModel.count > 1) ? userBox.currentText : userField.text
        sddm.login(user, passField.text, root.sessionIndex)
    }

    // ── SDDM-ийн дохио ─────────────────────────────────────────
    Connections {
        target: sddm
        function onLoginSucceeded() { errorLabel.text = "" }
        function onLoginFailed() {
            errorLabel.text = "Нэвтрэх амжилтгүй. Дахин оролдоно уу."
            passField.text = ""
            passField.forceActiveFocus()
        }
    }

}
