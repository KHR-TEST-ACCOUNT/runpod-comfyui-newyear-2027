#!/bin/bash
# Downloads the models in models.txt to the container disk (free while the pod is stopped).
# A finished file is never downloaded again; an interrupted one is resumed.
ROOT="${HAKASE_MODELS_DIR:-/opt/hakase-models}"
LIST="${HAKASE_MODELS_LIST:-/opt/hakase/models.txt}"
JOBS="${HAKASE_DOWNLOAD_JOBS:-3}"
export ROOT

fetch() {
    local folder="${1%%|*}" url="${1#*|}" name out try
    name="$(basename "$url")"
    out="$ROOT/$folder/$name"
    mkdir -p "$ROOT/$folder"
    if [ -f "$out" ]; then echo "[models] already here: $name"; return 0; fi
    echo "[models] downloading: $name"
    for try in 1 2 3 4 5; do
        # .part keeps half-finished files out of ComfyUI's model lists.
        if curl -fsSL --retry 3 --connect-timeout 30 -C - -o "$out.part" "$url"; then
            mv "$out.part" "$out"
            echo "[models] ready: $name"
            return 0
        fi
        sleep $((try * 5))
    done
    echo "[models] FAILED: $name  (restart the pod to try again)"
    return 1
}
export -f fetch

started=$SECONDS
if grep -vE '^[[:space:]]*(#|$)' "$LIST" | tr -d '\r' | xargs -d '\n' -P "$JOBS" -I{} bash -c 'fetch "$1"' _ {}; then
    echo "============================================="
    echo "  ALL MODELS ARE READY ($((SECONDS - started))s). Press R in ComfyUI."
    echo "  モデルの準備が終わりました。ComfyUI の画面で R キーを押してください。"
    echo "============================================="
else
    echo "[models] Some files failed. See the FAILED lines above."
    exit 1
fi
