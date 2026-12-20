# Infinix Hot 12 Pro (X668C) GSI Remove 30Hz Camera Limit

A simple systemless Magisk module that removes the 30Hz (30 FPS) limit in camera preview and video recording on GSI ROMs for **Infinix Hot 12 Pro (`X668C`)**.

## How it works

On `X668C` GSI builds, camera frame rates are capped at 30Hz by default. This module automatically persists the required vendor properties on boot via `system.prop`:

```ini
persist.vendor.cam.preview.fps=9999
persist.vendor.cam.record.fps=9999
```

This eliminates the need to manually run `setprop` through a root shell after every reboot.

## Requirements

* **Device:** Infinix Hot 12 Pro (`X668C` / Unisoc T616)
* **ROM:** Android 12+ GSI
* **Camera App:** **Open Camera** is recommended to utilize unlocked frame rates
* **Root:** Magisk **26.4+** (tested and working on Magisk 28.1)

## Installation

1. Download the latest `infinix-x668c-gsi-remove-30hz-limit-v1.0.zip` from the Releases page.
2. Open the **Magisk** app -> go to **Modules** -> tap **Install from storage**.
3. Select the downloaded `.zip` archive.
4. **Reboot** your device.
5. Install and use **Open Camera** for full frame rate control.

## Verification

To verify that the properties have been applied after rebooting, run the following commands in Termux or ADB shell:

```sh
getprop persist.vendor.cam.preview.fps
getprop persist.vendor.cam.record.fps
```

Expected output for both:
```text
9999
```

## License

Distributed under the [MIT License](LICENSE). See `LICENSE` for more information.
