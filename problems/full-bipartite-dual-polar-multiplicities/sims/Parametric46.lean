import Std
namespace Parametric46

def den (e u : Nat) : Nat := 1 + (e+1)*(u+1)
def num (e u B a c : Nat) : Nat := e*(u+1)*(B+a)+2*B+u*(B+c)

theorem local_cross_identity (e u h B a c : Nat) :
    num e (u+h) B a c * den e u =
      num e u B a c * den e (u+h) + h*(e*a+(e+2)*c) := by
  simp only [num,den]
  grind

theorem local_cross_monotone (e u h B a c : Nat) :
    num e u B a c * den e (u+h) ≤ num e (u+h) B a c * den e u := by
  rw [local_cross_identity]
  omega

theorem local_cross_strict (e u h B a c : Nat) (hh : 0 < h)
    (he : 0 < e) (hac : 0 < a ∨ 0 < c) :
    num e u B a c * den e (u+h) < num e (u+h) B a c * den e u := by
  rw [local_cross_identity]
  have hp : 0 < e*a+(e+2)*c := by
    rcases hac with ha | hc
    · have := Nat.mul_pos he ha
      omega
    · have := Nat.mul_pos (show 0 < e+2 by omega) hc
      omega
  have := Nat.mul_pos hh hp
  omega

-- For a>=0, u>=a, 0<=b<=1, v>=0, the upper derivative bound follows from
-- a^2 b(1-v) <= u^2. The following is its nonnegative cross-multiplied core:
theorem derivative_upper_core (a u b c : Nat) (ha : a ≤ u) (hb : b ≤ c) :
    a*a*b ≤ u*u*c := by
  exact Nat.mul_le_mul (Nat.mul_le_mul ha ha) hb

-- Exact counterexample: at q=10, E=2 and E=21/10,
-- P(|Z|>=1) is 8/21 and 131/341, respectively;
-- E|Z| is 26/63 and 141/341, respectively.
theorem continuous_E_tail_counterexample : 8*341 < 131*21 := by decide
theorem continuous_E_convex_counterexample : 26*341 < 141*63 := by decide

-- The rank-two continuous-E derivative at E=2, with q=1+s,
-- equals (q-1)^2 after clearing the positive denominator.
theorem rank_two_derivative_at_two (s : Nat) :
    2*2*(s+1)^2 + (s+2)^2 = 2^2*(s+1)*(s+2) + s^2 := by
  grind

-- Exact monotonicity of the rank-two tail under the integral E -> E+1 step.
theorem rank_two_discrete_step (e q : Nat) (hq : 1 ≤ q) :
    ((e+1)*q+e+2)*(e+3+1)*((e+3)*q+1) >
      ((e+2)*q+e+3)*(e+2+1)*((e+2)*q+1) := by
  have h : ((e+1)*q+e+2)*(e+3+1)*((e+3)*q+1) + 1 =
    ((e+2)*q+e+3)*(e+2+1)*((e+2)*q+1) +
      (e*e+3*e)*q*q+(e*e+5*e+4)*q := by grind
  have h2 := Nat.mul_le_mul_left (e*e+5*e+4) hq
  simp at h2
  omega

-- Gaussian denominator comparison when the exponents move one step apart.
-- q=1+w, q^(r-1)=1+A, q^s=1+A+H.
theorem gaussian_denominator_difference (w A H : Nat) :
    ((w+1)*A+w)*(A+H) = A*((w+1)*(A+H)+w) + w*H := by
  grind

theorem gaussian_denominator_strict (w A H : Nat) (hw : 0 < w) (hH : 0 < H) :
    A*((w+1)*(A+H)+w) < ((w+1)*A+w)*(A+H) := by
  rw [gaussian_denominator_difference]
  have := Nat.mul_pos hw hH
  omega

-- A single symmetrized two-row contribution to composition of TP2 kernels.
theorem tp2_pair_product (x y u v : Nat) :
    (x+u)*(y+v)+x*y = (x+u)*y+x*(y+v)+u*v := by
  grind

#print axioms gaussian_denominator_difference
#print axioms gaussian_denominator_strict
#print axioms tp2_pair_product
#print axioms local_cross_identity
#print axioms local_cross_monotone
#print axioms local_cross_strict
#print axioms derivative_upper_core
#print axioms continuous_E_tail_counterexample
#print axioms continuous_E_convex_counterexample
#print axioms rank_two_derivative_at_two
#print axioms rank_two_discrete_step
end Parametric46
