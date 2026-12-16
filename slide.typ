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

= 研究背景

==　研究背景

- *格子暗号は耐量子計算機暗号の一つ（ML-KEM, ML-DSA, Falcon）*
  - 安全性はSVPやCVPなどの格子問題の求解困難性に基づく
  - 格子暗号の安全性評価には，格子問題の求解困難性評価が必要
- *基底簡約は格子問題の求解に必須の技術*
- ModuleLWE格子は回転構造をもっている
    - 現在使用されているBKZやその改良は回転構造を無視して
    \begin{itemize}
        \item LLL~\cite{LLL82} $\rightsquigarrow$ 格子次元に関して多項式時間計算量
        \item BKZ~\cite{SE94}やその改良$\rightsquigarrow$ ブロックサイズに関して指数時間計算量 \\
        \begin{itemize}
            \item BKZは強力な基底簡約アルゴリズムで，安全性解析における標準ツール
            \item LLLと異なり，BKZの停止性は理論的には保証されてない
            \item 実用上，\uline{実行時間}や\uline{繰り返し（ツアー）回数}に上限を設けて\alert{強制停止} \\
            (\texttt{fplll}\cite{fpylll}内のBKZオプションとして\texttt{max\_time}や\texttt{max\_loops}がある)
        \end{itemize}
        \item PotBKZ\cite{SY25}$\rightsquigarrow$SCIS2025で提案．ポテンシャルを減少させることで多項式回で停止

= セクション1

== 数学的準備

- 一次独立な$bold(b)_1, dots, bold(b)_d$の整数係数の一次結合全体$ L=cal(L)(bold(b)_1,dots,bold(b)_d)=lr(brace.l sum_(i=1)^d a_i bold(b)_i mid(|) a_i in ZZ brace.r) $を*格子*，$bold(b)_1,dots,bold(b)_d$を*基底*，$d$を*次元*と呼ぶ$ bold(b)_star.op :=bold(b)_1, bold(b)_i^star.op :=bold(b)_i-sum_(j=1)^(i-1)μ_(i,j)bold(b)_j^star.op, μ_(i, j) =　(chevron.l bold(b)_i, bold(b)_j^star.op chevron.r)/ norm(bold(b)_j^star.op)^2 $で定義される$bold(b)_1^star.op,dots,bold(b)_n^star.op$を*GSOベクトル*，$μ=(μ_(i, j))$を*GSO係数行列*と呼ぶ
- 格子$L$の*体積*を
$ op("vol")(L)=product_(i=1)^n norm(bold(b)_i^star.op) $
と表し，これは基底にとり方によらない