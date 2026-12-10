import QtQuick 2.0
import com.jolla.keyboard 1.0
import ".."

KeyboardLayout {
    id: layout
    splitSupported: false
    allowSwipeGesture: false

    // Generated from emoji-manifest.tsv; keep mappings and category order there.
    ListModel {
        id: emojiModel
        // Generated from emoji-manifest.tsv; keep mappings and category order there.
        // faces/emotions
        ListElement { category: "faces/emotions"; unicodeText: "😀"; assetFile: "1f600.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😃"; assetFile: "1f603.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😄"; assetFile: "1f604.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😁"; assetFile: "1f601.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😆"; assetFile: "1f606.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😅"; assetFile: "1f605.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😂"; assetFile: "1f602.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🤣"; assetFile: "1f923.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😊"; assetFile: "1f60a.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😇"; assetFile: "1f607.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🙂"; assetFile: "1f642.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🙃"; assetFile: "1f643.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😉"; assetFile: "1f609.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😌"; assetFile: "1f60c.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😍"; assetFile: "1f60d.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🥰"; assetFile: "1f970.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😘"; assetFile: "1f618.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😗"; assetFile: "1f617.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😙"; assetFile: "1f619.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😚"; assetFile: "1f61a.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😋"; assetFile: "1f60b.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😛"; assetFile: "1f61b.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😝"; assetFile: "1f61d.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😜"; assetFile: "1f61c.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🤪"; assetFile: "1f92a.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🤨"; assetFile: "1f928.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🧐"; assetFile: "1f9d0.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🤓"; assetFile: "1f913.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😎"; assetFile: "1f60e.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🥸"; assetFile: "1f978.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🤩"; assetFile: "1f929.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🥳"; assetFile: "1f973.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😏"; assetFile: "1f60f.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😒"; assetFile: "1f612.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😞"; assetFile: "1f61e.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😔"; assetFile: "1f614.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😟"; assetFile: "1f61f.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😕"; assetFile: "1f615.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🙁"; assetFile: "1f641.png" }
        ListElement { category: "faces/emotions"; unicodeText: "☹️"; assetFile: "2639.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😣"; assetFile: "1f623.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😖"; assetFile: "1f616.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😫"; assetFile: "1f62b.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😩"; assetFile: "1f629.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🥺"; assetFile: "1f97a.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😢"; assetFile: "1f622.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😭"; assetFile: "1f62d.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😤"; assetFile: "1f624.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😠"; assetFile: "1f620.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😡"; assetFile: "1f621.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🤔"; assetFile: "1f914.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🤐"; assetFile: "1f910.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🤗"; assetFile: "1f917.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😱"; assetFile: "1f631.png" }
        ListElement { category: "faces/emotions"; unicodeText: "😴"; assetFile: "1f634.png" }
        ListElement { category: "faces/emotions"; unicodeText: "🤮"; assetFile: "1f92e.png" }
        ListElement { category: "faces/emotions"; unicodeText: "💩"; assetFile: "1f4a9.png" }
        ListElement { category: "faces/emotions"; unicodeText: "👻"; assetFile: "1f47b.png" }
        ListElement { category: "faces/emotions"; unicodeText: "👀"; assetFile: "1f440.png" }
        // gestures/people
        ListElement { category: "gestures/people"; unicodeText: "👋"; assetFile: "1f44b.png" }
        ListElement { category: "gestures/people"; unicodeText: "🤚"; assetFile: "1f91a.png" }
        ListElement { category: "gestures/people"; unicodeText: "🖐️"; assetFile: "1f590.png" }
        ListElement { category: "gestures/people"; unicodeText: "✋"; assetFile: "270b.png" }
        ListElement { category: "gestures/people"; unicodeText: "🖖"; assetFile: "1f596.png" }
        ListElement { category: "gestures/people"; unicodeText: "👌"; assetFile: "1f44c.png" }
        ListElement { category: "gestures/people"; unicodeText: "🤌"; assetFile: "1f90c.png" }
        ListElement { category: "gestures/people"; unicodeText: "🤏"; assetFile: "1f90f.png" }
        ListElement { category: "gestures/people"; unicodeText: "✌️"; assetFile: "270c.png" }
        ListElement { category: "gestures/people"; unicodeText: "🤞"; assetFile: "1f91e.png" }
        ListElement { category: "gestures/people"; unicodeText: "🤟"; assetFile: "1f91f.png" }
        ListElement { category: "gestures/people"; unicodeText: "🤘"; assetFile: "1f918.png" }
        ListElement { category: "gestures/people"; unicodeText: "🤙"; assetFile: "1f919.png" }
        ListElement { category: "gestures/people"; unicodeText: "👈"; assetFile: "1f448.png" }
        ListElement { category: "gestures/people"; unicodeText: "👉"; assetFile: "1f449.png" }
        ListElement { category: "gestures/people"; unicodeText: "👆"; assetFile: "1f446.png" }
        ListElement { category: "gestures/people"; unicodeText: "🖕"; assetFile: "1f595.png" }
        ListElement { category: "gestures/people"; unicodeText: "👇"; assetFile: "1f447.png" }
        ListElement { category: "gestures/people"; unicodeText: "☝️"; assetFile: "261d.png" }
        ListElement { category: "gestures/people"; unicodeText: "👍"; assetFile: "1f44d.png" }
        ListElement { category: "gestures/people"; unicodeText: "👎"; assetFile: "1f44e.png" }
        ListElement { category: "gestures/people"; unicodeText: "✊"; assetFile: "270a.png" }
        ListElement { category: "gestures/people"; unicodeText: "👊"; assetFile: "1f44a.png" }
        ListElement { category: "gestures/people"; unicodeText: "🤛"; assetFile: "1f91b.png" }
        ListElement { category: "gestures/people"; unicodeText: "🤜"; assetFile: "1f91c.png" }
        ListElement { category: "gestures/people"; unicodeText: "👏"; assetFile: "1f44f.png" }
        ListElement { category: "gestures/people"; unicodeText: "🙌"; assetFile: "1f64c.png" }
        ListElement { category: "gestures/people"; unicodeText: "👐"; assetFile: "1f450.png" }
        ListElement { category: "gestures/people"; unicodeText: "🤝"; assetFile: "1f91d.png" }
        ListElement { category: "gestures/people"; unicodeText: "🙏"; assetFile: "1f64f.png" }
        ListElement { category: "gestures/people"; unicodeText: "💪"; assetFile: "1f4aa.png" }
        // hearts
        ListElement { category: "hearts"; unicodeText: "❤️"; assetFile: "2764.png" }
        ListElement { category: "hearts"; unicodeText: "🧡"; assetFile: "1f9e1.png" }
        ListElement { category: "hearts"; unicodeText: "💛"; assetFile: "1f49b.png" }
        ListElement { category: "hearts"; unicodeText: "💚"; assetFile: "1f49a.png" }
        ListElement { category: "hearts"; unicodeText: "💙"; assetFile: "1f499.png" }
        ListElement { category: "hearts"; unicodeText: "💜"; assetFile: "1f49c.png" }
        ListElement { category: "hearts"; unicodeText: "🤎"; assetFile: "1f90e.png" }
        ListElement { category: "hearts"; unicodeText: "🖤"; assetFile: "1f5a4.png" }
        ListElement { category: "hearts"; unicodeText: "🤍"; assetFile: "1f90d.png" }
        ListElement { category: "hearts"; unicodeText: "💔"; assetFile: "1f494.png" }
        ListElement { category: "hearts"; unicodeText: "❣️"; assetFile: "2763.png" }
        ListElement { category: "hearts"; unicodeText: "💕"; assetFile: "1f495.png" }
        ListElement { category: "hearts"; unicodeText: "💞"; assetFile: "1f49e.png" }
        ListElement { category: "hearts"; unicodeText: "💓"; assetFile: "1f493.png" }
        ListElement { category: "hearts"; unicodeText: "💗"; assetFile: "1f497.png" }
        // animals/nature
        ListElement { category: "animals/nature"; unicodeText: "🐶"; assetFile: "1f436.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐱"; assetFile: "1f431.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐭"; assetFile: "1f42d.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐹"; assetFile: "1f439.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐰"; assetFile: "1f430.png" }
        ListElement { category: "animals/nature"; unicodeText: "🦊"; assetFile: "1f98a.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐻"; assetFile: "1f43b.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐼"; assetFile: "1f43c.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐻‍❄️"; assetFile: "1f43b-200d-2744-fe0f.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐨"; assetFile: "1f428.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐯"; assetFile: "1f42f.png" }
        ListElement { category: "animals/nature"; unicodeText: "🦁"; assetFile: "1f981.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐮"; assetFile: "1f42e.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐷"; assetFile: "1f437.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐸"; assetFile: "1f438.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐵"; assetFile: "1f435.png" }
        ListElement { category: "animals/nature"; unicodeText: "🙈"; assetFile: "1f648.png" }
        ListElement { category: "animals/nature"; unicodeText: "🙉"; assetFile: "1f649.png" }
        ListElement { category: "animals/nature"; unicodeText: "🙊"; assetFile: "1f64a.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐔"; assetFile: "1f414.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐧"; assetFile: "1f427.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐦"; assetFile: "1f426.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐤"; assetFile: "1f424.png" }
        ListElement { category: "animals/nature"; unicodeText: "🦆"; assetFile: "1f986.png" }
        ListElement { category: "animals/nature"; unicodeText: "🦅"; assetFile: "1f985.png" }
        ListElement { category: "animals/nature"; unicodeText: "🦉"; assetFile: "1f989.png" }
        ListElement { category: "animals/nature"; unicodeText: "🦇"; assetFile: "1f987.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐺"; assetFile: "1f43a.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐗"; assetFile: "1f417.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐴"; assetFile: "1f434.png" }
        ListElement { category: "animals/nature"; unicodeText: "🦄"; assetFile: "1f984.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐝"; assetFile: "1f41d.png" }
        ListElement { category: "animals/nature"; unicodeText: "🪲"; assetFile: "1fab2.png" }
        ListElement { category: "animals/nature"; unicodeText: "🦋"; assetFile: "1f98b.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐌"; assetFile: "1f40c.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐞"; assetFile: "1f41e.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐜"; assetFile: "1f41c.png" }
        ListElement { category: "animals/nature"; unicodeText: "🕷️"; assetFile: "1f577.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐢"; assetFile: "1f422.png" }
        ListElement { category: "animals/nature"; unicodeText: "🐙"; assetFile: "1f419.png" }
        // food
        ListElement { category: "food"; unicodeText: "🍏"; assetFile: "1f34f.png" }
        ListElement { category: "food"; unicodeText: "🍎"; assetFile: "1f34e.png" }
        ListElement { category: "food"; unicodeText: "🍐"; assetFile: "1f350.png" }
        ListElement { category: "food"; unicodeText: "🍊"; assetFile: "1f34a.png" }
        ListElement { category: "food"; unicodeText: "🍋"; assetFile: "1f34b.png" }
        ListElement { category: "food"; unicodeText: "🍌"; assetFile: "1f34c.png" }
        ListElement { category: "food"; unicodeText: "🍉"; assetFile: "1f349.png" }
        ListElement { category: "food"; unicodeText: "🍇"; assetFile: "1f347.png" }
        ListElement { category: "food"; unicodeText: "🍓"; assetFile: "1f353.png" }
        ListElement { category: "food"; unicodeText: "🫐"; assetFile: "1fad0.png" }
        ListElement { category: "food"; unicodeText: "🍈"; assetFile: "1f348.png" }
        ListElement { category: "food"; unicodeText: "🍒"; assetFile: "1f352.png" }
        ListElement { category: "food"; unicodeText: "🍑"; assetFile: "1f351.png" }
        ListElement { category: "food"; unicodeText: "🥭"; assetFile: "1f96d.png" }
        ListElement { category: "food"; unicodeText: "🍍"; assetFile: "1f34d.png" }
        ListElement { category: "food"; unicodeText: "🥝"; assetFile: "1f95d.png" }
        ListElement { category: "food"; unicodeText: "🍅"; assetFile: "1f345.png" }
        ListElement { category: "food"; unicodeText: "🥑"; assetFile: "1f951.png" }
        ListElement { category: "food"; unicodeText: "🍆"; assetFile: "1f346.png" }
        ListElement { category: "food"; unicodeText: "🥕"; assetFile: "1f955.png" }
        ListElement { category: "food"; unicodeText: "🌽"; assetFile: "1f33d.png" }
        ListElement { category: "food"; unicodeText: "🌶️"; assetFile: "1f336.png" }
        ListElement { category: "food"; unicodeText: "🫑"; assetFile: "1fad1.png" }
        ListElement { category: "food"; unicodeText: "🥒"; assetFile: "1f952.png" }
        ListElement { category: "food"; unicodeText: "🥬"; assetFile: "1f96c.png" }
        ListElement { category: "food"; unicodeText: "🥦"; assetFile: "1f966.png" }
        ListElement { category: "food"; unicodeText: "🧄"; assetFile: "1f9c4.png" }
        ListElement { category: "food"; unicodeText: "🧅"; assetFile: "1f9c5.png" }
        ListElement { category: "food"; unicodeText: "🍄"; assetFile: "1f344.png" }
        ListElement { category: "food"; unicodeText: "🥜"; assetFile: "1f95c.png" }
        // activities
        ListElement { category: "activities"; unicodeText: "⚽"; assetFile: "26bd.png" }
        ListElement { category: "activities"; unicodeText: "🏀"; assetFile: "1f3c0.png" }
        ListElement { category: "activities"; unicodeText: "🏈"; assetFile: "1f3c8.png" }
        ListElement { category: "activities"; unicodeText: "⚾"; assetFile: "26be.png" }
        ListElement { category: "activities"; unicodeText: "🥎"; assetFile: "1f94e.png" }
        ListElement { category: "activities"; unicodeText: "🎾"; assetFile: "1f3be.png" }
        ListElement { category: "activities"; unicodeText: "🏐"; assetFile: "1f3d0.png" }
        ListElement { category: "activities"; unicodeText: "🏉"; assetFile: "1f3c9.png" }
        ListElement { category: "activities"; unicodeText: "🥏"; assetFile: "1f94f.png" }
        ListElement { category: "activities"; unicodeText: "🎱"; assetFile: "1f3b1.png" }
        ListElement { category: "activities"; unicodeText: "🪀"; assetFile: "1fa80.png" }
        ListElement { category: "activities"; unicodeText: "🏓"; assetFile: "1f3d3.png" }
        ListElement { category: "activities"; unicodeText: "🏸"; assetFile: "1f3f8.png" }
        ListElement { category: "activities"; unicodeText: "🏒"; assetFile: "1f3d2.png" }
        ListElement { category: "activities"; unicodeText: "🏑"; assetFile: "1f3d1.png" }
        ListElement { category: "activities"; unicodeText: "🥍"; assetFile: "1f94d.png" }
        ListElement { category: "activities"; unicodeText: "🏏"; assetFile: "1f3cf.png" }
        ListElement { category: "activities"; unicodeText: "🪃"; assetFile: "1fa83.png" }
        ListElement { category: "activities"; unicodeText: "🥅"; assetFile: "1f945.png" }
        ListElement { category: "activities"; unicodeText: "⛳"; assetFile: "26f3.png" }
        // travel
        ListElement { category: "travel"; unicodeText: "🚗"; assetFile: "1f697.png" }
        ListElement { category: "travel"; unicodeText: "🚕"; assetFile: "1f695.png" }
        ListElement { category: "travel"; unicodeText: "🚙"; assetFile: "1f699.png" }
        ListElement { category: "travel"; unicodeText: "🚌"; assetFile: "1f68c.png" }
        ListElement { category: "travel"; unicodeText: "🚎"; assetFile: "1f68e.png" }
        ListElement { category: "travel"; unicodeText: "🏎️"; assetFile: "1f3ce.png" }
        ListElement { category: "travel"; unicodeText: "🚓"; assetFile: "1f693.png" }
        ListElement { category: "travel"; unicodeText: "🚑"; assetFile: "1f691.png" }
        ListElement { category: "travel"; unicodeText: "🚒"; assetFile: "1f692.png" }
        ListElement { category: "travel"; unicodeText: "🚐"; assetFile: "1f690.png" }
        ListElement { category: "travel"; unicodeText: "🛻"; assetFile: "1f6fb.png" }
        ListElement { category: "travel"; unicodeText: "🚚"; assetFile: "1f69a.png" }
        ListElement { category: "travel"; unicodeText: "🚛"; assetFile: "1f69b.png" }
        ListElement { category: "travel"; unicodeText: "🚜"; assetFile: "1f69c.png" }
        ListElement { category: "travel"; unicodeText: "🛵"; assetFile: "1f6f5.png" }
        ListElement { category: "travel"; unicodeText: "🏍️"; assetFile: "1f3cd.png" }
        ListElement { category: "travel"; unicodeText: "🛺"; assetFile: "1f6fa.png" }
        ListElement { category: "travel"; unicodeText: "🚲"; assetFile: "1f6b2.png" }
        ListElement { category: "travel"; unicodeText: "🛴"; assetFile: "1f6f4.png" }
        ListElement { category: "travel"; unicodeText: "🚨"; assetFile: "1f6a8.png" }
        ListElement { category: "travel"; unicodeText: "🚔"; assetFile: "1f694.png" }
        ListElement { category: "travel"; unicodeText: "🚍"; assetFile: "1f68d.png" }
        ListElement { category: "travel"; unicodeText: "🚘"; assetFile: "1f698.png" }
        ListElement { category: "travel"; unicodeText: "🚖"; assetFile: "1f696.png" }
        ListElement { category: "travel"; unicodeText: "✈️"; assetFile: "2708.png" }
        // objects
        ListElement { category: "objects"; unicodeText: "⌚"; assetFile: "231a.png" }
        ListElement { category: "objects"; unicodeText: "📱"; assetFile: "1f4f1.png" }
        ListElement { category: "objects"; unicodeText: "💻"; assetFile: "1f4bb.png" }
        ListElement { category: "objects"; unicodeText: "⌨️"; assetFile: "2328.png" }
        ListElement { category: "objects"; unicodeText: "🖥️"; assetFile: "1f5a5.png" }
        ListElement { category: "objects"; unicodeText: "🖨️"; assetFile: "1f5a8.png" }
        ListElement { category: "objects"; unicodeText: "🖱️"; assetFile: "1f5b1.png" }
        ListElement { category: "objects"; unicodeText: "💽"; assetFile: "1f4bd.png" }
        ListElement { category: "objects"; unicodeText: "💾"; assetFile: "1f4be.png" }
        ListElement { category: "objects"; unicodeText: "💿"; assetFile: "1f4bf.png" }
        ListElement { category: "objects"; unicodeText: "📷"; assetFile: "1f4f7.png" }
        ListElement { category: "objects"; unicodeText: "📸"; assetFile: "1f4f8.png" }
        ListElement { category: "objects"; unicodeText: "📹"; assetFile: "1f4f9.png" }
        ListElement { category: "objects"; unicodeText: "🎥"; assetFile: "1f3a5.png" }
        ListElement { category: "objects"; unicodeText: "📞"; assetFile: "1f4de.png" }
        ListElement { category: "objects"; unicodeText: "☎️"; assetFile: "260e.png" }
        ListElement { category: "objects"; unicodeText: "📺"; assetFile: "1f4fa.png" }
        ListElement { category: "objects"; unicodeText: "📻"; assetFile: "1f4fb.png" }
        ListElement { category: "objects"; unicodeText: "🎙️"; assetFile: "1f399.png" }
        ListElement { category: "objects"; unicodeText: "⏰"; assetFile: "23f0.png" }
        ListElement { category: "objects"; unicodeText: "⌛"; assetFile: "231b.png" }
        ListElement { category: "objects"; unicodeText: "🔋"; assetFile: "1f50b.png" }
        ListElement { category: "objects"; unicodeText: "🔌"; assetFile: "1f50c.png" }
        ListElement { category: "objects"; unicodeText: "💡"; assetFile: "1f4a1.png" }
        ListElement { category: "objects"; unicodeText: "🔦"; assetFile: "1f526.png" }
        // symbols
        ListElement { category: "symbols"; unicodeText: "✅"; assetFile: "2705.png" }
        ListElement { category: "symbols"; unicodeText: "❌"; assetFile: "274c.png" }
        ListElement { category: "symbols"; unicodeText: "❗"; assetFile: "2757.png" }
        ListElement { category: "symbols"; unicodeText: "❓"; assetFile: "2753.png" }
        ListElement { category: "symbols"; unicodeText: "⚠️"; assetFile: "26a0.png" }
        ListElement { category: "symbols"; unicodeText: "🚫"; assetFile: "1f6ab.png" }
        ListElement { category: "symbols"; unicodeText: "⭕"; assetFile: "2b55.png" }
        ListElement { category: "symbols"; unicodeText: "💯"; assetFile: "1f4af.png" }
        ListElement { category: "symbols"; unicodeText: "🔥"; assetFile: "1f525.png" }
        ListElement { category: "symbols"; unicodeText: "✨"; assetFile: "2728.png" }
        ListElement { category: "symbols"; unicodeText: "⭐"; assetFile: "2b50.png" }
        ListElement { category: "symbols"; unicodeText: "🌟"; assetFile: "1f31f.png" }
        ListElement { category: "symbols"; unicodeText: "💥"; assetFile: "1f4a5.png" }
        ListElement { category: "symbols"; unicodeText: "💫"; assetFile: "1f4ab.png" }
        ListElement { category: "symbols"; unicodeText: "♻️"; assetFile: "267b.png" }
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
