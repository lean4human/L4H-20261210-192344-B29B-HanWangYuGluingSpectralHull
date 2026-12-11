-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Matrix.HanWangYuGluingSpectrumRefutation

/-- The fixed upstream counterexample disproves the registered universal conjecture. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Quantum.Matrix.HanWangYuGluingSpectrumRefutation.result
  intro k M θ hθ hs
  let M' : Fin k → HanWangYuRootedChain := fun i =>
    ⟨(M i).n, (M i).A, (M i).stochastic⟩
  have hglue :
      hanWangYuGlue M' θ =
        D5.S3.Quantum.Matrix.HanWangYuGluingSpectrumRefutation.glue M θ := by
    funext x y
    rcases x with _ | ⟨i, v⟩ <;> rcases y with _ | ⟨j, w⟩ <;> rfl
  rw [← hglue]
  exact h k M' θ hθ hs
