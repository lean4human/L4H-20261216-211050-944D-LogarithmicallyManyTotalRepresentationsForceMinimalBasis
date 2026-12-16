import Mathlib

/-- A representation by one to k positive summands from A, counted up to permutation. -/
structure E870TotalRepresentation (A : Set ℕ) (k n : ℕ) where
  terms : Multiset ℕ
  card_pos : 0 < terms.card
  card_le : terms.card ≤ k
  terms_pos : ∀ a ∈ terms, 0 < a
  terms_mem : ∀ a ∈ terms, a ∈ A
  sum_eq : terms.sum = n

/-- Positivity and the sum bound each term by n, so this representation type is finite. -/
noncomputable def e870TotalRepresentationCount (A : Set ℕ) (k n : ℕ) : ℕ :=
  Nat.card (E870TotalRepresentation A k n)

def e870TotalIsBasis (A : Set ℕ) (k : ℕ) : Prop :=
  ∃ N : ℕ, ∀ n : ℕ, N ≤ n → Nonempty (E870TotalRepresentation A k n)

def e870TotalIsMinimalBasis (B : Set ℕ) (k : ℕ) : Prop :=
  e870TotalIsBasis B k ∧
    ∀ D : Set ℕ, D ⊆ B → D ≠ B → ¬ e870TotalIsBasis D k

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 3 ≤ k →
    ∃ c : ℝ, 0 < c ∧
      ∀ A : Set ℕ, (∀ a ∈ A, 0 < a) → e870TotalIsBasis A k →
        (∃ N : ℕ, ∀ n : ℕ, N ≤ n →
          c * Real.log (n : ℝ) ≤ (e870TotalRepresentationCount A k n : ℝ)) →
        ∃ B : Set ℕ, B ⊆ A ∧ e870TotalIsMinimalBasis B k
