import Std
namespace MiddleMixedPureTwo22

-- A strict ratio in one summand and weak ratios in all the others
-- persist under positive weighted summation.
theorem strict_weight_add (L A B C D : Nat)
    (h1 : (L-1)*B < A) (h2 : (L-1)*D <= C) :
    (L-1)*(B+D) < A+C := by
  rw [Nat.mul_add]
  omega

theorem strict_weight_mul (L A B w : Nat)
    (h : (L-1)*B < A) (hw : 0 < w) :
    (L-1)*(B*w) < A*w := by
  rw [← Nat.mul_assoc]
  exact Nat.mul_lt_mul_of_pos_right h hw

theorem domination_scalar (A B M Z : Int)
    (hA : M*B < A) (hZ : Z <= M*B) : -A+Z < 0 := by omega

theorem root_ratio (L q : Nat) (hq : q <= 2*L) (hL : 2 <= L) :
    q/2-1 <= L-1 ∧ 1 <= L-1 := by omega

-- For n=24, C(22,11)=705432. The exact character orders of
-- C2 x C4 x C3 give this sufficient strict positivity estimate.
theorem positivity24 :
    (12:Nat)*(3*2^12+2*2^8+4*2^6+6*2^4+8*2^2) < 705432 := by decide
theorem positivity32 : (32:Nat)*31*16 < 2^14 := by decide

theorem growth_factors (n : Nat) (hn : 32 <= n) :
    16*(n+2) <= 17*n ∧ 15*(n+1) <= 16*(n-1) := by omega
theorem growth_constant : (17:Nat)^2*16 < 2*16^2*15 := by decide

#print axioms strict_weight_add
#print axioms strict_weight_mul
#print axioms domination_scalar
#print axioms root_ratio
#print axioms positivity24
#print axioms positivity32
#print axioms growth_factors
#print axioms growth_constant
end MiddleMixedPureTwo22
