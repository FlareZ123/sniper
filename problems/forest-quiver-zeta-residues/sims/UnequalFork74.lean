import Std

namespace UnequalFork74

-- All variables are integral masses or integer normalized valuations.
-- For extension fields the written proof uses rational u=M/f; the
-- following comparisons also hold after clearing its denominator.
theorem extension_double_separation (M s b1 b2 u : Int)
    (hM : M > 2*s) (hu : 2*u <= M) (hb1 : b1 > 0) (hb2 : b2 > 0) :
    M-2*s+b1+b2 > u-s := by omega

theorem extension_tie_budget (M s b u D : Int)
    (hs : s > 0) (hM : 2*u <= M) (hb : b < s) (hD : D > 2*s)
    (ht : D = u-s) : M-b-u > s ∧ M-2*s > u := by omega

theorem prime_unequal_gaps (s B b : Int) (hs : B < s)
    (hB : b < B) (hb : b > 0) : 0 < B-b ∧ B-b < B ∧ B < s := by omega

theorem prime_unequal_lower_double (M s B b : Int)
    (hB : B > 0) (hb : b > 0) :
    (M-s-B)-(M-2*s+B+b) < s := by omega

theorem prime_unequal_high_double (M s B b : Int)
    (hs : s > 0) (hM : M > 2*s) (hB : B > 0) (hb : b > 0) :
    2*M-2*s+B+b > (M-s-B)+B := by omega

theorem identical_n3_gap (M a b : Int) :
    (M-2*a)-(M-a-b) = b-a := by omega

theorem opposite_tie (a b d M : Int) (ha : a>0) (hb : b>0)
    (hd : d>0) (hM : M>2*d+3*a+2*b) :
    let A:=d+a+b
    let s:=a+b
    let h:=a+d
    A+a = s+h ∧ d-A = -s ∧ M-A > h+s := by omega

theorem opposite_long_path (M a b d U c : Int)
    (ha : a>0) (hb : b>0) (hc : c>0)
    (hM : M=2*d+3*a+2*b+c+U) :
    (M-d-U)+(M-d)+(a+b)>M := by omega

theorem opposite_prefix_exponent (M a b d U c : Int)
    (hM : M=2*d+3*a+2*b+c+U) :
    M-(d+a+b)=(a+d)+(a+b)+c+U := by omega

theorem balanced_small_fork_residual (M a d : Int) :
    M-(d+2*a)+(a+d)=M-a ∧ M-(d+2*a)+2*a=M-d := by omega

theorem equal_total_extension_tie (a1 a2 b1 b2 s e M f : Int)
    (h1 : a1+b1=s) (h2 : a2+b2=s) (he : e=s-a1-a2)
    (hM : M>2*s) (hf : M=f*e) (ha1 : a1>0) (ha2 : a2>0) (hE : e>0) :
    b1=e+a2 ∧ b2=e+a1 ∧ f>2 := by
  have hfe : f*e > 2*e := by omega
  have hf2 : 2 < f := by
    by_cases h : 2 < f
    · exact h
    · have H : f*e <= 2*e := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
      omega
  omega

-- Three distinct marked monomial degrees cannot be covered by two degrees.
theorem three_not_two (u v w x y : Int) (huv : u≠v) (huw : u≠w) (hvw : v≠w) :
    ¬ ((u=x ∨ u=y) ∧ (v=x ∨ v=y) ∧ (w=x ∨ w=y)) := by omega

#print axioms extension_double_separation
#print axioms extension_tie_budget
#print axioms prime_unequal_gaps
#print axioms prime_unequal_lower_double
#print axioms prime_unequal_high_double
#print axioms identical_n3_gap
#print axioms opposite_tie
#print axioms opposite_long_path
#print axioms opposite_prefix_exponent
#print axioms balanced_small_fork_residual
#print axioms equal_total_extension_tie
#print axioms three_not_two
end UnequalFork74
