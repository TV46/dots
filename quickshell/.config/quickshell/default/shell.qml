import Quickshell
import Quickshell.Io
import QtQuick
import Quickshell.Hyprland

Scope {
  id: root

  // add a property in the root
  property string time

  Variants {
    model: Quickshell.screens

    delegate: Component {
      PanelWindow {
          Rectangle {
            color: "#7992d8"
            anchors.fill: parent
            radius: 20
          }
        required property var modelData
        screen: modelData
        color: "transparent"
        anchors {
          top: true
          left: true
          right: true
        }

        implicitHeight: 35

        Text {
    
          anchors.centerIn: parent

          // bind the text to the root object's time property
          text: root.time
        }
      }
    }
  }

  Process {
    id: dateProc
    command: ["date"]
    running: true

    stdout: StdioCollector {
      // update the property instead of the clock directly
      onStreamFinished: root.time = this.text
    }
  }

  Timer {
    interval: 1000
    running: true
    repeat: true
    onTriggered: dateProc.running = true
  }
}