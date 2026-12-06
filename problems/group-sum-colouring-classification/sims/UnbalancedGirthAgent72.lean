import Std

/- Arithmetic cores for the weighted subdivision splice and high-girth capacity.
   Graph, covering, group and chromatic arguments are proved in prose. -/
namespace UnbalancedGirthAgent72

theorem weighted_splice (A B C D : Int) :
    (-3)*A*B + (C+A)*B + A*(D+B) = C*B + A*D - A*B := by
  rw [Int.mul_assoc (-3) A B, Int.add_mul, Int.mul_add]
  omega

theorem signed_splice (A B C D : Int) :
    C*(-B) + (-A)*D - (-A)*(-B) = -(C*B+A*D+A*B) := by
  simp [Int.mul_neg, Int.neg_mul, Int.neg_neg]
  omega

theorem splice_rounding (b0 b a A C AB CB : Int) :
    b0*((a-1)*(A+C)*AB+A*CB) =
      ((a-1)*b0+b)*((A+C)*AB) - (b*((A+C)*AB)-b0*A*CB) := by
  grind

theorem residual_positive (b b0 L P : Int)
    (hb : b0 <= b) (hb0 : 0 < b0) (hL : 0 <= L) (hp : P < L) :
    0 < b*L-b0*P := by
  have h1 := Int.mul_le_mul_of_nonneg_right hb hL
  have h2 := Int.mul_lt_mul_of_pos_left hp hb0
  omega

theorem residual_ratio_bound (b v e : Int)
    (hv : v <= 2*b+1) (he : e=v+b) : 2*e < 6*(b+1) := by omega

theorem residual_capacity (R b x : Nat) (hx : 2*b <= R*x) :
    2*(x+b) <= (R+2)*x := by
  rw [Nat.add_mul, Nat.mul_add]
  omega

theorem aligned_capacity (R j q j0 x0 : Nat)
    (hj : j=q*j0) (hx : R*x0=2*j0) : R*(q*x0)=2*j := by
  rw [hj, ← Nat.mul_assoc, Nat.mul_comm R q, Nat.mul_assoc, hx,
    ← Nat.mul_assoc, Nat.mul_comm q 2, Nat.mul_assoc]

theorem excess_bound (j q x0 x : Int)
    (h : q*x0 < x+q) : j+2*(q*x0) < j+2*x+2*q := by omega

theorem valuation_constant (p H c t : Int) (hp : p ∣ H) (hc : ¬ p ∣ c) :
    ¬ p ∣ c+H*t := by
  intro h
  have ht : p ∣ H*t := Int.dvd_mul_of_dvd_left hp
  have hs : p ∣ (c+H*t)-H*t := Int.dvd_sub h ht
  exact hc (by simpa using hs)

theorem valuation_difference (p J L M : Int) (hp : p ∣ J) (hm : ¬ p ∣ M) :
    ¬ p ∣ J*L-M := by
  intro h
  have hJL : p ∣ J*L := Int.dvd_mul_of_dvd_left hp
  have hs : p ∣ J*L-(J*L-M) := Int.dvd_sub hJL h
  have hEq : J*L-(J*L-M)=M := by omega
  rw [hEq] at hs
  exact hm hs

#print axioms weighted_splice
#print axioms signed_splice
#print axioms splice_rounding
#print axioms residual_positive
#print axioms residual_ratio_bound
#print axioms residual_capacity
#print axioms aligned_capacity
#print axioms excess_bound
#print axioms valuation_constant
#print axioms valuation_difference
end UnbalancedGirthAgent72
