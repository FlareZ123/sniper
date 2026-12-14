import Lean

/-! Scalar arithmetic behind the exterior-assignment product bound.
The combinatorial injection of extra D_b choices into internal positive
virtual tokens is a separate mathematical premise. -/

theorem nat_le_two_pow (n : Nat) : n ≤ 2^n := by
  induction n with
  | zero => simp
  | succ n ih =>
      have hp : 1 ≤ 2^n := by positivity
      have h : n + 1 ≤ 2 * 2^n := by omega
      simpa [pow_succ] using h

theorem nat_le_two_pow_pred (n : Nat) (hn : 1 ≤ n) :
    n ≤ 2^(n-1) := by
  have h := nat_le_two_pow (n-1)
  have hs : n-1+1=n := Nat.sub_add_cancel hn
  have h' := Nat.add_le_add_right h 1
  simpa [hs] using h'

theorem list_prod_bound : ∀ xs : List Nat,
    (∀ x ∈ xs, 1 ≤ x) → xs.prod ≤ 2^(xs.map (fun x => x-1)).sum := by
  intro xs
  induction xs with
  | nil => intro _; simp
  | cons x xs ih =>
      intro h
      have hx : 1 ≤ x := h x (by simp)
      have hxs : ∀ y ∈ xs, 1 ≤ y := by
        intro y hy
        exact h y (by simp [hy])
      have hp := nat_le_two_pow_pred x hx
      have htail := ih hxs
      calc
        x * xs.prod ≤ 2^(x-1) * 2^(xs.map (fun y => y-1)).sum := Nat.mul_le_mul hp htail
        _ = 2^((x-1) + (xs.map (fun y => y-1)).sum) := by rw [pow_add]
        _ = 2^((x :: xs).map (fun y => y-1)).sum := by simp

theorem sum_over_t_absorb (m : Nat) (hm : 1 ≤ m) : m + 1 ≤ 2^m := by
  exact nat_le_two_pow_pred (m+1) (by omega)
