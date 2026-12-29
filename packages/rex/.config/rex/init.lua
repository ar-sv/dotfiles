-- Show or hide Rex from any app.
rex.bind("cmd+\\", "client.visibility.toggle")

-- Cycle through tabs in the current session. Add Control to switch sessions.
rex.bind("alt+cmd+[", "client.tab.previous")
rex.bind("alt+cmd+]", "client.tab.next")
rex.bind("ctrl+alt+cmd+[", "session.previous")
rex.bind("ctrl+alt+cmd+]", "session.next")

-- Keep the native tab, split, zoom, find and prompt navigation shortcuts.
rex.bind("cmd+n", "client.window.new")
rex.bind("cmd+z", "session.undo_close")
rex.bind("shift+cmd+,", "client.config.reload")
rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("ctrl+cmd+=", "pane.balance")
for _, direction in ipairs({ "left", "right", "up", "down" }) do
  rex.bind("ctrl+cmd+" .. direction, "pane.resize", { direction = direction })
end

-- Line editing and newline without submitting.
rex.bind("cmd+left", "pane.send_key", { key = "ctrl+a" })
rex.bind("cmd+right", "pane.send_key", { key = "ctrl+e" })
rex.bind("cmd+backspace", "pane.send_key", { key = "ctrl+u" })
rex.bind("shift+enter", "pane.send_key", { key = "ctrl+j" })

-- Control codes on ctrl and the number row
rex.bind("ctrl+-", "pane.send_key", { key = "ctrl+shift+-" })
rex.bind("ctrl+2", "pane.send_key", { key = "ctrl+space" })
rex.bind("ctrl+3", "pane.send_key", { key = "esc" })
rex.bind("ctrl+4", "pane.send_key", { key = "ctrl+\\" })
rex.bind("ctrl+5", "pane.send_key", { key = "ctrl+]" })
rex.bind("ctrl+6", "pane.send_key", { key = "ctrl+shift+6" })
rex.bind("ctrl+7", "pane.send_key", { key = "ctrl+shift+-" })
rex.bind("ctrl+8", "pane.send_key", { key = "backspace" })

-- Mac preferences live in the app. Run this action once per Mac from the
-- command palette, or again after editing these settings or the palette.
rex.action {
  name = "apply_warp_dark",
  title = "Apply Warp Dark",
  run = function()
    local function set(name, value)
      rex.client.queue("client.setting." .. name, { value = value })
    end

    set("interface.appearance.scheme", "dark")
    set("interface.appearance.style", "classic")
    set("interface.appearance.tint", true)
    local config = os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")
    rex.client.queue("client.theme.import", { path = config .. "/rex/themes/Warp Dark" })
    set("themes.dark.extended_palette", false)
    set("terminal.colors.display_p3", false)
    set("terminal.colors.palette", false)
    set("terminal.colors.contrast", false)
    set("terminal.colors.bold_bright", "off")

    set("interface.toolbar.layout", "above")
    set("interface.panes.density", "compact")
    set("interface.panes.headers", "hidden")
    set("interface.pane_padding.horizontal", 8)
    set("interface.pane_padding.vertical", 8)
    set("terminal.typography.font", "JetBrainsMono Nerd Font Mono")
    set("terminal.typography.size", 14)
    set("terminal.cursor.style", "block")
    set("terminal.cursor.blink", "off")
    set("terminal.cursor.force", true)
    set("terminal.cursor.shaders", false)
    set("terminal.selection.copy_on_select", true)
    set("terminal.selection.play_animation_on_copy", false)
    set("terminal.selection.corners", false)
    set("terminal.selection.foreground", "cell_background")
    set("terminal.selection.background", "cell_foreground")

    set("notifications.macos.terminal_notifications", true)
    set("notifications.activity.system_notifications", true)
    rex.client.queue("client.setting.notifications.activity.status_done", {
      tabs = true, notifications = true, dock_badge = true, sound = true,
    })
  end,
}
