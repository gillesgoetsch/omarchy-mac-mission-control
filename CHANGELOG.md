# Changelog

## 1.1.0 (2026-12-14)

- Hyprland 0.57: windows and desktops in the overview can be clicked and
  dragged again. In 0.57 the overview's `catchall` bind, which keeps typing
  away from the hidden focused window, also caught the mouse buttons and the
  wheel; they now have binds of their own that let them through.
- Windows that should not be seen no longer show up around the copies (for
  instance sliding in from the side). Every window of a monitor is hidden while
  its overview is up, not only the desktop in view: other desktops, scratchpads,
  windows re-tiled or moved over from another monitor, and a window that opens
  meanwhile.
- Moving windows between monitors works both ways and everywhere: drop a
  window onto another monitor's desktop in its bar, or anywhere on that monitor
  for the desktop in view there. The window is drawn on the other monitor while
  it is dragged over it, and that monitor's overview takes it over where it
  was let go.
- A window moved to another monitor, or a desktop paged back into view, no
  longer leaves a blank copy: a capture is never restarted on a used view.
- Clicks in the last moments of the opening animation count.
- `Super` + `1`…`0` in the overview switch the desktops of the monitor under
  the pointer.

## 1.0.5 (2026-11-11)

- Picking a window, a desktop or `Super` + `1`…`0` in the overview leaves the
  pointer where it is. Hyprland warped it to the focused window (or the
  middle of the monitor) unless `cursor.no_warps` was on; warping is now off
  for those focus changes, and the user's setting is put back right after.

## 1.0.4 (2026-11-11)

- With several monitors, a window can be dragged onto a desktop of another
  monitor. Every monitor's overview now has a copy of every window and shows
  the ones whose desktop is on it, so the window turns up there at once; the
  real window stays hidden while that desktop is in view under the overview.

## 1.0.3 (2026-11-11)

- With several monitors, the overview on every monitor takes the pointer: its
  windows and desktops can be hovered, clicked and dragged, not only those of
  the monitor it was opened on. The overlay no longer takes the keyboard
  exclusively, which made Hyprland send all pointer input to that one monitor's
  overlay; `Esc` is now a bind of the overview's submap, and other keys stop
  there instead of reaching the hidden window that has the focus.

## 1.0.2 (2026-11-11)

- A Hyprland config reload while the overview is open no longer leaves
  Hyprland in the overview's submap, where most keys did nothing until the
  next open and close.

## 1.0.1 (2026-11-10)

- Swiping the overview shut with the pointer on a window brings that window
  to the front and focuses it.
- Colours show on Qt 6.12: its QtQuick has a `Color` of its own, which
  hid Omarchy's (window placeholders, the hover frame, the desktops bar).
- The README says that the Mission Control key can arrive as `F3` in a VM.

## 1.0.0 (2026-11-10)

First release.

- Four fingers up and down open and close the overview, following the fingers.
- Windows keep their relative positions and share one scale; piles and
  cascades are packed into rows.
- Live copies of the windows with their titlebars, borders and shadows.
- Desktops bar with live previews: click to open, drag a window onto one to
  move it, drag the previews to reorder.
- Four fingers sideways page through the desktops while the overview is open.
- `Super`/`Ctrl` + `W`/`Q` close the window or quit the app under the pointer.
- Works on every monitor at once; the bar starts below a camera notch.
