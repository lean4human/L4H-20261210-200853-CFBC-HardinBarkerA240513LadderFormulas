import Mathlib

private def hardinA240513EqualBit (x y : Bool) : ℕ := if x = y then 1 else 0

private def hardinA240513Legal {n : ℕ} (A : Fin n × Fin 2 → Bool) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = false) ∧
  ∀ (i : Fin n) (j : Fin 2),
    hardinA240513EqualBit (A (i, j.rev)) (A (i, j)) +
      (if h : 0 < i.val then
        hardinA240513EqualBit (A (⟨i.val - 1, by omega⟩, j)) (A (i, j)) else 0) +
      (if h : i.val + 1 < n then
        hardinA240513EqualBit (A (⟨i.val + 1, h⟩, j)) (A (i, j)) else 0) ≠ 2

private instance {n : ℕ} (A : Fin n × Fin 2 → Bool) : Decidable (hardinA240513Legal A) :=
  inferInstanceAs (Decidable ((_ : Prop) ∧ ∀ _ _, (_ : ℕ) ≠ 2))

private def hardinA240513Count (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun A : Fin n × Fin 2 → Bool => hardinA240513Legal A)).card

open PowerSeries

def wishpool_target_prop : Prop :=
    (∀ n : ℕ, 6 ≤ n →
      (hardinA240513Count n : ℤ) = 2 * (hardinA240513Count (n - 1) : ℤ) + (hardinA240513Count (n - 2) : ℤ) - (hardinA240513Count (n - 3) : ℤ) -
        2 * (hardinA240513Count (n - 4) : ℤ) + (hardinA240513Count (n - 5) : ℤ)) ∧
    (1 - X) * (1 - X - 2 * X ^ 2 - X ^ 3 + X ^ 4) *
        (PowerSeries.mk fun n => (hardinA240513Count n : ℤ)) =
      X * (2 - X) * (1 - X ^ 2 - 2 * X ^ 3)
