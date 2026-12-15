import Std
namespace Both400Agent3

theorem initial_overlap (L : Int) (hL : 6863060 ≤ L) :
    61693438 ≤ 9*(L+1) := by omega

theorem overlap_step (k L : Int) (hk : 1 ≤ k)
    (hL : 25584887940*k ≤ 9*L) :
    61693438*(400*k) ≤ 9*(L+1) := by omega

theorem digit_bound (k t E q r h : Int)
    (hk : 1 ≤ k) (ht : 30825218*k ≤ t ∧ t ≤ 30825219*k)
    (hE : 0 ≤ E ∧ E ≤ 17*k)
    (hq : -2 ≤ q ∧ q ≤ 2) (hr : -2000 ≤ r ∧ r ≤ 2000)
    (hh : -9000 ≤ h ∧ h ≤ 9000) :
    -(61693438*k) ≤ q*t+r*E+h ∧ q*t+r*E+h ≤ 61693438*k := by
  have ht0 : 0 ≤ t := by omega
  have a := Int.mul_le_mul_of_nonneg_right hq.1 ht0
  have b := Int.mul_le_mul_of_nonneg_right hq.2 ht0
  have c := Int.mul_le_mul_of_nonneg_right hr.1 hE.1
  have d := Int.mul_le_mul_of_nonneg_right hr.2 hE.1
  omega

theorem span_bound (k t E q r h : Int)
    (hk : 1 ≤ k) (ht : 30825218*k ≤ t)
    (hE : 0 ≤ E ∧ E ≤ 17*k)
    (hq : 830 ≤ q) (hr : -2000 ≤ r) (hh : -9000 ≤ h) :
    25584887940*k ≤ q*t+r*E+h := by
  have ht0 : 0 ≤ t := by omega
  have a := Int.mul_le_mul_of_nonneg_right hq ht0
  have b := Int.mul_le_mul_of_nonneg_right hr hE.1
  omega

theorem separation_scalar (k h m e f : Int) (hk : 0 ≤ k*h)
    (hm : 19*30825218*(k*h) ≤ 399*m)
    (he : -(17*41*(k*h)) ≤ e)
    (hf : -(9*41*41*(k*h)) ≤ f) :
    1000000*(k*h) ≤ m+e+f := by omega

#print axioms initial_overlap
#print axioms overlap_step
#print axioms digit_bound
#print axioms span_bound
#print axioms separation_scalar
end Both400Agent3
