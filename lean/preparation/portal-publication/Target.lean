import Mathlib.Data.Nat.Fib.Basic

def wishpool_target_prop : Prop :=
  ∀ c : ℕ → Fin 2, ∀ k : ℕ, 2 ≤ k →
    ∃ (x : ℕ → ℕ) (a : Fin 2),
      (∀ i < k, 0 < x i ∧ c (x i) = a) ∧
      ∀ i : ℕ, i + 1 < k →
        x i < x (i + 1) ∧ ∃ j : ℕ, 0 < j ∧ x (i + 1) = x i + Nat.fib j
