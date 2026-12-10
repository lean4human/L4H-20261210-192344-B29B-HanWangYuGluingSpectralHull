# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Spectral convex hull conjecture for glued Markov chains

## Original statement

    Let $M_i=(S_i,A_i)$, $1\leq i\leq k$, be finite Markov chains, each with a selected state $r_i$. For weights $0<\theta_i<1$ with $\sum_i\theta_i=1$, form their $\theta$-gluing $M=(S,A)$ by identifying the selected states, as in Definition 8.
    
    Decide the conjecture that every complex eigenvalue of $A$ lies in the convex hull of the eigenvalues of all the input matrices:
    $$
    \operatorname{Spec}_{\mathbb C}(A)\subseteq
    \operatorname{conv}_{\mathbb R}\left(\bigcup_{i=1}^k\operatorname{Spec}_{\mathbb C}(A_i)\right).
    $$
    The Lean target is this universal conjecture. A proof or a counterexample decides it.

## Source or original work

    X. B. Han, S. Wang and C. Yu, PageRank of Gluing Networks and Corresponding Markov Chains, Mathematics 13(13) (2025), article 2080. DOI 10.3390/math13132080. Conjecture 1, §4.3, p. 17. The archived transcription asserts that every eigenvalue of the glued transition matrix lies in the convex hull of the eigenvalues of all input transition matrices in the complex plane. The gluing rule is Definition 8, p. 10.

## Definitions and assumptions

    Each $A_i$ is a real column-stochastic matrix on a finite nonempty state set $S_i$. Its entries are nonnegative, every column sums to one, and $(A_i)_{vw}$ is the transition probability from $w$ to $v$. Relabel the selected states as $r_i$ and the other states as disjoint tagged copies. The glued state set is
    $$S=\{r\}\sqcup\bigsqcup_i\bigl(\{i\}\times(S_i\setminus\{r_i\})\bigr).$$
    The gluing matrix is given by the following entries for private states $v\ne r_i$ and $w\ne r_j$.
    $$
    \begin{aligned}
    A_{rr}&=\sum_i\theta_i(A_i)_{r_i r_i},\\
    A_{(i,v),r}&=\theta_i(A_i)_{v r_i},\\
    A_{r,(j,w)}&=(A_j)_{r_j w},\\
    A_{(i,v),(j,w)}&=\begin{cases}
    (A_i)_{vw}&i=j,\\
    0&i\ne j.
    \end{cases}
    \end{aligned}
    $$
    Spectra are taken over $\mathbb C$ by interpreting all real entries as complex numbers. The convex hull is taken over $\mathbb R$ in the complex plane.

## Source attribution

Authors: X. B. Han, S. Wang, C. Yu

Location: Conjecture 1, §4.3, p. 17. The gluing rule and its weight conditions are in Definition 8, p. 10.

The pinned TrureTuring declaration D5.S3.Quantum.Matrix.HanWangYuGluingSpectrumRefutation.result refutes the full conjecture using two identical three-state column-stochastic chains glued with equal weights. The glued matrix has eigenvalue four ninths, and every input eigenvalue has real part at least one half. The upstream revision is 5f1bb01d92f79c036c93b564d2a7931573620ef4. The dossier reports a literature search under issue #19143. Completeness and priority remain unverified.

Previous manuscript commit: `b2eaa603b5d77e0142166b765b7679cdf9ea7b74`

## 中文题面

设 $M_i=(S_i,A_i)$（$1\leq i\leq k$）为有限马尔可夫链，每条链有一个选定状态 $r_i$。给定权重 $0<\theta_i<1$ 且 $\sum_i\theta_i=1$，按照定义 8 将各选定状态识别为同一状态，形成 $\theta$-粘合链 $M=(S,A)$。

判定下列猜想是否成立：$A$ 的每个复特征值都位于各输入矩阵特征值的凸包内，即
$$
\operatorname{Spec}_{\mathbb C}(A)\subseteq
\operatorname{conv}_{\mathbb R}\left(\bigcup_{i=1}^k\operatorname{Spec}_{\mathbb C}(A_i)\right).
$$
Lean 目标为这一全称猜想，可通过证明或反例判定。

## 中文假设

每个 $A_i$ 是有限非空状态集 $S_i$ 上的实列随机矩阵。其元素非负、每列之和为 1，且 $(A_i)_{vw}$ 表示从状态 $w$ 到状态 $v$ 的转移概率。将各选定状态记为 $r_i$，其余状态按所属链加标签以使其互不相交。粘合后的状态集为
$$S=\{r\}\sqcup\bigsqcup_i\bigl(\{i\}\times(S_i\setminus\{r_i\})\bigr).$$
对私有状态 $v\ne r_i$ 和 $w\ne r_j$，粘合后的转移矩阵由以下元素确定。
$$
\begin{aligned}
A_{rr}&=\sum_i\theta_i(A_i)_{r_i r_i},\\
A_{(i,v),r}&=\theta_i(A_i)_{v r_i},\\
A_{r,(j,w)}&=(A_j)_{r_j w},\\
A_{(i,v),(j,w)}&=\begin{cases}
(A_i)_{vw}&i=j,\\
0&i\ne j.
\end{cases}
\end{aligned}
$$
将实矩阵元素视为复数，取复数域上的谱，并在复平面中取实凸包。

## 中文来源说明

X. B. Han、S. Wang、C. Yu，《PageRank of Gluing Networks and Corresponding Markov Chains》，Mathematics 13(13)（2025 年），文章 2080。DOI 10.3390/math13132080。第 4.3 节第 17 页猜想 1。据归档转录，粘合链转移矩阵的每个特征值都位于所有输入链转移矩阵的特征值在复平面形成的凸包内。粘合规则见第 10 页定义 8。

## Mathematical value

The conjecture asks whether every admissible gluing confines the eigenvalues of the resulting transition matrix to the real convex hull of all the input eigenvalues in the complex plane. A single admissible counterexample determines the fate of this universal containment claim.

## 中文价值说明

该猜想考察对每一种合规的粘合，所得转移矩阵的特征值是否都位于所有输入特征值在复平面中的实凸包内。只需一个合规反例即可否证这一全称包含命题。
