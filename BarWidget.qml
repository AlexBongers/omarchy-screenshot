import QtQuick
import qs.Commons as Commons
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "exl999.screenshot"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  property bool popupOpen: false
  function close() { popupOpen = false }

  function triggerCapture(cmd) {
    root.popupOpen = false
    root.bar.run(cmd)
  }

  Commons.Translations {
    id: strings
    directory: Qt.resolvedUrl("i18n")
  }

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "󰄀"
    tooltipText: strings.t("tooltip")
    onPressed: function(mouseButton) {
      if (mouseButton === Qt.RightButton) {
        root.popupOpen = !root.popupOpen
      } else {
        root.triggerCapture("omarchy-capture-screenshot")
      }
    }
  }

  PopupCard {
    id: popup
    anchorItem: root
    bar: root.bar
    owner: root
    open: root.popupOpen
    contentWidth: popup.fittedContentWidth(Style.space(200))
    contentHeight: popup.fittedContentHeight(column.implicitHeight)

    Column {
      id: column
      width: parent.width
      spacing: Style.space(4)

      Text {
        textFormat: Text.PlainText
        text: strings.t("title")
        color: Commons.Color.popups.text
        font.family: Style.font.family
        font.pixelSize: Style.font.subtitle
        font.bold: true
        bottomPadding: Style.space(4)
      }

      Repeater {
        model: [
          { icon: "󰒉", label: strings.t("region"), cmd: "omarchy-capture-screenshot region" },
          { icon: "󰖯", label: strings.t("window"), cmd: "omarchy-capture-screenshot windows" },
          { icon: "󰊓", label: strings.t("fullscreen"), cmd: "omarchy-capture-screenshot fullscreen" },
          { icon: "󰊄", label: strings.t("ocr"), cmd: "omarchy-capture-text" }
        ]

        delegate: Rectangle {
          id: row
          required property var modelData
          width: column.width
          height: Style.space(30)
          radius: Style.space(6)
          color: rowMouse.containsMouse ? Commons.Color.popups.hover : "transparent"

          Row {
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: Style.space(8)
            anchors.rightMargin: Style.space(8)
            spacing: Style.space(8)

            Text {
              textFormat: Text.PlainText
              text: row.modelData.icon
              color: Commons.Color.popups.text
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              anchors.verticalCenter: parent.verticalCenter
            }

            Text {
              textFormat: Text.PlainText
              text: row.modelData.label
              color: Commons.Color.popups.text
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              anchors.verticalCenter: parent.verticalCenter
              elide: Text.ElideRight
            }
          }

          MouseArea {
            id: rowMouse
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: root.triggerCapture(row.modelData.cmd)
          }
        }
      }
    }
  }
}
