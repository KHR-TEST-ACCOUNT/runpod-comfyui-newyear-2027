#!/bin/bash
# New Year 2027 pack: expiry check -> password -> model download -> the official /start.sh
PASS_FILE=/workspace/.hakase_comfyui_password
MODELS_DIR=/opt/hakase-models

now=$(date +%s)
limit=$(date -d "${HAKASE_EXPIRES_AT:-2027-01-18T00:00:00+09:00}" +%s)
if [ "$now" -ge "$limit" ]; then
    echo "============================================="
    echo "  この年始テンプレートの公開は終わりました。Pod は Terminate（削除）してください。"
    echo "  This New Year template has ended. Please terminate this pod."
    echo "  https://note.com/ai_hakase/n/na5731c2dfb8b"
    echo "============================================="
    exec /usr/bin/python3.12 /opt/hakase/ended.py
fi

# No password set on the template: make one for this pod, so nobody else can open it.
if [ "${#COMFYUI_PASSWORD}" -lt 12 ]; then
    mkdir -p /workspace
    if [ ! -s "$PASS_FILE" ]; then
        (umask 077; openssl rand -hex 8 > "$PASS_FILE")
    fi
    COMFYUI_PASSWORD="$(cat "$PASS_FILE")"
    export COMFYUI_PASSWORD
    GENERATED=1
fi

mkdir -p "$MODELS_DIR"
cat > /opt/comfyui-baked/extra_model_paths.yaml <<YAML
hakase:
  base_path: $MODELS_DIR
  diffusion_models: diffusion_models
  text_encoders: text_encoders
  loras: loras
  vae: vae
YAML
/opt/hakase/download_models.sh &

announce() {
    until [ "$(curl -s -o /dev/null -w '%{http_code}' --max-time 3 http://127.0.0.1:8188/)" = 401 ]; do sleep 3; done
    echo "============================================="
    echo "  ComfyUI が開けます / ComfyUI is ready:"
    if [ -n "$GENERATED" ]; then
        echo "  https://${RUNPOD_POD_ID}-8188.proxy.runpod.net/?token=${COMFYUI_PASSWORD}"
        echo "  (この URL は、ほかの人に見せないでください / keep this URL private)"
    else
        echo "  Open port 8188 from Connect and sign in with your COMFYUI_PASSWORD."
    fi
    echo "============================================="
}
announce &

exec /start.sh "$@"
