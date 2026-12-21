#!/system/bin/sh

SKIPUNZIP=1

MID="bootdeck"
DEFAULT_THEME="onyx"   # preferred first default; falls back to the first valid theme

OLD="/data/adb/modules/$MID"

ui_print " "
ui_print "======================================"
ui_print " Bootdeck - Boot Animation Manager"
ui_print " by Soe1hom-arch"
ui_print "======================================"
ui_print " "

# Validate installer environment
if [ -z "$ZIPFILE" ] || [ ! -f "$ZIPFILE" ]; then
    abort "! Installer ZIP is missing."
fi

if [ -z "$MODPATH" ]; then
    abort "! Module installation path is unavailable."
fi

# Validate module archive
if ! unzip -t "$ZIPFILE" >/dev/null 2>&1; then
    abort "! Module ZIP is damaged or invalid."
fi

# Extract module contents
ui_print "- Extracting module files..."

unzip -o "$ZIPFILE" -d "$MODPATH" \
    >/dev/null 2>&1 || abort "! Failed to extract module files."

# Validate required files
if [ ! -s "$MODPATH/module.prop" ]; then
    abort "! module.prop is missing."
fi

THEMES="$MODPATH/themes"
DEST_DIR="$MODPATH/system/product/media"
TARGET="$DEST_DIR/bootanimation.zip"
TEMP_ZIP="$DEST_DIR/bootanimation.zip.tmp"

mkdir -p "$THEMES" || abort "! Cannot create themes directory."
mkdir -p "$DEST_DIR" || abort "! Cannot create bootanimation directory."

# A boot animation is usable when it is a valid ZIP that contains desc.txt.
is_valid_anim() {
    unzip -t "$1" >/dev/null 2>&1 || return 1
    unzip -l "$1" 2>/dev/null | grep -q "desc.txt" || return 1
    return 0
}

# Module updates replace the whole folder, so carry over the user's own themes.
if [ -d "$OLD/themes" ]; then
    KEPT=0
    for d in "$OLD"/themes/*/; do
        [ -s "${d}bootanimation.zip" ] || continue
        id=$(basename "$d")
        [ -e "$THEMES/$id" ] && continue
        if cp -a "${d%/}" "$THEMES/$id" 2>/dev/null || cp -r "${d%/}" "$THEMES/$id" 2>/dev/null; then
            KEPT=$((KEPT + 1))
        fi
    done
    if [ "$KEPT" -gt 0 ]; then
        ui_print "- Kept $KEPT of your existing theme(s)"
    fi
fi

# Validate every bundled theme. Invalid ones are skipped, not fatal.
COUNT=0
for d in "$THEMES"/*/; do
    [ -d "$d" ] || continue
    id=$(basename "$d")
    if [ -s "${d}bootanimation.zip" ] && is_valid_anim "${d}bootanimation.zip"; then
        COUNT=$((COUNT + 1))
    else
        ui_print "! Skipping invalid theme: $id"
        rm -rf "${d%/}"
    fi
done

# Decide which animation is active after install.
CHOSEN=""

if [ -s "$OLD/system/product/media/bootanimation.zip" ] \
    && is_valid_anim "$OLD/system/product/media/bootanimation.zip"; then
    # Update: keep whatever the user had applied.
    CHOSEN="$OLD/system/product/media/bootanimation.zip"
    ui_print "- Keeping your currently applied animation"
else
    if [ -s "$THEMES/$DEFAULT_THEME/bootanimation.zip" ]; then
        CHOSEN="$THEMES/$DEFAULT_THEME/bootanimation.zip"
    else
        for d in "$THEMES"/*/; do
            if [ -s "${d}bootanimation.zip" ]; then
                CHOSEN="${d}bootanimation.zip"
                break
            fi
        done
    fi
    if [ -n "$CHOSEN" ]; then
        ui_print "- Default theme: $(basename "$(dirname "$CHOSEN")")"
    fi
fi

if [ -n "$CHOSEN" ]; then
    ui_print "- Installing animation..."
    cp -f "$CHOSEN" "$TEMP_ZIP" \
        || abort "! Failed to copy bootanimation."
    mv -f "$TEMP_ZIP" "$TARGET" \
        || abort "! Failed to install bootanimation."
else
    ui_print "- No bundled themes found."
    ui_print "  Your stock boot animation stays active."
    ui_print "  Add themes from the Bootdeck WebUI (Import)."
    rmdir "$DEST_DIR" 2>/dev/null
fi

# Set ownership and permissions using the installer helper when available.
if command -v set_perm_recursive >/dev/null 2>&1; then
    set_perm_recursive "$MODPATH" 0 0 0755 0644
else
    # Portable fallback: directories executable, regular files readable.
    find "$MODPATH" -type d -exec chmod 0755 {} \; 2>/dev/null
    find "$MODPATH" -type f -exec chmod 0644 {} \; 2>/dev/null
    chmod 0755 "$MODPATH/customize.sh"
fi

[ -f "$TARGET" ] && chmod 0644 "$TARGET"

ui_print " "
ui_print "Installation completed."
ui_print "Themes available: $COUNT"
ui_print " "
ui_print "Open the module WebUI to switch themes."
if [ -f "$TARGET" ]; then
    ui_print "Reboot to apply the animation."
fi
ui_print " "
