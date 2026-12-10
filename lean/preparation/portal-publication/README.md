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
    The Lean target asks for a counterexample to this universal conjecture.

## Source or original work

    X. B. Han, S. Wang and C. Yu, PageRank of Gluing Networks and Corresponding Markov Chains, Mathematics 13(13) (2025), article 2080. DOI 10.3390/math13132080. Conjecture 1, §4.3, p. 17 (gluing in Definition 8, p. 10). “Glue Markov chains M_i = (S_i, A_i) to a Markov chain M = (S, A), then all the eigenvalues of A lie in the convex hull of the eigenvalues of all A_i on the complex plane.”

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
