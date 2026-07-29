"use strict";

var QBRadialMenu = null;
var toggleConfig = false;
var keybindConfig = "F1";

function purgeRadialDom() {
    document.querySelectorAll(".radial-backdrop, .menuHolder").forEach(function (el) {
        el.remove();
    });
}

function closeRadialMenu(fromNui, delay) {
    if (QBRadialMenu) {
        var menu = QBRadialMenu;
        QBRadialMenu = null;
        menu.close(fromNui === true, delay);
    } else if (!fromNui) {
        $.post("https://rx-radialmenu/closeRadial", JSON.stringify({ delay: !!delay }));
    }
    purgeRadialDom();
}

function createMenu(items) {
    if (QBRadialMenu) {
        QBRadialMenu.destroy();
        QBRadialMenu = null;
    }

    purgeRadialDom();

    QBRadialMenu = new RadialMenu({
        parent: document.body,
        size: 420,
        menuItems: items,
        onClick: function (item) {
            if (item.shouldClose) {
                QBRadialMenu.close(true);
            }

            if (item.items == null && item.shouldClose != null) {
                $.post(
                    "https://rx-radialmenu/selectItem",
                    JSON.stringify({
                        itemData: item,
                    })
                );
            }
        },
    });
}

function onRadialKeyUp(e) {
    if (!QBRadialMenu || toggleConfig) return;
    if (e.key === keybindConfig || e.key === keybindConfig.toLowerCase()) {
        closeRadialMenu(false);
    }
}

function onRadialKeyDown(e) {
    if (!QBRadialMenu || !toggleConfig) return;
    if (e.key === keybindConfig || e.key === keybindConfig.toLowerCase()) {
        closeRadialMenu(false);
    }
}

function onRadialEscape(e) {
    if (e.key === "Escape") {
        closeRadialMenu(false);
    }
}

$(document).ready(function () {
    $(document).on("keyup.radialmenu", onRadialKeyUp);
    $(document).on("keydown.radialmenu", onRadialKeyDown);
    $(document).on("keydown.radialmenu-escape", onRadialEscape);

    window.addEventListener("message", function (event) {
        if (event.data.action !== "ui") return;

        toggleConfig = event.data.toggle;
        keybindConfig = event.data.keybind || "F1";

        if (event.data.radial) {
            createMenu(event.data.items);
            QBRadialMenu.open();
        } else {
            closeRadialMenu(true, true);
        }
    });
});
