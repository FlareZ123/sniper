import Std
namespace Density400Agent3

theorem initial_overlap (L : Int) (hL : 6863060 ≤ L) :
    61655210 ≤ 9*(L+1) := by omega

theorem overlap_step (k L : Int) (hk : 1 ≤ k)
    (hL : 25584926168*k ≤ 9*L) :
    61655210*(400*k) ≤ 9*(L+1) := by omega

theorem digit_bounds (k t E q r h : Int)
    (hk : 1 ≤ k) (ht : 30825218*k ≤ t ∧ t ≤ 30825219*k)
    (hE : 0 ≤ E ∧ E ≤ 16*k)
    (hq : -2 ≤ q ∧ q ≤ 2) (hr : -188 ≤ r ∧ r ≤ 188)
    (hh : -1764 ≤ h ∧ h ≤ 1764) :
    -(61655210*k) ≤ q*t+r*E+h ∧ q*t+r*E+h ≤ 61655210*k := by
  have ht0 : 0 ≤ t := by omega
  have a := Int.mul_le_mul_of_nonneg_right hq.1 ht0
  have b := Int.mul_le_mul_of_nonneg_right hq.2 ht0
  have c := Int.mul_le_mul_of_nonneg_right hr.1 hE.1
  have d := Int.mul_le_mul_of_nonneg_right hr.2 hE.1
  omega

theorem span_bound (k t E q r h : Int)
    (hk : 1 ≤ k) (ht : 30825218*k ≤ t)
    (hE : 0 ≤ E ∧ E ≤ 16*k)
    (hq : 830 ≤ q) (hr : -188 ≤ r)
    (hh : -1764 ≤ h) :
    25584926168*k ≤ q*t+r*E+h := by
  have ht0 : 0 ≤ t := by omega
  have a := Int.mul_le_mul_of_nonneg_right hq ht0
  have b := Int.mul_le_mul_of_nonneg_right hr hE.1
  omega

theorem compact_filler : (5796 * 40^3 - 510 : Nat) ≥ 39 * 6863060 := by decide

#print axioms initial_overlap
#print axioms overlap_step
#print axioms digit_bounds
#print axioms span_bound
#print axioms compact_filler
end Density400Agent3
