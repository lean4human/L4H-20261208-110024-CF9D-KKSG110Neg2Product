import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.Binomial

open scoped BigOperators

/-- The generalized binomial coefficient of equation (1.2). -/
noncomputable def kksBinom (a : ℚ) (b : ℤ) : ℚ :=
  if b < 0 then 0 else Ring.choose a b.toNat

/-- The determinant in Section 10 with shifts (1, 1, 0, −2).
Rows and columns have indices 0 through n − 1. -/
noncomputable def kksG110Neg2 (n : ℕ) : ℚ :=
  (Matrix.of fun r c : Fin n =>
    (2 : ℚ) ^ (r.val + 1) *
      kksBinom ((r.val : ℚ) + 4 * (c.val : ℚ)) (4 * (c.val : ℤ) + 1) +
    kksBinom (-(r.val : ℚ) + 4 * (c.val : ℚ) - 2) (4 * (c.val : ℤ) + 1)).det

/-- Conjecture 23, equation (10.7), in arXiv:2401.08481v1.
In the product, j + 1 runs through the source indices 1 through n. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (kksG110Neg2 n : ℝ) =
      -4 * ∏ j ∈ Finset.range n,
        let i : ℝ := (j : ℝ) + 1
        ((3 * i - 2) * Real.Gamma (6 * i - 5) * Real.Gamma (i / 4)) /
          (8 * Real.Gamma (5 * i - 4) * Real.Gamma (5 * i / 4))
