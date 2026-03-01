# clip

会話中で直近に言及された `sudo` コマンドをクリップボードにコピーする Codex 用スキルです。

## 概要

- 手動で範囲選択せず、`sudo` コマンドをそのままコピーする
- 別ターミナルにすぐ貼り付けられるようにする

## 要件

- Linux 環境
- `xclip` がインストール済みであること

```bash
sudo apt install xclip
```

## インストール

```bash
bash ./install.sh --skill clip
```

インストール後に Codex を再起動するとスキルが認識されます。

## 使い方

Codex の会話で `"$clip"` だけ入力して呼び出します。

```text
$clip
```
