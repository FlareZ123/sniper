import Mahler141

namespace MahlerThreeFull141
open Mahler141

-- A literal integer forward-difference triangle; no residue model assumed.
def diffRow : List Int -> List Int
  | [] => []
  | [_] => []
  | a::b::xs => (b-a)::diffRow (b::xs)

def diffIter : Nat -> List Int -> List Int
  | 0, xs => xs
  | n+1, xs => diffIter n (diffRow xs)

def coeff (n : Nat) : Int :=
  (diffIter n ((List.range (n+1)).map fun i => term 3 (i+1))).head!

def beta (h : Nat) : Int := coeff (2*h+1) / (-3 : Int)^h

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem branch_zero_samples : beta 18 % 243 = 60 ∧ beta 27 % 243 = 78 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem branch_five_samples : beta 23 % 243 = 9 ∧ beta 32 % 243 = 198 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem branch_four_samples : beta 22 % 243 = 54 ∧ beta 31 % 243 = 189 ∧
    beta 40 % 243 = 0 ∧ beta 49 % 243 = 216 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small_beta_samples : beta 0 % 3 = 2 ∧ beta 1 % 9 = 6 ∧
    beta 4 % 9 = 3 ∧ beta 5 % 27 = 9 ∧ beta 13 % 6561 = 2187 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residue_screen : (List.range 9).map (fun i => beta (18+i) % 3) =
    [0,1,1,2,0,0,1,2,2] ∧ coeff 2 % 3 = 1 := by decide

theorem power_gt (k : Nat) : 2*k+1 < 3^(k+1) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show k.succ+1 = (k+1)+1 by omega, Nat.pow_succ]
    omega

theorem exceptional_error_separation (k v : Nat) (hk : 2 ≤ k)
    (hd : 3^v ∣ 2*k+1) : 2+v < 3*k := by
  have hle : 3^v ≤ 2*k+1 := Nat.le_of_dvd (by omega) hd
  have hgt := power_gt k
  have hv : v ≤ k := by
    by_cases h : v ≤ k
    · exact h
    have hh : 3^(k+1) ≤ 3^v := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  omega

-- The all-depth Mahler tail bound used to prove the normalized branch isometry.
theorem log_bound_aux (m t : Nat) (hm : 4 ≤ m) (ht : 3^t ≤ m) : t ≤ m-3 := by
  have hgt : ∀ t : Nat, t+3 ≤ 3^t ∨ t ≤ 1 := by
    intro t
    induction t with
    | zero => exact Or.inr (by decide)
    | succ t ih =>
      by_cases hh : t ≤ 1
      · have : t = 0 ∨ t = 1 := by omega
        rcases this with h | h <;> subst t <;> decide
      · rcases ih with h | h
        · left
          rw [Nat.pow_succ]
          omega
        · omega
  rcases hgt t with h | h <;> omega

theorem tail_digit_gain (m t : Nat) (hm : 4 ≤ m) (ht : 3^t ≤ m) :
    4+t ≤ (3*m+0)/2 := by
  have h := log_bound_aux m t hm ht
  omega

#print axioms power_gt
#print axioms exceptional_error_separation
#print axioms log_bound_aux
#print axioms tail_digit_gain
#print axioms residue_screen
#print axioms branch_zero_samples
#print axioms branch_five_samples
#print axioms branch_four_samples
#print axioms small_beta_samples
end MahlerThreeFull141
