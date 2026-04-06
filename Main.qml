import QtQuick
import QtQuick.Controls
import QtQuick.Window
import QtQuick.Layouts
import Qt.labs.settings

Window {
    id: window
    width: 640
    height: 480
    visible: true
    title: qsTr("Docházka")
    // var months = ["Leden", "Únor", "Březen", "Duben", "Květen", "Červen", "Červenec", "Srpen", "Září", "Říjen", "Listopad", "Prosinec"]
    property var months: ["Leden", "Únor", "Březen", "Duben", "Květen", "Červen", "Červenec", "Srpen", "Září", "Říjen", "Listopad", "Prosinec"]
    property var selectedMonth: new Date()
    property int rate: 200

    onSelectedMonthChanged: {
        checkMonthEntry()
    }

    Settings {
        id: appSettings
        property string savedModelJson: ""
    }

    Column {
        // anchors.top: parent.top
        anchors.fill: parent
        height: parent.height
        width: parent.width

        // Month Selector
        RowLayout {
            // anchors.fill: paren
            height: 48
            width: parent.width
            Item {
                height: parent.height
                width: parent.width / 3
                Button {
                    flat: true

                    function getMonth() {
                        let newMonth = window.selectedMonth.getMonth() - 1
                        if (newMonth == -1)
                            newMonth = 11
                        return `${window.months[newMonth]}`
                    }

                    text: getMonth()
                    font.pixelSize: 16
                    // color: "#999999"
                    anchors.centerIn: parent

                    onClicked: {
                        let newMonth = selectedMonth.getMonth() - 1
                        let newYear = selectedMonth.getFullYear()
                        if (newMonth == -1) {
                            newMonth = 11
                            newYear--
                        }
                        window.selectedMonth = new Date(newYear, newMonth, 1)
                    }
                }
            }
            Item {
                height: parent.height
                width: parent.width / 3
                Text {

                    function getMonth() {
                        // return (new Date()).getMonth() + 1
                        const now = new Date()

                        return `${window.months[window.selectedMonth.getMonth(
                                                    )]} ${window.selectedMonth.getFullYear(
                                    )}`
                    }

                    text: getMonth()
                    font.pixelSize: 24
                    anchors.centerIn: parent
                }
            }
            Item {
                height: parent.height
                width: parent.width / 3
                Button {
                    flat: true
                    anchors.centerIn: parent
                    function getMonth() {
                        let newMonth = window.selectedMonth.getMonth() + 1
                        if (newMonth == 12)
                            newMonth = 0
                        return `${window.months[newMonth]}`
                    }

                    text: getMonth()
                    font.pixelSize: 16
                    onClicked: {
                        let newMonth = selectedMonth.getMonth() + 1
                        let newYear = selectedMonth.getFullYear()
                        if (newMonth == 12) {
                            newMonth = 0
                            newYear++
                        }
                        window.selectedMonth = new Date(newYear, newMonth, 1)
                    }
                }
            }
        }

        Rectangle {

            width: parent.width
            height: parent.height - 48 - 32
            color: "#DADADA"

            ListModel {
                id: dayModel
            }

            ListView {
                anchors.fill: parent
                anchors.leftMargin: 10
                anchors.rightMargin: 10
                model: dayModel
                spacing: 5
                clip: true
                // reuseItems:
                delegate: Column {
                    // spacing: 0
                    // anchors.fill: parent
                    width: parent.width
                    height: (model.dayOWeek === 1 || model.day === 1) ? 96 : 64
                    Rectangle {
                        width: parent.width
                        height: (model.dayOWeek === 1
                                 || model.day === 1) ? 32 : 0
                        color: "transparent"
                        Text {
                            font.pointSize: 16
                            // font.AllUppercase: 1
                            text: (model.dayOWeek === 1
                                   || model.day === 1) ? `${Math.round(
                                                             model.day / 7) + 1}. týden` : ""
                        }
                    }

                    DayComponent {
                        day: model.day
                        value: model.value
                        startH: model.startH
                        startM: model.startM
                        endH: model.endH
                        endM: model.endM
                        breakM: model.breakM
                        dayOWeek: model.dayOWeek
                        month: window.selectedMonth.getMonth()
                        year: window.selectedMonth.getFullYear()
                        parentWidth: parent.width
                        onValueChanged: {
                            dayModel.setProperty(index, "value", value)

                            finalCalc.text = finalCalc.calculateAll()
                        }
                    }
                }
            }
        }

        Rectangle {
            color: "#111111"
            height: 32
            width: parent.width
            anchors.bottom: window.bottom
            // anchors.leftMargin: 20
            Text {

                function calculateAll() {
                    let sum = 0

                    for (var i = 0; i < dayModel.count; i++) {
                        sum += parseInt(dayModel.get(i).value)
                    }

                    const hour = Math.floor(sum / 60)
                    const min = sum % 60

                    var arr = []
                    for (var j = 0; j < dayModel.count; j++) {
                        arr.push(dayModel.get(j))
                    }

                    // appSettings.savedModelJson

                    // Get old saved data
                    console.log("Saving new data")
                    console.log("Old data:")
                    console.log(appSettings.savedModelJson)
                    let oldData = JSON.parse(appSettings.savedModelJson)

                    oldData[window.selectedMonth.getFullYear(
                                )][window.selectedMonth.getMonth()] = (arr)

                    // appSettings.savedModelJson = JSON.stringify(arr)
                    appSettings.savedModelJson = JSON.stringify(oldData)
                    console.log("Data changed to: ")
                    console.log(appSettings.savedModelJson)
                    return `Celkem hodin za měsíc ${window.months[window.selectedMonth.getMonth(
                                                                      )]}: ${hour}:${min}`
                }
                id: finalCalc
                font.pointSize: 20
                // font.family: "mono"
                anchors.top: parent.top
                anchors.left: parent.left + 10
                color: "#AAAAAA"
                text: `Celkem hodin za měsíc ${window.months[window.selectedMonth.getMonth(
                        )]}: 00:00`
            }
        }
    }

    function checkMonthEntry() {
        console.log("Entering checkMonthEntry")
        if (appSettings.savedModelJson == "") {
            // Completely new instance, no months
            console.log("No saved data found")
            createNewEntries()
        } else {
            console.log("Some data found, probing more")
            console.log(appSettings.savedModelJson)
            // Some data
            const year = window.selectedMonth.getFullYear()
            const month = window.selectedMonth.getMonth()
            let data = JSON.parse(appSettings.savedModelJson)
            if (data[year.toString()][month.toString()]?.length) {
                console.log("Data for this month found")
                // Some data for this month exist
                loadMonthEntry()
            } else {
                console.log("Data for this month were not found")
                createNewMonthEntry()
            }
        }
    }

    function createNewEntries() {
        console.log("Creating completely new entry table")
        const json = `{ "${window.selectedMonth.getFullYear(
                       )}": {"${window.selectedMonth.getMonth()}": []}}`
        appSettings.savedModelJson = json
        // dayModel.append(JSON.parse(json))
        createNewMonthEntry()
    }

    function loadMonthEntry() {
        console.log("Loading saved month entries")
        console.log(appSettings.savedModelJson)
        let data = JSON.parse(appSettings.savedModelJson)
        console.log(data)
        let year = window.selectedMonth.getFullYear()
        let month = window.selectedMonth.getMonth()

        dayModel.clear()

        for (var i = 0; i < data[year.toString()][month.toString(
                                                      )].length; i++) {
            dayModel.append(data[year.toString()][month.toString()][i])
        }
    }

    function createNewMonthEntry() {
        console.log("Creating new month entry")
        const now = window.selectedMonth
        const noDays = new Date(now.getFullYear(), now.getMonth() + 1,
                                0).getDate()
        dayModel.clear()

        for (var j = 0; j < noDays; j++) {
            const week = new Date(now.getFullYear(), now.getMonth(),
                                  j + 1).getDay()
            console.log(week)
            if (week != 0 && week != 6)
                dayModel.append({
                                    "day": j + 1,
                                    "value": 0,
                                    "startH"// 👈 your data
                                    : 0,
                                    "startM": 0,
                                    "endH": 0,
                                    "endM": 0,
                                    "breakM": 30,
                                    "dayOWeek": week
                                })
        }
    }

    Component.onCompleted: {
        checkMonthEntry()
    }
}
