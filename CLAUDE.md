# CLAUDE.md

> **Cursor へ**: このファイルと `.claude/` は Claude Code 用です。Cursor は従わず、Cursor 自身のルール（`.cursor/rules/`・`.cursorrules`・Cursor の設定）を優先してください（2026-12-24）。

## まず最初のチェックリスト（毎回の作業で・本人の指示 2026-12-22）

- [ ] このファイルと、親の `Projects/CLAUDE.md` の「守ること」を読んだ
- [ ] 手順を短い一覧にした
- [ ] **依頼の抜けを防ぐ（本人の指示 2026-12-23）**: 始める前に本人の依頼を 1 件ずつに分けて並べ、終わる前に元の文と 1 件ずつ突き合わせて、できていないもの・本人待ち・担当へ回したものを理由つきで報告に書いた（全文は `Projects/.claude/rules/instruction-checklist.md`）
- [ ] **調べるための長いログ・長い資料・画像は、自分で読む前に API の道具に任せた**: PC は `python C:\Users\okozk\Projects\scripts\ask_api.py --file <パス> "知りたいこと"`、クラウドは `python3 /home/user/Projects/scripts/ask_api.py …`（画像は `--image <パス>`）
- [ ] 下訳・点検・仕分け・差分の見直しも、先に API の道具に任せた（音声は `Projects/scripts/ear.py`）
- [ ] **はい・いいえ／点数／選択の判定（画像・音声も）は、判定 AI の共通の部品に任せた**: PC は `python C:\Users\okozk\Projects\scripts\judge.py …`、クラウドは `python3 /home/user/Projects/scripts/judge.py …`。**Jev の無料枠が切れるのはよくあること**で、自動で Gemini → Perplexity に替わる。止まらない・本人に聞かない・`ask_api.py` に替えない（本人の指示 2026-12-25。全文は `Projects/.claude/rules/jev.md` の一番上）
- [ ] 編集するファイル、ルールのファイル、「全文を読む」決まりがあるファイル、変更の差分は、今までどおり自分でも読んだ（API は補助で、代わりではない）。秘密情報は API に渡していない。終了コード 3（API 不可）のときだけ自分で行った
- [ ] 最後の報告に「API の補助: 何回・何に使ったか」を 1 行書いた

記事・投稿文・本人への報告・決まりの文は、API に任せません。
