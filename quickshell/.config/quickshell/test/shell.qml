import Quickshell
import Quickshell.Io
import QtQuick
import Quickshell.Hyprland

Scope {
  id: root

  PanelWindow {
    color: "transparent"
    implicitHeight: 35

    anchors {
      top: true
      left: true
      right: true
    }

    Rectangle {
      color: "#7992d8"
      anchors.fill: parent
      radius: 20
    }

    // widgets
    clock {}
  }
}