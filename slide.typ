#import "@preview/touying:0.6.1": *
#import themes.university: *

#show: university-theme.with(
  aspect-ratio: "16-9",
  config-colors(
    primary: rgb("#3333b3"),     // Beamerデフォルトに近い青紫
    secondary: rgb("#6666cc"),   // フッター中央などの中間色
    tertiary: rgb("#adade0"),    // フッター端などの薄い色
  ),
  config-info(
    title: [Boadilla風のスライド],
    subtitle: [Touying universityテーマの調整],
    author: [山田 太郎],
    date: datetime.today(),
    institution: [〇〇大学],
  ),
)

#set text(font: ("Arial", "BIZ UDPGothic"), lang: "ja")

#title-slide()

= セクション1

== スライドのタイトル

- 下部の3分割フッターがBoadillaの `infolines` に近い構成になります。
- ヘッダーの主張も控えめで、本文スペースを広く確保できます。
