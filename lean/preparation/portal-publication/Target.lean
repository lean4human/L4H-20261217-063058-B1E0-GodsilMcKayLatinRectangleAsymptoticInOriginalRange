import Mathlib

open Filter

/-- Count labelled arrays whose rows and columns both have distinct entries. -/
noncomputable def GodsilMcKay.latinRectangleCount (k n : ℕ) : ℕ :=
  Nat.card { A : Fin k → Fin n → Fin n //
    (∀ i, Function.Injective (A i)) ∧ (∀ j, Function.Injective (fun i => A i j)) }

/-- The comparison function in Godsil and McKay's equation (3), for `k < n`. -/
noncomputable def GodsilMcKay.rectangleAsymptotic (k n : ℕ) : ℝ :=
  (n.factorial : ℝ) ^ k *
    ((n.descFactorial k : ℝ) / (n : ℝ) ^ k) ^ n *
    Real.rpow (1 - (k : ℝ) / (n : ℝ)) (-(n : ℝ) / 2) *
    Real.exp (-(k : ℝ) / 2)

/-- Godsil and McKay, Theorem 1.1. The growth condition ensures `k n < n`
eventually, so only that range of the comparison function affects the limit. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ → ℕ,
    Tendsto (fun n : ℕ => (k n : ℝ) / Real.rpow (n : ℝ) (6 / 7)) atTop (nhds 0) →
    Tendsto (fun n : ℕ =>
      (GodsilMcKay.latinRectangleCount (k n) n : ℝ) /
        GodsilMcKay.rectangleAsymptotic (k n) n) atTop (nhds 1)
