import QtQuick
import QtQuick.Layouts
import qs.sdk
import qs.reusables

SettingsTab {
    id: root

    fillPage: true
    edgeMargin: 0
    bottomEdgeMargin: 0
    topPadding: 0
    bottomPadding: 0
    spacing: 0
    leftPadding: root.plugin ? root.plugin.s(8) : 8
    rightPadding: leftPadding

    Loader {
        Layout.fillWidth: true
        Layout.fillHeight: true
        source: "CompositorPopup.qml"

        onLoaded: {
            if (!item) return;
            item.plugin = Qt.binding(() => root.plugin);
            item.popupId = "panel";
            if (item.embedded !== undefined) item.embedded = true;
            item.shown = Qt.binding(() => root.active);
        }
    }
}
