# veldr-gui-helper

Static C-library-free native Linux helper for `veldr` remote program windows: X11 window manager and MIT-SHM/damage capture, JPEG/PNG encoding, video encoder process driver, GPU Wayland compositor, and display keeper. Built with Zig 0.17.1.

The window manager bridges plain-text X11 `CLIPBOARD` through XFIXES and the node protocol. It serves `UTF8_STRING`, `TARGETS`, and Latin-1 `STRING` where representable. It reads one selection at a time, accepts direct and incremental transfers up to 48 KiB, and abandons a stalled transfer after three seconds. Owned text stays in memory while the helper owns the selection.

Unicode input uses empty X11 keycodes outside the physical keyboard range. The helper reports available slots and invalidates the node's cache when an external change affects them. On orderly shutdown it restores the mappings it still owns.

## Test and Build

```bash
./build.sh
```

Produces `dist/release/veldr-gui-helper-linux-{amd64,arm64}.tar.gz`.

The main repository's Xvfb integration suite exercises both features with a local build. Run `zig build` here, then set `GUI_TEST_HELPER` to the absolute path of the binary for the Docker host's architecture when running `scripts/gui-it.sh` in the main repository.
