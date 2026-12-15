import Std

namespace BGGHZeroSumFreeCore

def bggHK (m : Nat) : Nat := (m+1)*(m+1)/4

theorem kneser_threshold_iff (m k d : Nat) (hd : d ≤ m) :
    k ≤ d*d/2 + (m-d) + 1 ↔ 2*k + 2*d ≤ d*d + 2*m + 2 := by
  have hdiv : d*d/2 + (m-d) + 1 = (d*d + 2*((m-d)+1))/2 := by
    rw [Nat.add_mul_div_left (d*d) ((m-d)+1) (by decide : 0 < 2)]
    omega
  rw [hdiv, Nat.le_div_iff_mul_le (by decide : 0 < 2)]
  omega

theorem square_shift (d : Nat) (hd : 1 ≤ d) :
    d*d = (d-1)*(d-1) + 2*d - 1 := by
  cases d with
  | zero => omega
  | succ n => simp; omega

theorem threshold_square_iff (m k d : Nat) (hd : 1 ≤ d) (hq : 2*m+1 ≤ 2*k) :
    (2*k + 2*d ≤ d*d + 2*m + 2) ↔
    (2*k - 2*m - 1 ≤ (d-1)*(d-1)) := by
  have hsq := square_shift d hd
  omega

theorem target_threshold_from_square (m k d : Nat)
    (hd : 1 ≤ d) (hdm : d ≤ m) (hq : 2*m+1 ≤ 2*k)
    (hroot : 2*k - 2*m - 1 ≤ (d-1)*(d-1)) :
    k ≤ d*d/2 + (m-d) + 1 := by
  exact (kneser_threshold_iff m k d hdm).2
    ((threshold_square_iff m k d hd hq).2 hroot)

theorem bggH_K_lower (m : Nat) (hm : 4 ≤ m) :
    m+1 ≤ bggHK m := by
  have hm' : 4 ≤ m+1 := by omega
  have hmul : (m+1)*4 ≤ (m+1)*(m+1) := Nat.mul_le_mul_left (m+1) hm'
  rw [Nat.le_div_iff_mul_le (by decide : 0 < 4)]
  exact hmul

theorem bggH_target_threshold_from_square (m d : Nat)
    (hm : 4 ≤ m) (hd : 1 ≤ d) (hdm : d ≤ m)
    (hroot : 2*bggHK m - 2*m - 1 ≤ (d-1)*(d-1)) :
    bggHK m ≤ d*d/2 + (m-d) + 1 := by
  have hk := bggH_K_lower m hm
  have hq : 2*m+1 ≤ 2*bggHK m := by omega
  exact target_threshold_from_square m (bggHK m) d hd hdm hq hroot

theorem disjoint_witness_classification (m d t : Nat)
    (hm : m = d + t) (hdisj : 2*t ≤ d)
    (hbelow : d < (2*(m+1)+2)/3) :
    (m = 3*t ∧ d = 2*t) ∨ (m = 3*t+1 ∧ d = 2*t+1) := by
  omega

#print axioms target_threshold_from_square
#print axioms bggH_target_threshold_from_square
#print axioms bggH_K_lower

end BGGHZeroSumFreeCore
