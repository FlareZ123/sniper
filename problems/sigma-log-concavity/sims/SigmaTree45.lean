import Std

namespace SigmaTree45

def X (t : Nat) : Nat := 2^t - 1

theorem X_step (t : Nat) : X (t+1) = 2 * X t + 1 := by
  have hp : 0 < 2^t := Nat.pow_pos (by decide)
  unfold X
  rw [Nat.pow_succ]
  omega

theorem x_pos (t : Nat) (h : 1 ≤ t) : 1 ≤ X t := by
  have ht : 2^1 ≤ 2^t := Nat.pow_le_pow_right (by decide) h
  unfold X
  omega

theorem x_lower (k : Nat) : 3 * 2^k ≤ X (k+2) := by
  unfold X
  rw [Nat.pow_add]
  have hp : 0 < 2^k := Nat.pow_pos (by decide)
  omega

theorem x_square_ge_four (k : Nat) : 9 * 4^k ≤ X (k+2)^2 := by
  have h := Nat.pow_le_pow_left (x_lower k) 2
  calc
    9 * 4^k = (3 * 2^k)^2 := by
      rw [Nat.mul_pow, ← Nat.pow_mul, Nat.mul_comm k 2, Nat.pow_mul]
    _ ≤ _ := h

theorem x_square_ge_three (k : Nat) : 3^k ≤ X (k+1)^2 := by
  cases k with
  | zero => decide
  | succ k =>
    have h34 : 3^k ≤ 4^k := Nat.pow_le_pow_left (by decide) _
    have hx := x_square_ge_four k
    have h3 : 3^k * 3 ≤ 9 * 4^k := calc
      3^k * 3 ≤ 4^k * 3 := Nat.mul_le_mul_right _ h34
      _ = 3 * 4^k := Nat.mul_comm _ _
      _ ≤ _ := Nat.mul_le_mul_right _ (by decide)
    rw [Nat.pow_succ]
    exact Nat.le_trans h3 hx

theorem three_tree_large (k : Nat) : 3 * 43^(k+3) ≤ 64^(k+3) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show k+1+3 = k+3+1 by omega, Nat.pow_succ, Nat.pow_succ]
    calc
      3 * (43^(k+3)*43) = (3*43^(k+3))*43 := by ac_rfl
      _ ≤ 64^(k+3)*43 := Nat.mul_le_mul_right _ ih
      _ ≤ _ := Nat.mul_le_mul_left _ (by decide)

theorem three_tree_all (k m : Nat) (h : 2 ≤ m) :
    3^(k+1)*43^m ≤ (4^m + X (k+1)*8^m)^2 := by
  by_cases hm : m = 2
  · subst m
    cases k with
    | zero => decide
    | succ k =>
      have hx := x_square_ge_four k
      have h34 : 3^k ≤ 4^k := Nat.pow_le_pow_left (by decide) _
      have ht : 3^(k+1+1) ≤ X (k+1+1)^2 := by
        rw [show k+1+1 = k+2 by omega, Nat.pow_add]
        exact Nat.le_trans (by simpa [Nat.mul_comm] using Nat.mul_le_mul_left 9 h34) hx
      have hh : 43^2 ≤ (8^2)^2 := by decide
      have hmul := Nat.mul_le_mul ht hh
      rw [← Nat.mul_pow] at hmul
      exact Nat.le_trans hmul (Nat.pow_le_pow_left (Nat.le_add_left _ _) 2)
  · have hm3 : 3 ≤ m := by omega
    have hh := three_tree_large (m-3)
    have he : m-3+3=m := by omega
    rw [he] at hh
    have ht := x_square_ge_three k
    have hmul := Nat.mul_le_mul ht hh
    have hL : 3^k * (3 * 43^m) = 3^(k+1)*43^m := by rw [Nat.pow_succ]; ac_rfl
    rw [hL] at hmul
    have hR : X (k+1)^2 * 64^m = (X (k+1)*8^m)^2 := by
      rw [Nat.mul_pow, ← Nat.pow_mul, Nat.mul_comm m 2, Nat.pow_mul]
    rw [hR] at hmul
    exact Nat.le_trans hmul (Nat.pow_le_pow_left (Nat.le_add_left _ _) 2)

/-- Integer four-edge payment for the two-tree criterion. -/
theorem four_block (k : Nat) : 3^k * 17^(4*k) ≤ 4^k * 16^(4*k) := by
  rw [Nat.pow_mul, Nat.pow_mul, ← Nat.mul_pow, ← Nat.mul_pow]
  exact Nat.pow_le_pow_left (by decide) _

