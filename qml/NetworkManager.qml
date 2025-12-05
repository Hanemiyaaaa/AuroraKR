import QtQuick 2.0

QtObject {
    id: root

    signal success(string json)
    signal error(string message)

    function loadSchedule(groupId, startDate, finishDate) {
        if (!groupId || !startDate || !finishDate) {
            root.error("Не заполнены все поля.")
            return
        }

        // Формируем URL
        var url = "https://ruz.fa.ru/api/schedule/group/" +
                  groupId +
                  "?start=" + startDate +
                  "&finish=" + finishDate

        var xhr = new XMLHttpRequest()
        xhr.open("GET", url)
        xhr.timeout = 15000   // 15 секунд

        xhr.onreadystatechange = function() {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                if (xhr.status === 200) {
                    root.success(xhr.responseText)
                } else {
                    root.error("HTTP error: " + xhr.status)
                }
            }
        }

        xhr.onerror = function() {
            root.error("Ошибка сети.")
        }

        xhr.ontimeout = function() {
            root.error("Таймаут запроса.")
        }

        xhr.send()
    }
}
