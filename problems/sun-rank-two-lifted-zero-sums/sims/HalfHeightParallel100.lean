import Std
namespace HalfHeightParallel100

def negTwoCost (s : Int) : Int := (s+1)/2 + s%2

theorem determinant_box (h a b t : Int) (ha : 3 <= a) (hah : a <= h)
    (_hb : 1 <= b) (hba : b <= a-1) (ht : 1 <= t) (hta : t <= a-1) :
    2*h+1+b*t < a*(h+1) := by
  have H := Int.mul_neg_of_pos_of_neg (show 0 < a-2 by omega) (show a-1-h < 0 by omega)
  have H1 := Int.mul_le_mul_of_nonneg_right hba (show 0 <= t by omega)
  have H2 := Int.mul_le_mul_of_nonneg_left hta (show 0 <= a-1 by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.mul_one, Int.one_mul] at H H1 H2 ⊢
  omega

theorem doubled_representation (s h : Int) (hs : 0 <= s) (hsh : s <= 2*h)
    (_hh : 1 <= h) : 0 <= (s+1)/2 ∧ (s+1)/2 <= h ∧
    0 <= s%2 ∧ s%2 <= 1 ∧ 2*((s+1)/2)-s%2=s := by omega

theorem doubled_cost_le (s : Int) (_hs : 2 <= s) : negTwoCost s <= s := by
  unfold negTwoCost
  omega

theorem doubled_centered (s h : Int) (hh : 3 <= h) (hs : 0 <= s) (hsh : s <= h) :
    negTwoCost s <= h := by
  unfold negTwoCost
  omega

theorem doubled_wrap (s h : Int) (_hh : 3 <= h) (hs : 1 <= s) (_hsh : s <= h)
    (hnot : s ≠ 2) : negTwoCost (2*h+1-s) <= h := by
  unfold negTwoCost
  omega

theorem doubled_wrap_exception (h : Int) : negTwoCost (2*h-1)=h+1 := by
  unfold negTwoCost
  omega

theorem centered_cost_equality (s h : Int) (hh : 3 <= h) (hs : 1 <= s) (hsh : s <= h)
    (he : negTwoCost s = h) : h=3 ∧ s=3 := by
  unfold negTwoCost at he
  omega

theorem exception_two_copies (h : Int) (hh : 3 <= h) :
    negTwoCost (2*h-3)=h ∧ 2+negTwoCost (2*h-3)+2<=2*h+1 := by
  unfold negTwoCost
  omega

theorem axial_one_overshoot (p m t : Int) (hp : 7 <= p) (hm : 2 <= m) (ht : 2 <= t)
    (H : (m-1)*t <= p-1) : m+2<=p := by
  have H1 := Int.mul_le_mul_of_nonneg_left ht (show 0 <= m-1 by omega)
  simp only [Int.sub_mul, Int.one_mul] at H H1
  omega

theorem diagonal_one_overshoot (p m t : Int) (hp : 7 <= p) (hm : 2 <= m) (ht : 2 <= t)
    (H : (m-1)*(2*t-1) <= p-1) : m+4<=p := by
  have H1 := Int.mul_le_mul_of_nonneg_left (show 3<=2*t-1 by omega) (show 0<=m-1 by omega)
  omega

theorem combined_one_double (N h : Int) (hh : 3 <= h) (H : N<=10*h+4) : N<=12*h := by omega
theorem combined_two_double (N h : Int) (hh : 3 <= h) (H : N<=8*h+6) : N<=12*h := by omega

#print axioms determinant_box
#print axioms doubled_representation
#print axioms doubled_cost_le
#print axioms doubled_centered
#print axioms doubled_wrap
#print axioms doubled_wrap_exception
#print axioms centered_cost_equality
#print axioms exception_two_copies
#print axioms axial_one_overshoot
#print axioms diagonal_one_overshoot
#print axioms combined_one_double
#print axioms combined_two_double
end HalfHeightParallel100
