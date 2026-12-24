import QtQuick 2.0
import QtTest 1.1

Item {
    width: 240
    height: 240

    property int commits: 0

    Flickable {
        id: flickable
        anchors.fill: parent
        contentWidth: width
        contentHeight: 600
        boundsBehavior: Flickable.StopAtBounds
        flickableDirection: Flickable.VerticalFlick

        Rectangle {
            id: delegate
            width: flickable.width
            height: 80
            color: mouseArea.pressed ? "blue" : "gray"

            MouseArea {
                id: mouseArea
                anchors.fill: parent
                onClicked: commits += 1
            }
        }
    }

    TestCase {
        name: "FlickableDelegateClick"
        when: windowShown

        function init() {
            commits = 0
            flickable.contentY = 0
        }

        function test_tapCommitsExactlyOnce() {
            mouseClick(delegate, delegate.width / 2, delegate.height / 2)
            compare(commits, 1)
        }

        function test_verticalDragIsStolenAndDoesNotCommit() {
            // Coordinates are relative to the Flickable, because the delegate moves while it scrolls.
            mousePress(flickable, flickable.width / 2, 70)
            for (var y = 60; y >= 10; y -= 10)
                mouseMove(flickable, flickable.width / 2, y, 20)
            mouseRelease(flickable, flickable.width / 2, 10)
            compare(commits, 0)
        }
    }
}
