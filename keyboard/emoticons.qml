import QtQuick 2.0
import com.jolla.keyboard 1.0
import ".."

KeyboardLayout {
    id: layout
    splitSupported: false
    allowSwipeGesture: false

    ListModel {
        id: emojiModel
        ListElement { unicodeText: "😀"; assetFile: "1f600.png" }
        ListElement { unicodeText: "😃"; assetFile: "1f603.png" }
        ListElement { unicodeText: "😄"; assetFile: "1f604.png" }
        ListElement { unicodeText: "😁"; assetFile: "1f601.png" }
        ListElement { unicodeText: "😆"; assetFile: "1f606.png" }
        ListElement { unicodeText: "😅"; assetFile: "1f605.png" }
        ListElement { unicodeText: "😂"; assetFile: "1f602.png" }
        ListElement { unicodeText: "🤣"; assetFile: "1f923.png" }
        ListElement { unicodeText: "😊"; assetFile: "1f60a.png" }
        ListElement { unicodeText: "😇"; assetFile: "1f607.png" }
        ListElement { unicodeText: "🙂"; assetFile: "1f642.png" }
        ListElement { unicodeText: "😉"; assetFile: "1f609.png" }
        ListElement { unicodeText: "😍"; assetFile: "1f60d.png" }
        ListElement { unicodeText: "🥰"; assetFile: "1f970.png" }
        ListElement { unicodeText: "😘"; assetFile: "1f618.png" }
        ListElement { unicodeText: "😋"; assetFile: "1f60b.png" }
        ListElement { unicodeText: "😜"; assetFile: "1f61c.png" }
        ListElement { unicodeText: "🤪"; assetFile: "1f92a.png" }
        ListElement { unicodeText: "🤔"; assetFile: "1f914.png" }
        ListElement { unicodeText: "🤐"; assetFile: "1f910.png" }
        ListElement { unicodeText: "🤨"; assetFile: "1f928.png" }
        ListElement { unicodeText: "😎"; assetFile: "1f60e.png" }
        ListElement { unicodeText: "🥳"; assetFile: "1f973.png" }
        ListElement { unicodeText: "🤗"; assetFile: "1f917.png" }
        ListElement { unicodeText: "😢"; assetFile: "1f622.png" }
        ListElement { unicodeText: "😭"; assetFile: "1f62d.png" }
        ListElement { unicodeText: "😡"; assetFile: "1f621.png" }
        ListElement { unicodeText: "😱"; assetFile: "1f631.png" }
        ListElement { unicodeText: "😴"; assetFile: "1f634.png" }
        ListElement { unicodeText: "🤮"; assetFile: "1f92e.png" }
        ListElement { unicodeText: "💩"; assetFile: "1f4a9.png" }
        ListElement { unicodeText: "👻"; assetFile: "1f47b.png" }
        ListElement { unicodeText: "👍"; assetFile: "1f44d.png" }
        ListElement { unicodeText: "👎"; assetFile: "1f44e.png" }
        ListElement { unicodeText: "👏"; assetFile: "1f44f.png" }
        ListElement { unicodeText: "🙌"; assetFile: "1f64c.png" }
        ListElement { unicodeText: "👋"; assetFile: "1f44b.png" }
        ListElement { unicodeText: "🤝"; assetFile: "1f91d.png" }
        ListElement { unicodeText: "🙏"; assetFile: "1f64f.png" }
        ListElement { unicodeText: "💪"; assetFile: "1f4aa.png" }
        ListElement { unicodeText: "🤞"; assetFile: "1f91e.png" }
        ListElement { unicodeText: "✌"; assetFile: "270c.png" }
        ListElement { unicodeText: "👌"; assetFile: "1f44c.png" }
        ListElement { unicodeText: "👉"; assetFile: "1f449.png" }
        ListElement { unicodeText: "👈"; assetFile: "1f448.png" }
        ListElement { unicodeText: "👆"; assetFile: "1f446.png" }
        ListElement { unicodeText: "👇"; assetFile: "1f447.png" }
        ListElement { unicodeText: "👀"; assetFile: "1f440.png" }
        ListElement { unicodeText: "❤"; assetFile: "2764.png" }
        ListElement { unicodeText: "🧡"; assetFile: "1f9e1.png" }
        ListElement { unicodeText: "💛"; assetFile: "1f49b.png" }
        ListElement { unicodeText: "💚"; assetFile: "1f49a.png" }
        ListElement { unicodeText: "💙"; assetFile: "1f499.png" }
        ListElement { unicodeText: "💜"; assetFile: "1f49c.png" }
        ListElement { unicodeText: "🖤"; assetFile: "1f5a4.png" }
        ListElement { unicodeText: "💔"; assetFile: "1f494.png" }
        ListElement { unicodeText: "🐶"; assetFile: "1f436.png" }
        ListElement { unicodeText: "🐱"; assetFile: "1f431.png" }
        ListElement { unicodeText: "🐭"; assetFile: "1f42d.png" }
        ListElement { unicodeText: "🐹"; assetFile: "1f439.png" }
        ListElement { unicodeText: "🐰"; assetFile: "1f430.png" }
        ListElement { unicodeText: "🦊"; assetFile: "1f98a.png" }
        ListElement { unicodeText: "🐻"; assetFile: "1f43b.png" }
        ListElement { unicodeText: "🐼"; assetFile: "1f43c.png" }
        ListElement { unicodeText: "🐨"; assetFile: "1f428.png" }
        ListElement { unicodeText: "🐯"; assetFile: "1f42f.png" }
        ListElement { unicodeText: "🦁"; assetFile: "1f981.png" }
        ListElement { unicodeText: "🐮"; assetFile: "1f42e.png" }
        ListElement { unicodeText: "🐷"; assetFile: "1f437.png" }
        ListElement { unicodeText: "🐸"; assetFile: "1f438.png" }
        ListElement { unicodeText: "🐵"; assetFile: "1f435.png" }
        ListElement { unicodeText: "🐔"; assetFile: "1f414.png" }
        ListElement { unicodeText: "🐧"; assetFile: "1f427.png" }
        ListElement { unicodeText: "🐦"; assetFile: "1f426.png" }
        ListElement { unicodeText: "🦄"; assetFile: "1f984.png" }
        ListElement { unicodeText: "🐝"; assetFile: "1f41d.png" }
        ListElement { unicodeText: "🦋"; assetFile: "1f98b.png" }
        ListElement { unicodeText: "🐞"; assetFile: "1f41e.png" }
        ListElement { unicodeText: "🐢"; assetFile: "1f422.png" }
        ListElement { unicodeText: "🐙"; assetFile: "1f419.png" }
    }

    GridView {
        id: emojiGrid
        width: parent.width
        height: 3 * layout.keyHeight
        clip: true
        interactive: true
        boundsBehavior: Flickable.StopAtBounds
        flickableDirection: Flickable.VerticalFlick
        cellWidth: width / (layout.portraitMode ? 8 : 12)
        cellHeight: layout.keyHeight
        model: emojiModel

        delegate: EmojiPictureKey {
            width: emojiGrid.cellWidth
            height: emojiGrid.cellHeight
            text: unicodeText
            imageSource: "twemoji/72x72/" + assetFile
        }
    }

    KeyboardRow {
        splitIndex: 2

        FunctionKey {
            caption: "ABC"
            implicitWidth: functionKeyWidth
            keyType: KeyType.SymbolKey
            onClicked: canvas.switchToPreviousCharacterLayout()
        }
        SpacebarKey {}
        EnterKey {}
        BackspaceKey {}
    }
}
