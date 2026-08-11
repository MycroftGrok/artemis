#!/usr/bin/env bash
set -Eeuo pipefail

APP_ID="io.github.MycroftGrok.Artemis"
BRANCH="armadaos-port"
RAW_BASE="https://raw.githubusercontent.com/MycroftGrok/artemis/${BRANCH}"
MANIFEST_REL="packaging/flatpak/${APP_ID}.json"
PATCH_REL="packaging/flatpak/libplacebo-disable-internally-synchronized-queues.patch"
WORK_ROOT="${XDG_CACHE_HOME:-$HOME/.cache}/artemis-armadaos"
BUILD_DIR="${WORK_ROOT}/build-dir"
REPO_DIR="${WORK_ROOT}/repo"
MANIFEST_FILE="${WORK_ROOT}/${APP_ID}.json"
PATCH_FILE="${WORK_ROOT}/libplacebo-disable-internally-synchronized-queues.patch"
LAUNCH_AFTER_INSTALL=1
CLEAN_CACHE=0

log() {
    printf '\n\033[1;36m==> %s\033[0m\n' "$*"
}

warn() {
    printf '\n\033[1;33mWARNING: %s\033[0m\n' "$*" >&2
}

fail() {
    printf '\n\033[1;31mERROR: %s\033[0m\n' "$*" >&2
    exit 1
}

usage() {
    cat <<'USAGE'
Artemis Qt installer for ArmadaOS on ARM64 handhelds

Usage:
  install-armadaos.sh [options]

Options:
  --no-launch   Install Artemis without launching it afterward
  --clean       Delete the previous Flatpak build cache first
  --uninstall   Remove the installed Artemis Flatpak and launcher
  -h, --help    Show this help

Rerun the normal installer command at any time to rebuild and update Artemis.
USAGE
}

uninstall_artemis() {
    log "Removing Artemis"
    if flatpak info --user "$APP_ID" >/dev/null 2>&1; then
        TERM=dumb flatpak uninstall --user -y --noninteractive "$APP_ID" </dev/null
    fi
    rm -f "$HOME/.local/bin/artemis"
    printf '\nArtemis was removed. Build cache remains at:\n  %s\n' "$WORK_ROOT"
}

while (($#)); do
    case "$1" in
        --no-launch)
            LAUNCH_AFTER_INSTALL=0
            ;;
        --clean)
            CLEAN_CACHE=1
            ;;
        --uninstall)
            command -v flatpak >/dev/null 2>&1 || fail "Flatpak is not installed."
            uninstall_artemis
            exit 0
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            fail "Unknown option: $1"
            ;;
    esac
    shift
done

trap 'printf "\n\033[1;31mArtemis installation stopped at line %s.\033[0m\n" "$LINENO" >&2' ERR

ARCH="$(uname -m)"
case "$ARCH" in
    aarch64|arm64) ;;
    *) fail "This installer currently targets native ARM64 ArmadaOS. Detected architecture: $ARCH" ;;
esac

if [[ -r /etc/os-release ]]; then
    # shellcheck disable=SC1091
    source /etc/os-release
else
    fail "/etc/os-release was not found."
fi

if [[ -r /usr/lib/armada/version ]]; then
    ARMADA_VERSION="$(cat /usr/lib/armada/version)"
    log "Detected ArmadaOS ${ARMADA_VERSION} on ${ARCH}"
elif [[ "${ID:-}" == "fedora" || "${ID_LIKE:-}" == *fedora* ]]; then
    warn "ArmadaOS marker not found. Continuing on Fedora-compatible ARM64 Linux."
else
    fail "This installer requires ArmadaOS or a Fedora-compatible ARM64 system. Detected: ${PRETTY_NAME:-unknown}"
fi

for command_name in curl flatpak; do
    command -v "$command_name" >/dev/null 2>&1 || fail "Required command '$command_name' is missing. ArmadaOS normally includes it."
done

if ((CLEAN_CACHE)); then
    log "Removing previous Artemis build cache"
    rm -rf "$WORK_ROOT"
fi

mkdir -p "$WORK_ROOT" "$HOME/.local/bin"

log "Configuring the user Flathub remote"
flatpak remote-add --user --if-not-exists flathub \
    https://dl.flathub.org/repo/flathub.flatpakrepo

log "Installing the Flatpak build/runtime dependencies"
TERM=dumb flatpak install --user -y --noninteractive flathub \
    org.flatpak.Builder \
    org.kde.Platform//6.10 \
    org.kde.Sdk//6.10 \
    </dev/null

log "Downloading the current ArmadaOS build recipe"
curl --fail --location --retry 5 --retry-all-errors \
    --output "$MANIFEST_FILE" "${RAW_BASE}/${MANIFEST_REL}"
curl --fail --location --retry 5 --retry-all-errors \
    --output "$PATCH_FILE" "${RAW_BASE}/${PATCH_REL}"

rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR" "$REPO_DIR"

log "Building and installing native ARM64 Artemis"
(
    cd "$WORK_ROOT"
    TERM=dumb flatpak run \
        --filesystem="$WORK_ROOT" \
        org.flatpak.Builder \
        --user \
        --force-clean \
        --repo="$REPO_DIR" \
        --install \
        "$BUILD_DIR" \
        "$MANIFEST_FILE" </dev/null
)

cat > "$HOME/.local/bin/artemis" <<EOF_WRAPPER
#!/usr/bin/env bash
exec flatpak run "$APP_ID" "\$@"
EOF_WRAPPER
chmod 0755 "$HOME/.local/bin/artemis"

log "Verifying the installed application"
flatpak info --user "$APP_ID"

printf '\n\033[1;32mArtemis installation complete.\033[0m\n'
printf 'Launcher: %s\n' "$HOME/.local/bin/artemis"
printf 'Application ID: %s\n' "$APP_ID"
printf 'Update: rerun the same installer command.\n'

if ((LAUNCH_AFTER_INSTALL)); then
    log "Launching Artemis"
    flatpak run "$APP_ID" || warn "Artemis exited with an error. The installation itself completed successfully."
fi
