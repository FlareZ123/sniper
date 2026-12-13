import Std

namespace PLRSSparseCritic

def lag (b : List Int) (i : Nat) : Int :=
  if i <= b.length then (b[b.length - i]?).getD 0 else 0

def step (V : List Nat) (L : Nat) (b : List Int) : Int :=
  Int.ofNat (V.count b.length) + (if L = 0 then 0 else lag b L) +
  (V.map (fun i => lag b (i+1) - lag b i)).sum

def gaps (V : List Nat) (L n : Nat) : List Int :=
  (List.range (n+1)).foldl (fun b _ => b ++ [step V L b]) []

def coeff (V : List Nat) (L n : Nat) : Int := ((gaps V L n)[n]?).getD 0

-- L=0 denotes the unwrapped denominator 1+(1-z)V.
theorem mixed_k3 : coeff [3,4,6,7] 0 10 = -1 := by decide

theorem short_mixed_cases :
  coeff [2,4,6,7] 0 9 = -2 ∧
  coeff [2,4,6,8] 0 10 = -1 ∧
  coeff [2,4,6,9] 0 11 = -3 ∧
  coeff [2,4,6,10] 0 11 = -1 ∧
  coeff [2,4,6,11] 0 16 = -2 ∧
  coeff [2,4,6,11] 13 16 = -2 ∧
  coeff [2,4,6,11] 14 16 = -1 ∧
  coeff [2,4,6] 0 11 = -1 := by decide

theorem first_multiple_range (a L : Nat) (h : a+1 <= L) :
    2*a <= 2*L-2 := by omega

theorem inner_step_range (a d L : Nat) (hd : 2 <= d)
    (ha : 2*d <= a) (hL : 2*a+1 <= L) :
    2*a+d <= 2*L-2 ∧ 2*a+d < 3*a ∧ 2*a+d < L+a := by omega

theorem consecutive_range (a t L j : Nat) (ht : 1 <= t)
    (hL : a+t <= L) (hj : j < a) :
    a+t+j <= 2*L-2 ∧ a+t+j < 2*a+t ∧ a+t+j < L+a := by omega

theorem consecutive_tail_range (a t L delta : Nat) (ha : 2 <= a)
    (ht : 2*a <= t) (hd : delta < a) (hL : a+t+delta = L) :
    3*a+t+delta <= 2*L-2 ∧ 3*a+t+delta < 3*a+2*t := by omega

theorem equal_step_range (a t L : Nat) (_ha : 2 <= a) (ht : 1 <= t)
    (hL : a*t+1 <= L) : a*(t+1) <= 2*L-2 ∧ a*(t+1) < L+a := by
  have h := Nat.mul_le_mul_left a ht
  simp [Nat.mul_add] at *
  omega

theorem equal_step_tail_range (a t L : Nat) (ha : 2 <= a) (ht : a+1 <= t)
    (hL : a*t+1 <= L) : a*(t+1)+a+1 <= 2*L-2 ∧
    a*(t+1)+a+1 < a+2*L ∧ a*(t+1)+a+1 < a+2*(a*(t+1)) := by
  have h := Nat.mul_le_mul_left a (show 3 <= t by omega)
  simp [Nat.mul_add, Nat.mul_comm a 3] at *
  omega

#print axioms mixed_k3
#print axioms short_mixed_cases
#print axioms first_multiple_range
#print axioms inner_step_range
#print axioms consecutive_range
#print axioms consecutive_tail_range
#print axioms equal_step_range
#print axioms equal_step_tail_range
end PLRSSparseCritic
