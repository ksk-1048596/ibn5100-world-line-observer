[English](./README.md) | 日本語

# IBN5100 World Line Observer

> *「1975年製 IBN5100 ポータブルコンピュータ上で稼働する、揮発性・非干渉型の世界線観測端末。」*

**STEINS;GATE（シュタインズ・ゲート）** に着想を得た、軽量・単一ファイルの PowerShell 製 CLI 観測シミュレーターです。  
レトロなグリーンディスプレイ風の端末上で、IBN5100 の起動、**DaSH** 作の外部モジュール `FG204_OBS.BAS` の読み込み、そして各アトラクターフィールドを跨ぐ世界線変動の観測を再現します。

セーブファイルや実績管理、永続データは一切持ちません。端末を閉じれば 64KB の揮発性 RAM は消去され、残るのはあなたが観測した記憶だけです。

---

## プレビュー

<!-- スクリーンショットを追加する場合は ./images/ フォルダに配置してコメントを外してください -->
<!--
![Boot Sequence](./images/boot.png)
![Observation History](./images/history.png)
-->

```text
========================================
       WORLD LINE OBSERVATION
========================================

CURRENT WORLD LINE :
WORLD LINE Beta [ZERO: MISSING LINK]

DIVERGENCE : 1.129848
EVENT LOG  : THE WORLD LINE WHERE SHE COULD NOT BE SAVED.
OBSERVATION STATUS : MAJOR SHIFT DETECTED

[O] OBSERVE  [H] HISTORY  [Q] QUIT
```

---

## 主な特徴

- 世界線の移動を繰り返すだけです。
- 特定の世界線にたどり着くと、イベントが発生します。
- **依存関係ゼロ**：純粋な半角英数（ASCII）のみで記述された PowerShell スクリプト 1 本で動作します。

---

## 動作環境

- **Windows**（Windows PowerShell 5.1 または PowerShell 7+）
- **Windows Terminal**（黒背景で ANSI カラーが鮮やかに表示されるため推奨）

---

## クイックスタート

1. リポジトリをクローンするか、`IBN5100.ps1` をダウンロードします。

```powershell
git clone [https://github.com/ksk-1048596/ibn5100-world-line-observer.git](https://github.com/ksk-1048596/ibn5100-world-line-observer.git)
cd ibn5100-world-line-observer
```

2. PowerShell からスクリプトを実行します。

```powershell
powershell -ExecutionPolicy Bypass -File .\IBN5100.ps1
```

*（実行ポリシーがすでにローカルスクリプトを許可している場合は `.\IBN5100.ps1` のみで起動できます。）*

### 任意：ダブルクリック起動用バッチ（`.bat`）の作り方

ダブルクリックで手軽に起動したい場合は、`IBN5100.ps1` と同じフォルダに以下の 3 行を **`BOOT_IBN5100.bat`** として保存してください。

```bat
@echo off
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0IBN5100.ps1"
```

> **安全性・透明性について**：`IBN5100.ps1` は完全オフラインで動作する平文（純粋 ASCII）スクリプトです。外部通信・ファイル書き込み・レジストリ変更は一切行いません。実行前にソースコードをご確認のうえ安心してお使いください。

---

## 操作方法

| キー | 動作 |
| :---: | :--- |
| `O` | 次の世界線を観測する |
| `H` | 色分けされた観測履歴を表示する（現セッションのみ、最大 1,000 件） |
| `Q` | モジュールをアンマウントし、揮発性メモリを消去して終了する |

---

## 免責事項・ライセンス

本ソフトウェアは **STEINS;GATE**（MAGES. / 5pb. / Nitroplus）にインスパイアされた非公式・非商用のファンプロジェクトです。関連するキャラクター・用語・世界線概念等の権利は各権利者に帰属します。

本スクリプトのコードは [MIT License](./LICENSE) のもとで公開されています。

---

*El Psy Kongroo.*
