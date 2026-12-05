# フロアのMacアプリ（v5を包む）

Swift＋WKWebView の薄いアプリ。公開中の v5（GitHub Pages の `floor/v5/`）を読み込むので、v5を直して main に入れば、作り直しは要らない。ネットが必要。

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
- 「大きく詳しく」を押しても窓の大きさは変わらない。広く見る時は手で広げる。
- 再読み込みは ⌘R。

## 確認した範囲
- macOS 15.8.3（M1、Swift 5.8.1）でビルド・起動・表示を確認。
- 2台目の Mac では未確認。
