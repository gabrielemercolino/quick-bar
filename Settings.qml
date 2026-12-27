pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property var config: ({})
    readonly property var locale: Qt.locale(config.locale ?? "it_IT")

    readonly property var colors: merge({
        base00: "#1a1b26",
        base01: "#16161e",
        base02: "#2f3549",
        base03: "#444b6a",
        base04: "#787c99",
        base05: "#a9b1d6",
        base06: "#cbccd1",
        base07: "#d5d6db",
        base08: "#f7768e",
        base09: "#ff9e64",
        base0A: "#e0af68",
        base0B: "#9ece6a",
        base0C: "#73daca",
        base0D: "#7aa2f7",
        base0E: "#bb9af7",
        base0F: "#ff007c"
    }, config.palette, "palette.")

    readonly property var styles: merge(defaults(colors), config.widgets, "widgets.")

    function defaults(c) {
        const accent = {
            normal: c.base0E,
            hover: c.base08
        };
        return {
            windowTitle: {
                background: c.base01,
                foreground: c.base05,
                fontSize: 14
            },
            workspaces: {
                background: c.base01,
                button: {
                    background: {
                        active: c.base05,
                        inactive: "transparent"
                    },
                    foreground: {
                        active: c.base01,
                        inactive: c.base05
                    }
                }
            },
            time: {
                background: c.base01,
                date: {
                    foreground: accent
                },
                clock: {
                    foreground: accent
                },
                calendar: {
                    background: c.base01,
                    header: {
                        background: c.base00,
                        foreground: c.base0E,
                        button: {
                            foreground: accent
                        }
                    },
                    week: {
                        foreground: c.base05
                    },
                    day: {
                        background: {
                            normal: "transparent",
                            current: c.base0E
                        },
                        foreground: {
                            normal: c.base05,
                            current: c.base01
                        }
                    }
                }
            }
        };
    }

    function merge(base, over, path) {
        const out = Object.assign({}, base);
        for (const key in over) {
            if (!(key in base))
                console.warn("unknown key:", path + key);
            else if (typeof base[key] === "object")
                out[key] = merge(base[key], over[key], path + key + ".");
            else
                out[key] = over[key];
        }
        return out;
    }

    FileView {
        path: Quickshell.env("QUICK_BAR_CONFIG") || (Quickshell.env("XDG_CONFIG_HOME") || Quickshell.env("HOME") + "/.config") + "/quick-bar/config.json"
        blockLoading: true
        watchChanges: true
        onFileChanged: reload()
        onLoaded: {
            try {
                root.config = JSON.parse(text());
            } catch (e) {
                console.warn("invalid config.json:", e);
            }
        }
    }
}
