import Target
import Mathlib.Tactic

/-!
Either every positive integer has a Fibonacci step to its own color, and iterating the steps gives
the sequence, or all Fibonacci translates of one integer have the other color.
-/

theorem wishpool_solution : wishpool_target_prop := by
  intro c k _
  by_cases h : ∀ n : ℕ, 0 < n → ∃ j : ℕ, 0 < j ∧ c (n + Nat.fib j) = c n
  · choose! g hg hc using h
    let x : ℕ → ℕ := fun i => Nat.rec 1 (fun _ y => y + Nat.fib (g y)) i
    have hx : ∀ i, x (i + 1) = x i + Nat.fib (g (x i)) := fun i => rfl
    have hpos : ∀ i, 0 < x i := by
      intro i
      induction i with
      | zero => exact Nat.one_pos
      | succ i ih => rw [hx]; omega
    have hcol : ∀ i, c (x i) = c 1 := by
      intro i
      induction i with
      | zero => rfl
      | succ i ih => rw [hx, hc _ (hpos i), ih]
    refine ⟨x, c 1, fun i _ => ⟨hpos i, hcol i⟩, fun i _ => ⟨?_, g (x i), hg _ (hpos i), hx i⟩⟩
    rw [hx]
    have := Nat.fib_pos.mpr (hg _ (hpos i))
    omega
  · push Not at h
    obtain ⟨n, hn, h⟩ := h
    have two : ∀ u v : Fin 2, u ≠ v → u = 1 - v := by decide
    refine ⟨fun i => n + Nat.fib (i + 2), 1 - c n, fun i _ => ⟨Nat.add_pos_left hn _, ?_⟩,
      fun i _ => ⟨?_, i + 1, Nat.succ_pos i, ?_⟩⟩
    · exact two _ _ (h (i + 2) (by omega))
    · exact Nat.add_lt_add_left (Nat.fib_lt_fib_succ (by omega)) n
    · show n + Nat.fib (i + 1 + 2) = n + Nat.fib (i + 2) + Nat.fib (i + 1)
      have e : Nat.fib (i + 1 + 2) = Nat.fib (i + 1) + Nat.fib (i + 2) := Nat.fib_add_two
      omega
