import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import qs
import qs.Popups
import qs.Services

AnimatedPopup {
    background: Settings.styles.time.calendar.background

    Rectangle {
        radius: 8
        color: Settings.styles.time.calendar.header.background
        Layout.fillWidth: true
        implicitHeight: controls.implicitHeight + 10

        CalendarControls {
            id: controls

            anchors {
                left: parent.left
                right: parent.right
                verticalCenter: parent.verticalCenter
                leftMargin: 8
                rightMargin: 8
            }

            month: grid.month
            year: grid.year
            onMonthChangeRequested: month => grid.month = month
            onYearChangeRequested: year => grid.year = year
            onResetRequested: {
                grid.year = TimeService.now.getFullYear();
                grid.month = TimeService.now.getMonth();
            }
        }
    }

    DayOfWeekRow {
        id: dayOfWeek

        Layout.fillWidth: true
        locale: Settings.locale
        palette.text: Settings.styles.time.calendar.week.foreground
    }

    MonthView {
        id: grid
    }
}
