import Mathlib

open Matrix
open scoped BigOperators

/-- A Markov chain `M_i = (S_i, A_i)` with the fixed point `v_0^i`: states `Fin (n + 1)` with `v_0^i = 0`, and
`A v w` the transition probability from `w` to `v` (column stochastic, as in the source). -/
structure HanWangYuRootedChain where
  n : ℕ
  A : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ
  stochastic : A ∈ Matrix.colStochastic ℝ (Fin (n + 1))

/-- Definition 8, the `θ`-gluing: `a_vw = a^i_vw` for `v ∈ S_i`, `w ∈ S_i ∖ {v_0}`; `a_vw = θ_i a^i_vw` for
`v ∈ S_i ∖ {v_0}`, `w = v_0`; `a_{v_0 v_0} = Σ_i θ_i a^i_{v_0 v_0}`; and `0` otherwise. -/
def hanWangYuGlue {k : ℕ} (M : Fin k → HanWangYuRootedChain) (θ : Fin k → ℝ) :
    Matrix (Option (Σ i, Fin (M i).n)) (Option (Σ i, Fin (M i).n)) ℝ :=
  fun x y => match x, y with
    | none, none => ∑ i, θ i * (M i).A 0 0
    | some ⟨i, v⟩, none => θ i * (M i).A v.succ 0
    | none, some ⟨j, w⟩ => (M j).A 0 w.succ
    | some ⟨i, v⟩, some ⟨j, w⟩ => if h : i = j then (M j).A (h ▸ v).succ w.succ else 0

/-- Conjecture 1: "Glue Markov chains `M_i = (S_i, A_i)` to a Markov chain `M = (S, A)`, then all the eigenvalues
of `A` lie in the convex hull of the eigenvalues of all `A_i` on the complex plane." -/
def hanWangYuGluingClaim : Prop :=
  ∀ (k : ℕ) (M : Fin k → HanWangYuRootedChain) (θ : Fin k → ℝ),
    (∀ i, 0 < θ i ∧ θ i < 1) → ∑ i, θ i = 1 →
      spectrum ℂ ((hanWangYuGlue M θ).map (algebraMap ℝ ℂ)) ⊆
        convexHull ℝ (⋃ i, spectrum ℂ ((M i).A.map (algebraMap ℝ ℂ)))

/-- Conjecture 1, spectral convex hull containment for every admissible finite gluing. -/
def wishpool_target_prop : Prop :=
  hanWangYuGluingClaim
