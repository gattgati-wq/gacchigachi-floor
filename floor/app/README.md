# フロアのMacアプリ（v6を包む）

Swift＋WKWebView の薄いアプリ。公開中の v6（GitHub Pages の `floor/v6/`）を読み込むので、v6を直して main に入れば、作り直しは要らない。**ただし、読み込む先（v5→v6）を変えた版は、使う Mac で作り直しが要る**（2026-12-07。それまでの版は v5 を読み込んでいて、名簿の自動化や名札の非表示が効かなかった）。ネットが必要。

## 対象
Apple silicon の Mac、macOS 15 以上。署名・公証はしないので、**使う Mac でビルドする**。

## ビルド
Command Line Tools（`xcode-select --install`）が要る。Xcode 本体は要らない。

    sh floor/app/build.sh
    mkdir -p ~/Applications
    cp -R floor/app/build/Floor.app ~/Applications/

作り直して入れ替える時は、先にアプリを終了し、古い `~/Applications/Floor.app` をゴミ箱へ移してからコピーする。

## 使い方
- 起動時の窓は 447×357（最初のM1の画面設定で、実寸 10×8cm）。画面の密度が違う Mac では実寸が変わるので、`main.swift` の数字を直す。
- 大小ボタンは無い。窓の幅が700px以上（最大化など）で詳細表示、未満で小さい表示に自動で切り替わる。
- 再読み込みは ⌘R。

## 確認した範囲
- macOS 15.8.3（M1、Swift 5.8.1）でビルド・起動・表示を確認。
- 2台目の Mac では未確認。
