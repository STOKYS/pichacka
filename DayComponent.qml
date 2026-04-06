import QtQuick
import QtQuick.Controls
import QtQuick.Window
import QtQuick.Layouts

Rectangle {
    id: root
    property int day
    property int value
    property int startH
    property int startM
    property int endH
    property int endM
    property int breakM
    property int parentWidth
    property int dayOWeek

    property int month
    property int year

    width: parentWidth // specify width
    height: 64
    color: value == 0 ? "#FFDDDD" : "#FFFFFF"
    radius: 5

    property var today: new Date()

    border.width: (today.getDate() === day && today.getMonth() === month
                   && today.getFullYear() === year) ? 2 : 0
    border.color: "#2286c5"

    // anchors.top: parent.top - 64
    // anchors.topMargin: (dayOWeek == 1 ? 10 : 0)
    RowLayout {

        spacing: 5
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.topMargin: 3
        anchors.bottomMargin: 3

        // Day number rectangle
        Item {

            width: 32
            height: 32

            Text {
                color: "#555555"
                font.weight: 700
                font.pointSize: 20
                text: `${day.toString()}.`
            }
        }

        // Od item
        Item {

            // Layout.fillWidth: true
            height: parent.height
            width: 96

            // color: "blue"
            Column {

                height: parent.height
                width: parent.width

                Item {
                    // anchors.fill: parent
                    height: parent.height / 5 * 2
                    width: parent.width
                    Text {
                        text: "PŘÍCHOD .."
                    }
                }

                Row {

                    height: parent.height / 5 * 3
                    width: parent.width
                    TextField {
                        id: prichodhh
                        width: 48
                        height: parent.height
                        placeholderText: "H"
                        inputMethodHints: Qt.ImhDigitsOnly
                        onActiveFocusChanged: {
                            if (activeFocus) {
                                // Select all text when the field gains focus
                                selectAll()
                            }
                        }
                        onEditingFinished: {
                            let value = parseInt(text)

                            if (isNaN(value))
                                value = 0

                            if (value > 23)
                                value = 23
                            if (value < 0)
                                value = 0

                            dayModel.setProperty(index, "startH", value)

                            resultTime.text = resultTime.calculate()
                        }
                        text: model.startH.toString()
                    }
                    TextField {
                        id: prichodmm
                        width: 48
                        height: parent.height
                        placeholderText: "M"
                        inputMethodHints: Qt.ImhDigitsOnly
                        onActiveFocusChanged: {
                            if (activeFocus) {
                                // Select all text when the field gains focus
                                selectAll()
                            }
                        }
                        onEditingFinished: {
                            let value = parseInt(text)

                            if (isNaN(value))
                                value = 0

                            if (value > 55)
                                value = 55
                            if (value < 0)
                                value = 0

                            value = Math.round(value / 5) * 5

                            dayModel.setProperty(index, "startM", value)

                            resultTime.text = resultTime.calculate()
                        }
                        text: model.startM.toString()
                    }
                }
            }
        }

        Item {

            // Layout.fillWidth: true
            height: parent.height
            width: 96

            // color: "red"
            Column {

                height: parent.height
                width: parent.width

                Item {
                    // anchors.fill: parent
                    height: parent.height / 5 * 2
                    width: parent.width
                    Text {
                        text: "ODCHOD .."
                    }
                }

                Row {

                    height: parent.height / 5 * 3
                    width: parent.width
                    TextField {
                        id: odchodhh
                        width: 48
                        height: parent.height

                        placeholderText: "H"
                        inputMethodHints: Qt.ImhDigitsOnly
                        onActiveFocusChanged: {
                            if (activeFocus) {
                                // Select all text when the field gains focus
                                selectAll()
                            }
                        }
                        onEditingFinished: {
                            let value = parseInt(text)

                            if (isNaN(value))
                                value = 0

                            if (value > 23)
                                value = 23
                            if (value < 0)
                                value = 0

                            dayModel.setProperty(index, "endH", value)

                            resultTime.text = resultTime.calculate()
                        }
                        text: model.endH.toString()
                    }
                    TextField {
                        id: odchodmm
                        width: 48
                        height: parent.height

                        placeholderText: "M"
                        inputMethodHints: Qt.ImhDigitsOnly
                        onActiveFocusChanged: {
                            if (activeFocus) {
                                // Select all text when the field gains focus
                                selectAll()
                            }
                        }
                        onEditingFinished: {
                            let value = parseInt(text)

                            if (isNaN(value))
                                value = 0

                            if (value > 55)
                                value = 55
                            if (value < 0)
                                value = 0

                            value = Math.round(value / 5) * 5

                            dayModel.setProperty(index, "endM", value)

                            resultTime.text = resultTime.calculate()
                        }
                        text: model.endM.toString()
                    }
                }
            }
        }

        Item {

            // Layout.fillWidth: true
            height: parent.height
            width: 64

            // color: "blue"
            Column {

                height: parent.height
                width: parent.width

                Item {
                    // anchors.fill: parent
                    height: parent.height / 5 * 2
                    width: parent.width
                    Text {
                        text: "PŘESTÁVKA .."
                    }
                }

                Row {

                    height: parent.height / 5 * 3
                    width: parent.width

                    TextField {
                        id: prestavka
                        width: 64
                        height: parent.height
                        placeholderText: "M"
                        inputMethodHints: Qt.ImhDigitsOnly
                        onActiveFocusChanged: {
                            if (activeFocus) {
                                // Select all text when the field gains focus
                                selectAll()
                            }
                        }
                        onEditingFinished: {
                            let value = parseInt(text)

                            if (isNaN(value))
                                value = 0

                            if (value < 0)
                                value = 0

                            value = Math.round(value / 5) * 5

                            dayModel.setProperty(index, "breakM", value)
                            resultTime.text = resultTime.calculate()
                        }
                        text: model.breakM.toString()
                    }
                }
            }
        }

        Item {
            // color: "green"
            Layout.fillWidth: true

            height: parent.height
            width: 96
            Column {

                height: parent.height
                width: parent.width

                Item {
                    // anchors.fill: parent
                    height: parent.height / 5 * 2
                    width: parent.width
                    Text {
                        anchors.centerIn: parent

                        text: "CELKEM"
                    }
                }

                Item {
                    height: parent.height / 5 * 3
                    width: parent.width
                    Text {
                        anchors.centerIn: parent

                        id: resultTime

                        function calculate() {
                            console.log("im recalculating")

                            const s_hour = parseInt(prichodhh.text)
                            const s_minute = parseInt(prichodmm.text)

                            const l_hour = parseInt(odchodhh.text)
                            const l_minute = parseInt(odchodmm.text)

                            const prestavecka = parseInt(prestavka.text)

                            const s_conv = s_hour * 60 + s_minute
                            const l_conv = l_hour * 60 + l_minute

                            const diff = l_conv - s_conv - prestavecka

                            if (diff < 0)
                                return "00:00"

                            root.value = diff

                            // if (diff) root.valueChanged(diff)
                            const r_hour = Math.floor(diff / 60)
                            const r_min = diff % 60

                            // root.complete = diff
                            if (isNaN(r_hour) || isNaN(r_min))
                                return "00:00"

                            return `${r_hour}:${r_min}`
                        }

                        font.pointSize: 24
                        text: calculate()
                    }
                }
            }
        }
    }
}
