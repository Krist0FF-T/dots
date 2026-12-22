pragma ComponentBehavior: Bound
import qs.osd
import qs.lock
import QtQuick
import Quickshell
import Quickshell.Io

ShellRoot {
    id: root

    property bool showOsd: true

    LazyLoader {
        active: root.showOsd
        OSD {}
    }

    IpcHandler {
        target: "osd"

        function toggle(): bool {
            root.showOsd = !root.showOsd
        }
    }

    Lock {}
}
