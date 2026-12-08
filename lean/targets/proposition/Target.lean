import Mathlib.Data.Matrix.Basic
import Mathlib.Basic.Real.Basic

/-- Consecutive vertices are joined in both directions, and `L` selects the loops. -/
def evenDoublePathArc {n : ℕ} (L : Finset (Fin n)) (i j : Fin n) : Prop :=
  i.val + 1 = j.val ∨ j.val + 1 = i.val ∨ (i = j ∧ i ∈ L)

/-- Entrywise annihilation and the transpose commutator force the test matrix to vanish. -/
def hasNonSymmetricStrongSpectralProperty {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∀ X : Matrix (Fin n) (Fin n) ℝ,
    (∀ i j, A i j * X i j = 0) →
    A * X.transpose - X.transpose * A = 0 →
    X = 0

/-- Koljančić–Oblak, Question 5.11. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n → Even n → ∀ L : Finset (Fin n), L.Nonempty →
    ∃ A : Matrix (Fin n) (Fin n) ℝ,
      (∀ i j, A i j ≠ 0 ↔ evenDoublePathArc L i j) ∧
      hasNonSymmetricStrongSpectralProperty A
