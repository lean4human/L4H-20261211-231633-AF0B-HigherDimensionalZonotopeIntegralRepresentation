import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop := by
  classical
  exact
    ∃ m : ℕ, 3 ≤ m ∧
    ∃ n : ℕ, 1 ≤ n ∧
      let Grid := Fin m → Fin (2 * n + 1)
      let coordinate (a : Grid) (i : Fin m) : ℤ :=
        ((a i).val : ℤ) - (n : ℤ)
      let norm (a : Grid) : ℕ :=
        Finset.univ.sup (fun i : Fin m => (coordinate a i).natAbs)
      let directions : Finset Grid :=
        Finset.univ.filter fun a =>
          (∃ i : Fin m, 0 < coordinate a i ∧
            ∀ j : Fin m, j < i → coordinate a j = 0) ∧
          (∀ q : ℕ, 2 ≤ q → ∃ i : Fin m, ¬ ((q : ℤ) ∣ coordinate a i))
      let multiplicity (a : Grid) : ℕ := n / norm a
      ∃ p : Fin m → ℤ,
        (∃ t : Grid → ℝ,
          (∀ a ∈ directions, 0 ≤ t a ∧ t a ≤ (multiplicity a : ℝ)) ∧
          (∀ i : Fin m, (p i : ℝ) =
            ∑ a ∈ directions, t a * (coordinate a i : ℝ))) ∧
        ¬ (∃ c : Grid → ℤ,
          (∀ a ∈ directions, 0 ≤ c a ∧ c a ≤ (multiplicity a : ℤ)) ∧
          (∀ i : Fin m, p i = ∑ a ∈ directions, c a * coordinate a i))
