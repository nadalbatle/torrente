import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts

// Where downloads go and how they're sorted.
Sheet {
    id: settings
    title: qsTr("Settings")
    panelWidth: 520

    function open() {
        visible = true
        changeButton.forceActiveFocus()
    }

    ColumnLayout {
        width: parent.width
        spacing: 16

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 6
            Label {
                textFormat: Text.PlainText
                text: qsTr("Download folder")
                color: theme.dim
                font.pixelSize: 12
            }
            RowLayout {
                Layout.fillWidth: true
                spacing: 10
                Label {
                    textFormat: Text.PlainText
                    Layout.fillWidth: true
                    text: backend.downloadFolder
                    elide: Text.ElideMiddle
                    color: theme.foreground
                    font.pixelSize: 13
                }
                DialogButton {
                    id: changeButton
                    text: qsTr("Change…")
                    mnemonic: qsTr("C")
                    onClicked: backend.chooseDownloadFolder()
                    Keys.onDownPressed: foldersSwitch.forceActiveFocus()
                }
            }
        }

        Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: theme.selected }

        RowLayout {
            Layout.fillWidth: true
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 2
                Label {
                    textFormat: Text.PlainText
                    text: qsTr("Sort into folders by type")
                    color: theme.foreground
                    font.pixelSize: 13
                }
                Label {
                    textFormat: Text.PlainText
                    Layout.fillWidth: true
                    text: qsTr("Movies, Series, Music, Books, Software and Games each get a folder. Downloads wait in a hidden folder until they finish.")
                    color: theme.dim
                    font.pixelSize: 12
                    wrapMode: Text.WordWrap
                }
            }
            Switch {
                id: foldersSwitch
                checked: backend.autoFolders
                onToggled: backend.autoFolders = checked
                Keys.onUpPressed: changeButton.forceActiveFocus()
                Keys.onDownPressed: tagsSwitch.forceActiveFocus()
            }
        }

        RowLayout {
            Layout.fillWidth: true
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 2
                Label {
                    textFormat: Text.PlainText
                    text: qsTr("Tag automatically")
                    color: theme.foreground
                    font.pixelSize: 13
                }
                Label {
                    textFormat: Text.PlainText
                    Layout.fillWidth: true
                    text: qsTr("Quality, format and language from the release name: 4K, HEVC, FLAC, ES…")
                    color: theme.dim
                    font.pixelSize: 12
                    wrapMode: Text.WordWrap
                }
            }
            Switch {
                id: tagsSwitch
                checked: backend.autoTags
                onToggled: backend.autoTags = checked
                Keys.onUpPressed: foldersSwitch.forceActiveFocus()
                Keys.onDownPressed: restartButton.forceActiveFocus()
            }
        }

        Label {
            textFormat: Text.PlainText
            Layout.fillWidth: true
            visible: backend.autoFolders
            text: qsTr("Changing the folder moves the downloads already sorted into it.")
            color: theme.dim
            font.pixelSize: 12
            wrapMode: Text.WordWrap
        }

        Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: theme.selected }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 6
            Label {
                textFormat: Text.PlainText
                text: qsTr("Engine")
                color: theme.dim
                font.pixelSize: 12
            }
            Label {
                textFormat: Text.PlainText
                Layout.fillWidth: true
                text: qsTr("Restart it if it stops answering or after an error. Stopping everything pauses every torrent, closes Torrente and frees its memory; it starts again at your next login.")
                color: theme.dim
                font.pixelSize: 12
                wrapMode: Text.WordWrap
            }
            RowLayout {
                Layout.topMargin: 4
                spacing: 10
                DialogButton {
                    id: restartButton
                    text: qsTr("Restart the engine")
                    enabled: !backend.controllingEngine && !backend.startingEngine
                    onClicked: backend.restartEngine()
                    Keys.onUpPressed: tagsSwitch.forceActiveFocus()
                    Keys.onRightPressed: stopButton.forceActiveFocus()
                }
                DialogButton {
                    id: stopButton
                    text: qsTr("Stop everything and close")
                    enabled: !backend.controllingEngine && !backend.startingEngine && backend.engineState === "ready"
                    onClicked: backend.stopEngine()
                    Keys.onUpPressed: tagsSwitch.forceActiveFocus()
                    Keys.onLeftPressed: restartButton.forceActiveFocus()
                }
                BusyIndicator {
                    visible: backend.controllingEngine
                    running: visible
                    Layout.preferredHeight: 24
                    Layout.preferredWidth: 24
                }
            }
        }

    }
}
