## Bootdeck

Android Boot Animation Manager

Manage, import, preview, and switch Android boot animations directly from your rooted device.

Bootdeck is an independent root-based Android module designed to make boot animation management easier. It provides a built-in WebUI for managing animation themes without manually replacing system files.

The project focuses on a clean interface, convenient theme management, and systemless installation.

---

## Features

- Theme Manager — Browse and select available boot animation themes.
- Import Themes — Import "bootanimation.zip" files directly from device storage.
- Theme Validation — Check ZIP integrity, animation metadata, and image frames before importing.
- Theme Preview — Display animation frame previews in the WebUI.
- Apply Animation — Switch the active boot animation without manually replacing system files.
- Theme Management — Add and remove themes from the module.
- Device Information — View device model, manufacturer, Android version, SDK, and architecture.
- Activity Log — Review and copy module activity logs.
- Appearance Customization — Choose different interface colors, styles, and layouts.
- Reboot Integration — Restart the device to apply the selected animation.

---

## Interface

Bootdeck includes a built-in WebUI with three main sections:

Section| Description
Themes| Manage and apply boot animations
Settings| Customize the interface
About| View module and device information

---

## Requirements

- Android device with root access.
- Compatible root manager and WebUI bridge.
- A valid "bootanimation.zip" file.
- Sufficient storage space for imported animations.

Bootdeck currently detects the KernelSU WebUI execution bridge. Installer compatibility and WebUI support may differ between root managers.

Test device: POCO F7 (Onyx).

Other devices and configurations have not yet been verified.

---

## Installation

1. Download the latest Bootdeck release ZIP.
2. Open your compatible root manager.
3. Install the module ZIP.
4. Complete the installation.
5. Open Bootdeck WebUI from your root manager.
6. Import a boot animation or select an available theme.
7. Apply the selected animation.
8. Reboot your device.

---

Importing Boot Animations

Bootdeck allows users to add their own boot animations.

1. Place your "bootanimation.zip" in your device storage.
2. Open the Bootdeck WebUI.
3. Navigate to Add or remove themes.
4. Enter the full ZIP file path.
5. Optionally provide a theme name.
6. Select Import theme.
7. Select the imported theme and apply it.

The animation must contain a valid "desc.txt" file and PNG frames. Bootdeck also checks the ZIP compression method.

---

## Project Structure

Bootdeck/
├── META-INF/
│   └── com/google/android/
│       ├── update-binary
│       └── updater-script
├── themes/
├── webroot/
│   └── index.html
├── customize.sh
├── module.prop
└── README.md

---

## Important Notice

Bootdeck modifies the active Android boot animation through a root module.

Incorrect boot animation files, incompatible system configurations, or improper use may cause unexpected behavior.

The developer is not responsible for bootloops, system corruption, data loss, device damage, or other problems resulting from installation or use of this module.

Always keep a backup and ensure you have a recovery method before modifying system components.

Use this module at your own risk.

---

## Developer

Soe1hom-arch

Independent Android Developer

GitHub: https://github.com/soe1hom-arch

---

## Project Status

Version: 1.0
Project: Bootdeck – Boot Animation Manager
Platform: Android
Category: Root Module / WebUI

Bootdeck is an independently developed project. Compatibility and functionality are subject to further testing across different Android devices and root environments.

---

Built independently by Soe1hom-arch.