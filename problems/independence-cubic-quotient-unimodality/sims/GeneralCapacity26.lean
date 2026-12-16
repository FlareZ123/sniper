import Std

namespace GeneralCapacity26

-- The interpolation weights from S_t(y)^2 sum to t.
theorem shift_pair_count (t a : Nat) (ha : a < t) :
    a + 1 + (t - 1 - a) = t := by omega

-- A positive finite macro margin gives a linear micro margin.
theorem convex_margin (a b u v d : Nat) (hu : d <= u) (hv : d <= v) :
    (a+b)*d <= a*u+b*v := by
  rw [Nat.add_mul]
  exact Nat.add_le_add (Nat.mul_le_mul_left a hu) (Nat.mul_le_mul_left b hv)

theorem interpolated_margin (t a u v d : Nat) (ha : a < t)
    (hu : d <= u) (hv : d <= v) :
    t*d <= (a+1)*u+(t-1-a)*v := by
  have h := convex_margin (a+1) (t-1-a) u v d hu hv
  rw [shift_pair_count t a ha] at h
  exact h

-- Integer errors bounded independently of t cannot destroy a large margin.
theorem error_margin (ideal actual err : Int)
    (hgap : err < ideal) (herror : ideal-err <= actual) : 0 < actual := by omega

-- Low-block reservoir: the ideal excess is at most b*S <= t*S.
theorem first_block_deficit (a b E K S t : Int)
    (ha : 0 <= a) (_hb : 0 <= b) (hEK : E <= K)
    (hS : 0 <= S) (hbt : b <= t) :
    a*E+b*S-a*K <= t*S := by
  have h1 := Int.mul_le_mul_of_nonneg_left hEK ha
  have h2 := Int.mul_le_mul_of_nonneg_right hbt hS
  omega

theorem reservoir_suffices (actual capacity f Z tS err : Int)
    (hdef : actual-capacity <= tS+err) (hres : tS+err <= f*Z) :
    actual <= capacity+f*Z := by omega

-- The chunk/large-step count in the renewal lemma has exponent theta-1.
-- All exponents are multiplied by r, where theta=1/r.
theorem renewal_exponent_balance (M r : Int) :
    2*M*r-M*(r+1)+(M+1)*(1-r) = 1-r := by
  simp only [Int.mul_add, Int.add_mul, Int.mul_sub, Int.mul_one, Int.one_mul, Int.mul_assoc]
  omega

-- rho-R=alpha*z*X*R, so the truncated tail is no larger than alpha*K.
-- Express 0<alpha<1 as alpha=num/den, with positive integral scaling.
theorem fractional_capacity_slack (num den K T : Int)
    (hn : 0 < num) (hnd : num < den) (hT : 0 < T)
    (h : den*T <= num*K) : T < K := by
  by_cases hTK : T < K
  · exact hTK
  · have h1 := Int.mul_le_mul_of_nonneg_left (show K <= T by omega) (show 0 <= num by omega)
    have h2 := Int.mul_lt_mul_of_pos_right hnd hT
    omega

-- Exact correction coefficient is E=T-D.
theorem correction_identity (D E T : Int) (h : E=T-D) : D+E-T=0 := by omega

-- At h=1 the edge-count identity and connectivity imply the sharp upper
-- bound on alpha, here written with both sides multiplied by 2.
theorem connected_h1_upper (s k e : Int)
    (hedge : 2*e=s*(s+1)) (hconn : k+s-1<=e) :
    2*k <= s*(s-1)+2 := by
  simp only [Int.mul_add, Int.mul_sub, Int.mul_one] at hedge ⊢
  omega

-- The cover-only join turns a linear gadget into a strict-negative cubic.
theorem join_strict_negative (u v d : Int) (h : 2*u+4 <= v*d) :
    3+2*u-v*d <= -1 := by omega

#print axioms shift_pair_count
#print axioms convex_margin
#print axioms interpolated_margin
#print axioms error_margin
#print axioms first_block_deficit
#print axioms reservoir_suffices
#print axioms renewal_exponent_balance
#print axioms fractional_capacity_slack
#print axioms correction_identity
#print axioms connected_h1_upper
#print axioms join_strict_negative

end GeneralCapacity26
