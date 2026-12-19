# ComfyUI New Year 2027 — beginner template for Runpod

葉加瀬あい（AI-Hakase）の、年始の 3 日連続入門のためのテンプレートです。開いて Run を押すだけで、画像と、音つきの動画が作れます。

- **使える期間: 2027 年 1 月 17 日（日本時間）まで。** 期限を過ぎると ComfyUI は起動せず、お知らせだけが出ます。
- トークンや API キーの入力は要りません。料金は、Runpod の GPU と保存の利用料だけです。

## 使い方

1. テンプレートを開き、VRAM 24GB 以上の GPU を選んで Deploy します。
2. Pod の Logs に「ComfyUI が開けます」と出たら、その下の URL を開きます。URL は自分専用です。ほかの人に見せないでください。
3. 「ALL MODELS ARE READY」と出たら、ComfyUI で R キーを押し、Run を押します。
4. W キーで一覧を開くと、お年玉のワークフローが 2 本入っています。
5. 終わったら Stop（止める）か Terminate（消す）。作ったものを残したいときは、先に保存します。

自分でパスワードを決めたいときは、環境変数 `COMFYUI_PASSWORD` に 12 文字以上で入れます。

## 中身

- Runpod 公式の ComfyUI イメージ（ComfyUI v0.48.0・CUDA 12.8）: https://github.com/runpod/containers
- ワークフロー 2 本（画像を作る・直す／動画をテキストか画像 1 枚から作る）
- カスタムノード: comfyui-minimaxh3-accelerator v1.1.0（MIT。`custom_nodes/` に LICENSE を同梱）
- モデルは同梱していません。起動のときに、`hakase/models.txt` の配布元から Pod の中へ直接ダウンロードします。
- モデルは、止めると消える側のディスクに置きます（止めている間の保存の料金を減らすため）。次の起動で、もう一度ダウンロードします。

## モデルのライセンス

モデルごとに決まりがあります。使う前に、配布ページで確かめてください。

- MiniMax H3 と、それをもとにした重み（P-Image-OSS の LoRA など）: MiniMax H3 Community License。**使える地域と用途に制限があります。** https://huggingface.co/Comfy-Org/MiniMax-H3 ・ https://huggingface.co/PrunaAI/P-Image-OSS-Comfy
- Z-Image-Turbo・Gemma 4: Apache-2.0

## English

A light Runpod template for the three-day New Year beginner series by AI-Hakase. It works until January 17, 2027 (JST).

1. Open the template, pick a GPU with 24 GB of VRAM or more, and deploy.
2. When the pod logs show "ComfyUI is ready", open the URL below it. Keep that URL private.
3. When the logs show "ALL MODELS ARE READY", press R in ComfyUI, then Run.
4. Press W to find the two bundled workflows.
5. Stop or terminate the pod when you are done.

No token is needed; you only pay Runpod for GPU time and storage. Models are downloaded from their publishers when the pod starts. MiniMax H3 and the weights based on it are under the MiniMax H3 Community License, which limits the regions and uses: please read it first.

This is a community template, not an official Runpod product.
