import QtQuick 2.0
import Sailfish.Silica 1.0
import com.jolla.keyboard 1.0

BackgroundItem {
    id: emojiKey

    property string text
    property url imageSource

    onClicked: MInputMethodQuick.sendCommit(text)

    Image {
        anchors.centerIn: parent
        width: Math.min(parent.width, parent.height) * 0.72
        height: width
        sourceSize.width: width
        sourceSize.height: width
        asynchronous: true
        source: emojiKey.imageSource
        fillMode: Image.PreserveAspectFit
        smooth: true
    }
}
