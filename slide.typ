#import "@preview/touying:0.6.1": *
#import themes.university: *

#show: university-theme.with(
  aspect-ratio: "4-3",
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

#set text(font: ("Arial", "BIZ UDPGothic"), lang: "ja", size: 22pt)

// ページからのあふれを検知し、フォント縮小・スケーリングで1ページに収める関数
#let fit-to-page(min-size: 12pt, max-size: 22pt, step: 1pt, body) = layout(avail => {
  let size = max-size
  let result = none
  while size >= min-size {
    let styled = {
      set text(size: size)
      body
    }
    let m = measure(width: avail.width, styled)
    if m.height <= avail.height {
      result = styled
      break
    }
    size -= step
  }
  if result != none {
    result
  } else {
    // 最小フォントサイズでも収まらない場合は全体をスケーリングして1ページに収める
    let styled = {
      set text(size: min-size)
      body
    }
    let m = measure(width: avail.width, styled)
    let ratio = calc.min(1.0, avail.height / calc.max(m.height, 1pt))
    scale(x: ratio * 100%, y: ratio * 100%, origin: top + left, reflow: true, styled)
  }
})

#title-slide()

= 研究背景

== 研究背景

#fit-to-page[
  - #underline[#strong[格子暗号は耐量子計算機暗号の一つ（ML-KEM, ML-DSA, Falcon）]]
    - 安全性はSVPやCVPなどの格子問題の求解困難性に基づく
    - 格子暗号の安全性評価には，格子問題の求解困難性評価が必要
  - *基底簡約は格子問題の求解に必須の技術*
  - ModuleLWE格子は回転構造をもっている
    - 現在使用されているBKZやその改良は回転構造を無視して、"通常"の格子として扱っている
]

== 研究の目的

#fit-to-page[
  - #underline[#strong[Babaiの最近平面法 @Babai86 を改良]]
    - 目標ベクトル$bold(t)$を回転させる
    - 回転させた目標ベクトルに対して最近平面法を行う
    - $bold(t)$との誤差が最小のベクトルを採用する
  - #underline[#strong[回転構造を利用するBKZ @SE94 の変種の提案]]
    - 局所射影ブロック格子上の最短ベクトルを挿入する操作
      - RotBabaiでより短いベクトルを探索
      - 挿入位置をより前部にできる
  - #underline[#strong[実験比較]]
    - テストケースとしてKyber-challenge @bochum-challenges を採用
    - 通常のBKZとブロックサイズやツアー数などを比較
]

= 準備

== 数学的準備

#fit-to-page[
  - 一次独立な$bold(b)_1, dots, bold(b)_d$の整数係数の一次結合全体$ L=cal(L)(bold(b)_1,dots,bold(b)_d)=lr(brace.l sum_(i=1)^d a_i bold(b)_i mid(|) a_i in ZZ brace.r) $を*格子*，$bold(b)_1,dots,bold(b)_d$を*基底*，$d$を*次元*と呼ぶ$ bold(b)_star.op :=bold(b)_1, bold(b)_i^star.op :=bold(b)_i-sum_(j=1)^(i-1)μ_(i,j)bold(b)_j^star.op, μ_(i, j) = (chevron.l bold(b)_i, bold(b)_j^star.op chevron.r)/ norm(bold(b)_j^star.op)^2 $で定義される$bold(b)_1^star.op,dots,bold(b)_n^star.op$を*GSOベクトル*，$μ=(μ_(i, j))$を*GSO係数行列*と呼ぶ
  - 格子$L$の#strong[体積]を
  $ op("vol")(L)=product_(i=1)^n norm(bold(b)_i^star.op) $
  と表し，これは基底にとり方によらない
]

== LWE

#fit-to-page[
  Regev @Regev05 により提案
  - $n,m$：正整数，$q ≥ 3$：素数，$χ$：$ZZ$上の誤差分布
  - $s ∈ FF_q^n$：秘密ベクトル（fixed），$bold(a)_i ∈ FF_q^n,e_i ∈ ZZ$：一様ランダム，$bold(s)∈FF_q^n$：秘密ベクトル（fixed）
  - $t_i≡chevron.l bold(a_i), bold(s)chevron.r+e_i op("mod") q (1≤i≤m)$

  #strong[LWE問題]：$m$組$(bold(a)_1, t_1),dots, (bold(a)_m, t_m)$が与えられたとき，秘密ベクトル$bold(s)$を求めよ

  - #underline[#strong[解法]]
  $ mat(q bold(E), bold(O)_(m,n), bold(0)_m^T; bold(A),bold(E)_n,bold(0_n^T);-bold(t),bold(0)_n,1) $の行ベクトルの張る格子の最短ベクトル$→(-bold(e),bold(s),1)⇒$解読
]

== ModuleLWE

#fit-to-page[
  Module-LWE @LS15 $→$LWE問題の変種

  - $k,n∈ ZZ_(>0),n:$2冪, $q ≡ 1 op("mod") n$：奇素数
  - $R_n:=ZZ [X] slash chevron.l X^n+1 chevron.r$，$R_(n,q):= R_n slash q R_n ≈ FF_q [X] slash chevron.l X^n+1 chevron.r$
  - $χ$：$FF_q$上の誤差分布
  - $(s_1(X), dots, s_k (X))∈ R_n^k$：fixed
  - $(a_(1,j) (X), dots, a_(k,j) (X)) ← R_(n,q)^k$
  - $s_j (X) ∈ R_n$
  - $t_j (X) ≡ sum_(i=1)^k s_i (X) a_(i,j) (X) op("mod") q$

  #strong[ModuleLWE問題]：$m$組$(a_(1,1) (X), dots, a_(k, 1) (X), t_1 (X))$，$dots$，$(a_(1, m) (X), dots, a_(k, m) (X), t_m(X))$が与えられたとき，秘密ベクトル$(s_1 (X),dots,s_k (X))$を求めよ

- #underline[#strong[解法]]

  $bold(t)≡bold(s A)+bold(e)$
]

= 参考文献

== 参考文献

#[
  #set text(lang: "en")
  #bibliography("ref.bib", title: none, style: "ieee")
]