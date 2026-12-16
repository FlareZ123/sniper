import Std

namespace PaddedRenewal35

/-- At least one of the two adjacent binomial masses gives the claimed
    (r+1)/(r+2) lower ratio. P and Q are numerators with denominator D. -/
theorem mode_choice (r j P Q D : Nat) (hj : j ≤ r) (hp : P+Q=D) :
    (r+2)*Q ≥ (r+1-j)*D ∨ (r+2)*P ≥ (j+1)*D := by
  by_cases hq : (r+2)*Q ≥ (r+1-j)*D
  · exact Or.inl hq
  · apply Or.inr
    have hq' : (r+2)*Q < (r+1-j)*D := Nat.lt_of_not_ge hq
    have hsum : (r+1-j)+(j+1)=r+2 := by omega
    have h1 : (r+2)*Q + (r+2)*P = (r+2)*D := by
      rw [← Nat.mul_add, Nat.add_comm Q P, hp]
    have h2 : (r+1-j)*D + (j+1)*D = (r+2)*D := by
      rw [← Nat.add_mul,hsum]
    omega

/-- If the two skip certificates are both valid, their sum gives the
    minimum-half bound. D is the probability denominator. -/
theorem gap_half (D x hi hj c e : Nat) (hx : x ≤ D)
    (hi' : c ≤ hi) (hj' : c ≤ hj)
    (h1 : hi*(D-x) ≤ e*D) (h2 : hj*x ≤ e*D) : c*D ≤ 2*(e*D) := by
  have ha := Nat.mul_le_mul_right (D-x) hi'
  have hb := Nat.mul_le_mul_right x hj'
  have hs : c*(D-x)+c*x = c*D := by
    rw [← Nat.mul_add]; congr 1; omega
  omega

/-- Cross-multiplied uniform padding bound 31/32+21/L<=1. -/
theorem padding_constant (L : Nat) (hL : 672 ≤ L) :
    31*L + 32*21 ≤ 32*L := by omega

/-- A free node has weight <= the total residual; each later descendant
    can at most multiply that weight by 2^d. -/
theorem marker_capacity (r w d m : Nat) (hw : w ≤ r)
    (hm : 2^m ≤ w*2^d) : 2^m ≤ r*2^d :=
  Nat.le_trans hm (Nat.mul_le_mul_right _ hw)

/-- Exact cancellation of the omitted 3^-K tail after padding. -/
theorem residual_scale (K L : Nat) : 3^(K+L) = 3^K * 3^L := by
  rw [Nat.pow_add]

/-- Core-tail bound at p<=1/8: the two head hazard numerators
    3/8 and 7/16 are less than (7/8)^4. -/
theorem low_hazard_constants : 3*8^4 ≤ 8*7^4 ∧ 7*8^4 ≤ 16*7^4 := by decide

/-- The conservative uniform reward bound on the p<=1/8 branch. -/
theorem low_reward_constant : 49 ≤ 21*8 := by decide

#print axioms mode_choice
#print axioms gap_half
#print axioms padding_constant
#print axioms marker_capacity
#print axioms residual_scale
#print axioms low_hazard_constants
#print axioms low_reward_constant

end PaddedRenewal35
