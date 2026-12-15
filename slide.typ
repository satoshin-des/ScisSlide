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
    title: [Module-LWE格子の回転構造を利用したBabai最近平面法の拡張とBKZへの組み込み],
    subtitle: [Touying universityテーマの調整],
    author: [佐藤 新, 安田 雅哉],
    date: datetime.today(),
    institution: [立教大学大学院理学研究科],
  ),
)

#set text(font: ("Arial", "BIZ UDPGothic"), lang: "ja", size: 16pt)

#title-slide()

= セクション1

== 数学的準備

- 一次独立な$bold(b)_1, dots, bold(b)_d$の整数係数の一次結合全体$ L=cal(L)(bold(b)_1,dots,bold(b)_d)=lr(brace.l sum_(i=1)^d a_i bold(b)_i | a_i in ZZ brace.r) $を*格子*，$bold(b)_1,dots,bold(b)_d$を*基底*，$d$を*次元*と呼ぶ
