import Std

namespace EqualitySupport

theorem residual_lt_excess (k r p d : Nat)
    (hr : 0 < r) (hcount : 2 * (p*k+r) <= (p+d)*k) : p < d := by
  by_cases h : p < d
  · exact h
  · have hd : d <= p := by omega
    have hm := Nat.mul_le_mul_right k hd
    rw [Nat.add_mul] at hcount
    omega

theorem small_excess_cases (k r p d : Nat)
    (hr : 0 < r) (hp : 0 < p) (hd : d <= 3)
    (hcount : 2 * (p*k+r) <= (p+d)*k) :
    (d = 2 /\ p = 1) \/ (d = 3 /\ (p = 1 \/ p = 2)) := by
  have h := residual_lt_excess k r p d hr hcount
  omega

theorem three_types (k r : Nat) (h : 3*k = 2*(k+r)) : k = 2*r := by
  omega

theorem four_types (k r e : Nat) (hr : r < k) (he : e <= 4)
    (hne : Not (e = 3)) (h : (2+e)*r = 2*k) :
    3*r = 2*k \/ 2*r = k \/ 3*r = k := by
  have cases : e = 0 \/ e = 1 \/ e = 2 \/ e = 4 := by omega
  rcases cases with h0 | h1 | h2 | h4
  all_goals subst e
  all_goals simp at h
  all_goals omega

theorem five_types_bound (k r : Nat) (hr : r <= k)
    (h : 2*k <= 3*(k-r)) : 3*r <= k := by omega

theorem five_types_mixed (k r : Nat) (hr : 0 < r) (hsmall : 3*r < k)
    (h : 3*(k-r)=2*k \/ 3*(k-r)=3*k \/ 3*(k-r)=4*k) : False := by
  omega

theorem five_types_quarter (k r : Nat) (hr : r <= k)
    (h : 3*(k-r)=2*k+r) : k = 4*r := by omega

theorem quarter_pattern_counts (r : Nat) :
    r+3*r+r+2*r+2*r = 9*r /\
    r+3*r = 4*r /\ r+r+2*r = 4*r /\ 3*r+r = 4*r /\
    2*r+2*r = 4*r := by omega

end EqualitySupport
#print axioms EqualitySupport.residual_lt_excess
#print axioms EqualitySupport.small_excess_cases
#print axioms EqualitySupport.three_types
#print axioms EqualitySupport.four_types
#print axioms EqualitySupport.five_types_bound
#print axioms EqualitySupport.five_types_mixed
#print axioms EqualitySupport.five_types_quarter
#print axioms EqualitySupport.quarter_pattern_counts
