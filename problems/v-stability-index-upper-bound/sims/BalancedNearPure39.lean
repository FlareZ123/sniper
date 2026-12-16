import Std

namespace BalancedNearPure39

/-- The signed predecessor has exactly one positive wrap and one source underflow. -/
theorem one_wrap (u w : Int) (hu : u ≤ 1) (hw : 1 ≤ w)
    (h : 0 ≤ u-w) : u=1 ∧ w=1 := by omega

/-- All quantities are normalized by a common positive scale M. -/
theorem low_hit_one (M I J A B delta eta : Int)
    (hI : I ≤ M) (hgap : 3*B+A+delta+3*eta < 2*M)
    (hit : M+A-I+3*J=2*M-delta)
    (other : M+B+3*I-J+eta ≥ 4*M) : False := by omega

theorem low_hit_two (M I J A B delta eta : Int)
    (hI : 0 ≤ I) (hJ : J ≤ M) (hgap : 3*B+10*(A+delta)+3*eta < 6*M)
    (hit : M+A-I+3*J=4*M-delta)
    (other : M+B+3*I-J+eta ≥ 2*M) : False := by omega

/-- The high shared hit forces its second base digit into the final slot band. -/
theorem high_hit_tail (M I J A B delta eta : Int)
    (hit : A-I+3*J=2*M-delta)
    (other : B+3*I-J+eta ≥ 2*M) :
    8*(M-J) ≤ 3*A+B+3*delta+eta := by omega

/-- Exact cap increase across an intermediate grid point. -/
theorem forbidden_middle (d a b ga gb : Int)
    (ha : a ≥ d) (hb : b ≥ d)
    (hga : ga*d ≤ a ∧ a < (ga+1)*d)
    (hgb : gb*d ≤ b ∧ b < (gb+1)*d)
    (hd : 0 < d) (hG : 1+ga+gb ≤ 2) : False := by
  have g1 : 1 ≤ ga := by
    by_cases h : 1 ≤ ga
    · exact h
    · have h' : ga+1 ≤ 1 := by omega
      have p := Int.mul_le_mul_of_nonneg_right h' (Int.le_of_lt hd)
      simp at p
      omega
  have g2 : 1 ≤ gb := by
    by_cases h : 1 ≤ gb
    · exact h
    · have h' : gb+1 ≤ 1 := by omega
      have p := Int.mul_le_mul_of_nonneg_right h' (Int.le_of_lt hd)
      simp at p
      omega
  omega

/-- Defect lower bound after the two shared hit positions are consecutive. -/
theorem defect_lower (A B H K L delta5 delta6 : Int)
    (hd5 : delta5 ≤ 4*L+1) (hd6 : delta6 ≤ 4*K+1)
    (sum : A+B=H-delta5-delta6) :
    4*K+4*L-3+A+B ≥ H-5 := by omega

#print axioms one_wrap
#print axioms low_hit_one
#print axioms low_hit_two
#print axioms high_hit_tail
#print axioms forbidden_middle
#print axioms defect_lower

end BalancedNearPure39
