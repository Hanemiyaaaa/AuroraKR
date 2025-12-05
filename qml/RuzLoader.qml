import QtQuick 2.0
import Sailfish.Silica 1.0

ApplicationWindow {
    initialPage: Component {
        Page {
            id: mainPage
            allowedOrientations: Orientation.All

            SilicaFlickable {
                anchors.fill: parent
                contentHeight: column.height

                Column {
                    id: column
                    width: parent.width
                    spacing: Theme.paddingLarge

                    PageHeader {
                        title: "Ruz Loader"
                    }

                    TextField {
                        id: groupField
                        width: parent.width
                        placeholderText: "Введите ID группы"
                        inputMethodHints: Qt.ImhDigitsOnly
                    }

                    TextField {
                        id: startDateField
                        width: parent.width
                        placeholderText: "Дата начала (YYYY-MM-DD)"
                    }

                    TextField {
                        id: finishDateField
                        width: parent.width
                        placeholderText: "Дата конца (YYYY-MM-DD)"
                    }

                    Button {
                        id: loadButton
                        text: "Загрузить расписание"

                        onClicked: {
                            resultArea.text = "Загрузка…"

                            networkManager.loadSchedule(
                                groupField.text,
                                startDateField.text,
                                finishDateField.text
                            )
                        }
                    }

                    Label {
                        text: "Результат запроса:"
                    }

                    TextArea {
                        id: resultArea
                        width: parent.width
                        height: Theme.itemSizeHuge * 2
                        text: ""
                        wrapMode: TextEdit.Wrap
                    }
                }
            }

            NetworkManager {
                id: networkManager

                onSuccess: {
                    resultArea.text = json
                }

                onError: {
                    resultArea.text = "Ошибка: " + message
                }
            }
        }
    }
}
