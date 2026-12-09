import Mathlib

open scoped BigOperators

/-- A stochastic kernel with input-first indexing. -/
def DoolittleChitambar.IsRowStochastic {A B : Type*} [Fintype B]
    (p : A → B → ℝ) : Prop :=
  (∀ x y, 0 ≤ p x y) ∧ (∀ x, (∑ y, p x y) = 1)

/-- Exact simulation with d messages and a finite shared random seed, as in Eq. (2). -/
def DoolittleChitambar.IsSimulable {α : Type} {k : ℕ} (d : ℕ)
    (p : α → Fin k → ℝ) : Prop :=
  ∃ n : ℕ, ∃ q : Fin n → ℝ,
    ∃ t : Fin n → α → Fin d → ℝ, ∃ r : Fin n → Fin d → Fin k → ℝ,
      (∀ l, 0 ≤ q l) ∧ (∑ l, q l = 1) ∧
      (∀ l, DoolittleChitambar.IsRowStochastic (t l)) ∧
      (∀ l, DoolittleChitambar.IsRowStochastic (r l)) ∧
      ∀ x y, p x y = ∑ l, q l * ∑ μ, r l μ y * t l x μ

/-- The certificate-size conjecture following Theorem 2 of arXiv:2102.12543v1. -/
def wishpool_target_prop : Prop :=
  ∀ (m k d : ℕ), 1 ≤ d → d < k → ∀ (p : Fin m → Fin k → ℝ),
    DoolittleChitambar.IsRowStochastic p →
    ¬ DoolittleChitambar.IsSimulable d p →
    ∃ i : Finset (Fin m), i.Nonempty ∧ i.card ≤ k.choose d ∧
      ¬ DoolittleChitambar.IsSimulable d ((i : Set (Fin m)).domRestrict p)
