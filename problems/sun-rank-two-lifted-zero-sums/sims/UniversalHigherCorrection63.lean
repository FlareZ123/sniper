import Std
/-! Arithmetic and jet-budget checks for the mixed-matroid packing theorem.
The evaluation-rank geometry, matroid union and group algebra are analytic. -/
namespace UniversalHigherCorrection63
theorem pool_nonneg (p k : Int) (hk : k >= 2) (hp : p >= 7*k-7) :
    0 <= 2*k-2 ∧ 0 <= 3*k-3 ∧ 0 <= p-6*k+5 := by omega
theorem budgets (p k : Int) :
    (2*k-2)+(3*k-3)+(p-6*k+5)=p-k ∧
    3*(2*k-2)+2*((3*k-3)+(p-6*k+5))=2*p-2 ∧
    2*(3*k-3)+(p-6*k+5)=p-1 ∧
    6*(2*k-2)+5*(3*k-3)+4*(p-6*k+5)=4*p+3*k-7 := by omega
theorem low_rank_margin (p k j : Int) (hk : k >= 2) (hp : p >= 7*k-7)
    (hj0 : 0 <= j) (hj3 : j <= 3) :
    6*p-3-2*k-j*(p-1) >= 4*p+3*k-7-j*(p-k) := by
  have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
  rcases hj with h|h|h|h <;> subst j <;> omega
theorem j4_l4 (p k : Int) (hk : k >= 2) (hp : p >= 7*k-7) :
    6*p-3-2*k-4*(p-1) >= 2*(2*k-2)+(3*k-3) := by omega
theorem j4_l5 (p k : Int) (hp : p >= 7*k-7) :
    6*p-3-2*k-5*(p-1) >= (2*k-2)+(3*k-3) := by omega
theorem j4_l6 (p k b : Int) (h : 5*k+b <= p+5) :
    6*p-3-2*k-(5*p-5+b) >= 3*k-3 := by omega
theorem j5_l5 (p k : Int) (hk : k >= 2) (hp : p >= 7*k-7) :
    6*p-3-2*k-5*(p-1) >= 2*k-2 := by omega
theorem conic_dominates (p b : Int) (hp : p >= 7) (hb : b >= 1) :
    5*p-5+b >= 4*p ∧ 5*p-5+b >= 5*p-4 := by omega
theorem two_for_p7 (p : Nat) (hp : p >= 7) :
    p >= 7*2-7 ∧ 5*2+(p-1)/3 <= p+5 := by omega
theorem three_for_p17 (p : Nat) (hp : p >= 17) :
    p >= 7*3-7 ∧ 5*3+(p-1)/3 <= p+5 := by omega
theorem contains_old_range (p k b : Int) (hk : k >= 3) (hb : b >= 0)
    (h : 6*k+b <= p+6) (hb2 : 3*b >= p-3) :
    p >= 7*k-7 ∧ 5*k+b <= p+5 := by omega
#print axioms pool_nonneg
#print axioms budgets
#print axioms low_rank_margin
#print axioms j4_l4
#print axioms j4_l5
#print axioms j4_l6
#print axioms j5_l5
#print axioms conic_dominates
#print axioms two_for_p7
#print axioms three_for_p17
#print axioms contains_old_range
end UniversalHigherCorrection63
