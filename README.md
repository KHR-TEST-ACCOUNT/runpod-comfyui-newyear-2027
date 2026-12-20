# ComfyUI New Year 2027 — beginner template for Runpod

English instructions are below.

葉加瀬あい（AI-Hakase）の、年始の 3 日連続入門のためのテンプレートです。開いて Run を押すだけで、画像と、音つきの動画が作れます。

- **使える期間: 2027 年 1 月 17 日（日本時間）まで。** 期限を過ぎると ComfyUI は起動せず、お知らせだけが出ます。
- トークンや API キーの入力は要りません。料金は、Runpod の GPU と保存の利用料だけです。

## 使い方

1. テンプレートを開き、GPU を選んで Deploy Pod を押します。おすすめは A40（VRAM 48GB・RAM 50GB）です。ストレージは足さなくて大丈夫です。
2. Pod の Logs に「ComfyUI が開けます」と出たら、その下の URL を開きます。URL は自分専用です。ほかの人に見せないでください。
3. 「ALL MODELS ARE READY」と出たら、ComfyUI で R キーを押し、「実行する」（Run）を押します。
4. W キーで一覧を開くと、お年玉のワークフローが入っています。日本語版が 2 本、英語版（名前の終わりが _EN）が 2 本です。
5. 終わったら、作ったものを手元に保存してから、Stop → Terminate（削除）の順に片づけます。Stop だけでも、中身は消えます（残るストレージを付けていないため）。

自分でパスワードを決めたいときは、環境変数 `COMFYUI_PASSWORD` に 12 文字以上で入れます。

## 中身

- Runpod 公式の ComfyUI イメージ（ComfyUI v0.48.0・CUDA 12.8）: https://github.com/runpod/containers
- ComfyUI 公式の修正 1 行（v0.48.0 で P-Image-OSS が指示文を無視する不具合。v0.49.0 に入っている PR #18368）
- ワークフロー 4 本（日本語版 2 本・英語版 2 本。画像を作る・直す／動画をテキストか画像 1 枚から作る）
- カスタムノード: comfyui-minimaxh3-accelerator v1.1.0（MIT。`custom_nodes/` に LICENSE を同梱）
- モデルは同梱していません。起動のときに、`hakase/models.txt` の配布元から Pod の中へ直接ダウンロードします。
- モデルは、起動のたびにダウンロードします（片づけたあとに、保存の料金がかからないようにするため）。

## モデルのライセンス

モデルごとに決まりがあります。使う前に、配布ページで確かめてください。

- MiniMax H3 と、それをもとにした重み（P-Image-OSS の LoRA など）: MiniMax H3 Community License。**使える地域と用途に制限があります。** https://huggingface.co/Comfy-Org/MiniMax-H3 ・ https://huggingface.co/PrunaAI/P-Image-OSS-Comfy
- Z-Image-Turbo・Gemma 4: Apache-2.0

## English

A light Runpod template for the three-day New Year beginner series by AI-Hakase. It works until January 17, 2027 (JST). The workflows come in Japanese and English.

1. Open the template, pick a GPU, and press Deploy Pod. The A40 (48 GB VRAM, 50 GB RAM) is recommended. You do not need to add storage.
2. When the pod logs show "ComfyUI is ready", open the URL below it. Keep that URL private.
3. When the logs show "ALL MODELS ARE READY", press R in ComfyUI, then Run.
4. Press W to open the workflow list. For English, open the two files ending in _EN: one creates and edits images, the other makes videos with sound from text or a single image.
5. When you are done, save your files to your computer, then Stop and Terminate the pod. Without added storage, stopping the pod also erases them.

No token is needed; you only pay Runpod for GPU time and storage. Models are downloaded from their publishers when the pod starts. MiniMax H3 and the weights based on it are under the MiniMax H3 Community License, which limits the regions and uses: please read it first.

This is a community template, not an official Runpod product.