theorem two_tree_ratio (k m : Nat) (hm : m ≤ 4*k) :
    3^k * 17^m ≤ 4^k * 16^m := by
  have h := four_block k
  have he : 4*k = m+(4*k-m) := by omega
  rw [he, Nat.pow_add, Nat.pow_add] at h
  have hmul : 16^(4*k-m) ≤ 17^(4*k-m) := Nat.pow_le_pow_left (by decide) _
  have h' := Nat.le_trans (Nat.mul_le_mul_left (3^k * 17^m) hmul) (by simpa [Nat.mul_assoc] using h)
  have hp : 0 < 16^(4*k-m) := Nat.pow_pos (by decide)
  exact Nat.le_of_mul_le_mul_right (by simpa [Nat.mul_assoc] using h') hp

theorem two_tree_quarter (k m : Nat) (hm : m ≤ 4*k) :
    3^(k+2)*17^m ≤ (X (k+2)*4^m)^2 := by
  have h := two_tree_ratio k m hm
  have h9 := Nat.mul_le_mul_left 9 h
  have hx := x_square_ge_four k
  have hh := Nat.mul_le_mul_right (16^m) hx
  calc
    3^(k+2)*17^m = 9*(3^k*17^m) := by rw [Nat.pow_add, show 3^2 = 9 by decide]; ac_rfl
    _ ≤ 9*(4^k*16^m) := h9
    _ = (9*4^k)*16^m := by ac_rfl
    _ ≤ X (k+2)^2 * 16^m := hh
    _ = (X (k+2)*4^m)^2 := by rw [Nat.mul_pow, ← Nat.pow_mul, Nat.mul_comm m 2, Nat.pow_mul]

-- Sharp obstruction at a 20-vertex marked neighborhood with a doubled path.
-- The endpoint Walsh coefficient on the four-colour side, multiplied by 3,
-- exceeds 3 times the two-binary-side coefficient.
theorem double_path_obstruction :
  3*(3^19 + 4^19)^2 < 17^19 + 8*5^19 := by decide

-- Literal root-fixed F_2^2 character sums on three vertices.
def sign (c a : Nat) : Int :=
  if ((c%2)*(a%2)+(c/2)*(a/2))%2=0 then 1 else -1

def avail (a b : Nat) : Nat :=
  if a=0 ∧ b=0 then 3 else if a=0 ∨ b=0 ∨ a=b then 2 else 1

def binAvail (a b : Nat) : Nat := if a=0 ∧ b=0 then 2 else 1

def edge4 (a : Nat) : Nat := if a=0 then 3 else 2

def edge33 (a : Nat) : Nat :=
  (if a%2=0 then 2 else 1) * (if a/2=0 then 2 else 1)

def coeff4 (t s v c d : Nat) : Int :=
  ((List.range 4).map fun a => ((List.range 4).map fun b =>
    sign c a * sign d b * Int.ofNat (avail a b ^ t * edge4 a ^ s * edge4 b ^ v)).sum).sum

def coeff33 (t s v c d : Nat) : Int :=
  ((List.range 4).map fun a => ((List.range 4).map fun b =>
    sign c a * sign d b * Int.ofNat ((binAvail (a%2) (b%2) * binAvail (a/2) (b/2)) ^ t * edge33 a ^ s * edge33 b ^ v)).sum).sum

theorem triple_tree : ∀ c d : Fin 4,
    Int.ofNat (coeff4 1 1 1 c.val d.val).natAbs ≤ coeff33 1 1 1 c.val d.val := by decide

theorem double_triple_one_pair : ∀ c d : Fin 4,
    Int.ofNat (coeff4 2 1 0 c.val d.val).natAbs ≤ coeff33 2 1 0 c.val d.val := by decide

theorem triple_parallel_three : ∀ c d : Fin 4,
    Int.ofNat (coeff4 1 3 0 c.val d.val).natAbs ≤ coeff33 1 3 0 c.val d.val := by decide

theorem triple_parallel_two_obstruction :
    coeff33 1 2 0 0 3 < Int.ofNat (coeff4 1 2 0 0 3).natAbs := by decide

#print axioms X_step
#print axioms x_square_ge_three
#print axioms x_square_ge_four
#print axioms three_tree_large
#print axioms three_tree_all
#print axioms four_block
#print axioms two_tree_ratio
#print axioms two_tree_quarter
#print axioms double_path_obstruction
#print axioms triple_tree
#print axioms double_triple_one_pair
#print axioms triple_parallel_three
#print axioms triple_parallel_two_obstruction

end SigmaTree45
