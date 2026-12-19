# Runpod official ComfyUI image + New Year 2027 beginner pack (COPY only, so the official layers stay untouched).
# Base: https://github.com/runpod/containers/tree/main/official-templates/comfyui (MIT)
FROM runpod/comfyui:4.2.1-comfyuiv0.48.0-cuda12.8@sha256:a028f9bb73dc5a90cdc838c09ae8dabae8d430edf4762ba9c4160dcebb9adf09

# /opt/comfyui-baked is what the official start script copies to the workspace on first boot.
COPY --link custom_nodes/ /opt/comfyui-baked/custom_nodes/
# ComfyUI v0.48.0 ignores the prompt of P-Image-OSS / P-H3-Image. This is the upstream one-line fix (PR #18368, in v0.49.0).
COPY --link patches/comfy/ /opt/comfyui-baked/comfy/
COPY --link user/ /opt/comfyui-baked/user/
COPY --link input/ /opt/comfyui-baked/input/
COPY --link --chmod=755 hakase/ /opt/hakase/

ENV HAKASE_EXPIRES_AT=2027-01-18T00:00:00+09:00
ENTRYPOINT ["/opt/hakase/start.sh"]
