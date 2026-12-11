import Mathlib

def wishpool_target_prop : Prop :=
  let isPartition := fun (n : ℕ) (x : Fin n → ℕ) =>
    Finset.univ.sum (fun s : Fin n => (s.val + 1) * x s) = n
  let represents := fun (n r : ℕ) (x : Fin n → ℕ)
      (y : Fin r → Fin n → ℕ) (weights : Fin r → ℝ) =>
    Function.Injective y ∧
    (∀ j, y j ≠ x) ∧
    (∀ j, isPartition n (y j)) ∧
    (∀ j, 0 < weights j) ∧
    Finset.univ.sum weights = 1 ∧
    (∀ s, (x s : ℝ) = Finset.univ.sum (fun j : Fin r => weights j * (y j s : ℝ)))
  let occurs := fun (k n : ℕ) =>
    0 < n ∧
    ∃ x : Fin n → ℕ,
      isPartition n x ∧
      (∃ (y : Fin k → Fin n → ℕ) (weights : Fin k → ℝ), represents n k x y weights) ∧
      ∀ (r : ℕ) (y : Fin r → Fin n → ℕ) (weights : Fin r → ℝ),
        represents n r x y weights → k ≤ r
  ∃ firstTotal : ℕ → ℕ,
    Computable firstTotal ∧
    ∀ k : ℕ, 2 ≤ k →
      occurs k (firstTotal k) ∧ ∀ n : ℕ, n < firstTotal k → ¬ occurs k n
