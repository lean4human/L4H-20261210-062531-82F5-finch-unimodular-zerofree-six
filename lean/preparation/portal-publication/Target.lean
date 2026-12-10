import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-- The entrywise maximum absolute value of a six-by-six integer matrix. -/
private def finchSixMaxAbsEntry (M : Matrix (Fin 6) (Fin 6) ℤ) : ℕ :=
  (Finset.univ : Finset (Fin 6 × Fin 6)).sup (fun ij => (M ij.1 ij.2).natAbs)

/-- Finch's Conjecture 4 on unimodular zerofree matrices of order six. -/
def wishpool_target_prop : Prop :=
  ∀ M : Matrix (Fin 6) (Fin 6) ℤ,
    IsUnit M.det →
    ((∀ i j : Fin 6, M i j ≠ 0) ∧ (∀ i j : Fin 6, (M⁻¹) i j ≠ 0)) →
    finchSixMaxAbsEntry M = 3 →
    finchSixMaxAbsEntry (M⁻¹) = 3 →
    False
