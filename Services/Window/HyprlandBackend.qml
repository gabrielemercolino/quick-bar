import QtQuick
import Quickshell.Hyprland

WindowBackend {
    id: root

    readonly property var toplevel: Hyprland.activeToplevel
    readonly property var workspace: Hyprland.focusedWorkspace

    appId: toplevel?.lastIpcObject?.class ?? ""
    title: toplevel?.lastIpcObject?.initialTitle ?? ""
    hasWindow: (workspace?.toplevels.values.length ?? 0) > 0 && title.length > 0

    Component.onCompleted: {
        Hyprland.rawEvent.connect(onRawEvent);
        Hyprland.refreshToplevels();
    }

    function onRawEvent(event) {
        const relevant = ["openlayer", "closelayer", "openwindow", "closewindow", "windowtitle", "windowtitlev2", "urgent", "activewindow", "activewindowv2", "workspace"];
        if (relevant.includes(event.name))
            Hyprland.refreshToplevels();
    }
}
