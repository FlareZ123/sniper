import Lean.Elab.Tactic.Omega

namespace FibreBoundsAgent12

/-- Each positive gap factor is one plus a nonnegative excess. -/
theorem one_add_le_two_pow (a : Nat) : a + 1 <= 2 ^ a := by
  induction a with
  | zero => simp
  | succ a ih =>
      have hlin : a + 2 <= 2 * (a + 1) := by omega
      calc
        a + 2 <= 2 * (a + 1) := hlin
        _ <= 2 * (2 ^ a) := Nat.mul_le_mul_left 2 ih
        _ = 2 ^ (a + 1) := by rw [Nat.pow_succ]; omega

/-- Product of (1 + excess) is at least one plus total excess. -/
theorem one_plus_sum_le_prod (xs : List Nat) :
    1 + xs.sum <= (xs.map (fun a => a + 1)).prod := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
      simp only [List.sum_cons, List.map_cons, List.prod_cons]
      have hpos : 1 <= a + 1 := by omega
      have hS : xs.sum <= (a + 1) * xs.sum := by
        simpa using Nat.mul_le_mul_right xs.sum hpos
      have hbase : (a + 1) + xs.sum <= (a + 1) * (1 + xs.sum) := by
        rw [Nat.mul_add]
        simp only [Nat.mul_one]
        omega
      have hbase2 : 1 + (a + xs.sum) <= (a + 1) * (1 + xs.sum) := by omega
      exact Nat.le_trans hbase2 (Nat.mul_le_mul_left (a + 1) ih)

/-- Product of (1 + excess) is at most two to the total excess. -/
theorem prod_one_add_le_two_pow_sum (xs : List Nat) :
    (xs.map (fun a => a + 1)).prod <= 2 ^ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
      simp only [List.sum_cons, List.map_cons, List.prod_cons]
      calc
        (a + 1) * (xs.map (fun a => a + 1)).prod <= (2 ^ a) * (2 ^ xs.sum) :=
          Nat.mul_le_mul (one_add_le_two_pow a) ih
        _ = 2 ^ (a + xs.sum) := by rw [← Nat.pow_add]

/--
If the r+1 positive gap factors sum to 2r-1, their product lies in
[r-1, 2^(r-2)]. This is the multiplicity interval used for the weighted
image-node capacities in the rank-nine double-star quotient.
-/
theorem gap_multiplicity_bounds (r : Nat) (excess : List Nat)
    (hsum : excess.sum = r - 2) (hr : 2 <= r) :
    r - 1 <= (excess.map (fun a => a + 1)).prod /\
    (excess.map (fun a => a + 1)).prod <= 2 ^ (r - 2) := by
  constructor
  · have h := one_plus_sum_le_prod excess
    rw [hsum] at h
    omega
  · rw [hsum]
    exact prod_one_add_le_two_pow_sum excess

end FibreBoundsAgent12
