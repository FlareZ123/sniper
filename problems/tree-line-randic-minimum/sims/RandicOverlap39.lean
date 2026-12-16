import Std
namespace Randic39

def pairSum (f : Nat → Nat → Nat) : List Nat → Nat
  | [] => 0
  | a :: xs => (xs.map (f a)).sum + pairSum f xs

def diff (a b : Nat) : Nat := (a-b)+(b-a)

theorem abs_min (a b : Nat) : diff a b + 2 * min a b = a+b := by
  unfold diff
  omega

theorem row_identity (a : Nat) (xs : List Nat) :
    (xs.map (diff a)).sum + 2 * (xs.map (min a)).sum =
      xs.length * a + xs.sum := by
  induction xs with
  | nil => simp
  | cons b ys ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul]
    have h := abs_min a b
    omega

theorem pair_identity (xs : List Nat) :
    pairSum diff xs + 2 * pairSum min xs =
      (xs.length-1)*xs.sum := by
  induction xs with
  | nil => simp [pairSum]
  | cons a xs ih =>
    cases xs with
    | nil => simp [pairSum]
    | cons b ys =>
      have hr := row_identity a (b::ys)
      simp only [pairSum, List.length_cons, List.sum_cons] at *
      simp only [Nat.add_sub_cancel, Nat.add_mul, Nat.mul_add] at *
      omega

theorem local_surplus (d u : Nat) (hd : 2 ≤ d) (hu : u ≤ d)
    (hu1 : u = 1 → 3 ≤ d) :
    3*u*(d*(d-1)) + 6*(d-u)*(d-u-1) ≥ (u+4)*(d*(d-1)) := by
  by_cases h : 2 ≤ u
  · have hh : u+4 ≤ 3*u := by omega
    have hm := Nat.mul_le_mul_right (d*(d-1)) hh
    omega
  · have huv : u=0 ∨ u=1 := by omega
    rcases huv with rfl | rfl
    · simp [Nat.mul_assoc]
      omega
    · have h3 := hu1 rfl
      have hh : 2*d ≤ 6*(d-2) := by omega
      have hm := Nat.mul_le_mul_right (d-1) hh
      simp only [Nat.sub_sub, Nat.reduceAdd, Nat.mul_assoc] at hm ⊢
      rw [Nat.mul_comm (d-1) (d-2)]
      omega

#print axioms abs_min
#print axioms row_identity
#print axioms pair_identity
#print axioms local_surplus
end Randic39
