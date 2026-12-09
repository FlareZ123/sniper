import BHCCrossover109

/- The algebraic core of the sharp *uniform* deep-edge asymptotic.  The
   previous Chebyshev recurrence is reused.  The trigonometric variance
   inequality and analytic extrapolation are proved in the manuscript. -/
namespace BHCSharpJoint109
open Lean.Grind Std BHCCrossover109
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem outside_growth (z : R) (n : Nat) (hz : 1 ≤ z) :
    1+count n*count n*(z-1) ≤ T z n ∧
    count n+count n*(count n*count n-1)*(z-1)/3 ≤ U z n := by
  induction n with
  | zero => simp [T,U,cheb,count] <;> grind
  | succ n ih =>
    have hp := outside_positive z n hz
    have hc : (0:R) ≤ count n := count_nonneg n
    have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ z-1) (by grind : 0 ≤ T z n-1)
    have h2 := OrderedRing.mul_nonneg (by grind : 0 ≤ z-1) (by grind : 0 ≤ U z n-count n)
    have h3 := OrderedRing.mul_nonneg (by grind : 0 ≤ z+1) (by grind : 0 ≤ z-1)
    have h4 := OrderedRing.mul_nonneg (by grind : 0 ≤ z*z-1) (by grind : 0 ≤ U z n-count n)
    have h5 := OrderedRing.sq_nonneg (a := z-1)
    have h6 := OrderedRing.mul_nonneg hc h5
    rw [T_succ,U_succ]; simp [count]; grind

-- Algebraic normalized outside lower, sufficient for global SOS slack.
theorem normalized_growth (m u q : R) (hm : 2 ≤ m) (hu : 0 ≤ u)
    (h : m+m*(m*m-1)*(2*u)/3 ≤ m*q) : 1+m*m*u ≤ q*q := by
  have h0 := OrderedRing.mul_nonneg (by grind : 0 ≤ m-2) (by grind : 0 ≤ m+2)
  have h1 := OrderedRing.mul_nonneg hu (by grind : 0 ≤ m*m-4)
  have hq : 1+m*m*u/2 ≤ q := by
    apply Classical.byContradiction
    intro hn
    have ht := OrderedRing.mul_pos (by grind : 0 < m) (by grind : 0 < 1+m*m*u/2-q)
    have h2 := OrderedRing.mul_nonneg (by grind : 0 ≤ m) h1
    grind
  have h3 := OrderedRing.mul_nonneg (by grind : 0 ≤ m*m) hu
  have h4 := OrderedRing.mul_nonneg (by grind : 0 ≤ q-1) (by grind : 0 ≤ q-1)
  grind

-- Define the high-power localized approximant and a square contained in it.
def P (x q : R) : R := x-x*(1-x)^3*q^16
def a (x q m : R) : R := m*x*(1-x)*q/2

-- Elementary power monotonicity over an ordered field.
theorem mul_le_mul_nonneg (a b c d : R) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hab : a ≤ b) (hcd : c ≤ d) : a*c ≤ b*d := by
  have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ b-a) hc
  have h2 := OrderedRing.mul_nonneg (by grind : 0 ≤ b) (by grind : 0 ≤ d-c)
  grind

theorem power_nonneg (z : R) (n : Nat) (hz : 0 ≤ z) : 0 ≤ z^n := by
  induction n with
  | zero => grind
  | succ n ih => rw [Semiring.pow_succ]; exact OrderedRing.mul_nonneg ih hz

theorem power_mono (z w : R) (n : Nat) (hz : 0 ≤ z) (hzw : z ≤ w) : z^n ≤ w^n := by
  induction n with
  | zero => grind
  | succ n ih =>
    rw [Semiring.pow_succ,Semiring.pow_succ]
    exact mul_le_mul_nonneg _ _ _ _ (power_nonneg z n hz) hz ih hzw

theorem one_pow (n : Nat) : (1:R)^n = 1 := by
  induction n with
  | zero => grind
  | succ n ih => rw [Semiring.pow_succ, ih]; grind

theorem power_ge_base (z : R) (n : Nat) (hz : 1 ≤ z) : z ≤ z^(n+1) := by
  have h := power_mono (1:R) z n (by grind) hz
  rw [one_pow] at h
  have hp := OrderedRing.mul_nonneg (by grind : 0 ≤ z) (by grind : 0 ≤ z^n-1)
  rw [Semiring.pow_succ]
  grind

theorem inside_slack (x z m : R) (hx : 0 ≤ x) (hx1 : x ≤ 1) (hz : 0 ≤ z)
    (hz1 : z ≤ 1) (hvar : m*m*x*(1-x)*z/4 ≤ 1-z) :
    0 ≤ x*(1-(1-x)^3*z^8-m*m*x*(1-x)^2*z/4) := by
  have h7 := power_mono z (1:R) 7 hz hz1
  have h8 := OrderedRing.mul_nonneg hz (by grind : 0 ≤ 1-z^7)
  have hz8 : z^8 ≤ z := by grind
  have hpow := power_mono (1-x) (1:R) 3 (by grind) (by grind)
  have h1 := mul_le_mul_nonneg ((1-x)^3) 1 (z^8) z
    (power_nonneg _ _ (by grind)) (power_nonneg z 8 hz) (by grind) hz8
  have hm := OrderedRing.sq_nonneg (a := m)
  have h2 := OrderedRing.mul_nonneg (by grind : 0 ≤ m*m) hx
  have h3 := OrderedRing.mul_nonneg h2 (by grind : 0 ≤ 1-x)
  have h4 := OrderedRing.mul_nonneg h3 hz
  have h5 := OrderedRing.mul_nonneg h4 hx
  have h6 := OrderedRing.mul_nonneg hx (by grind : 0 ≤ 1-(1-x)^3*z^8-m*m*x*(1-x)^2*z/4)
  grind

theorem left_slack (u z m : R) (hu : 0 ≤ u) (hm : 1 ≤ m)
    (hz : 1+m*m*u ≤ z) :
    0 ≤ -u+u*(1+u)^3*z^8-m*m*u*u*(1+u)^2*z/4 := by
  have hm2 := OrderedRing.sq_nonneg (a := m)
  have hmu := OrderedRing.mul_nonneg (by grind : 0 ≤ m*m) hu
  have hz1 : 1 ≤ z := by grind
  have hz7 := power_ge_base z 6 hz1
  have h1 := OrderedRing.mul_nonneg hu (power_nonneg z 7 (by grind))
  have hq : 0 ≤ (1+u)*z^7-1-m*m*u/4 := by grind
  have h2 := OrderedRing.mul_nonneg (by grind : 0 ≤ 1+u) (by grind : 0 ≤ 1+u)
  have h3 := OrderedRing.mul_nonneg hu (by grind : 0 ≤ u+2)
  have h4 := OrderedRing.mul_nonneg h2 (by grind : 0 ≤ z-1)
  have h5 := OrderedRing.mul_nonneg h2 (by grind : 0 ≤ z)
  have h6 := OrderedRing.mul_nonneg h5 hq
  have h7 := OrderedRing.mul_nonneg hu (by grind : 0 ≤ (1+u)^3*z^8-1-m*m*u*(1+u)^2*z/4)
  grind

-- The right-hand side is the nontrivial exterior branch.  Split at m^3 u^2=1
-- to avoid fractional powers; the proof uses only integer powers and order.
theorem right_slack (u z m : R) (hu : 0 ≤ u) (hm : 1 ≤ m)
    (hz : 1+m*m*u ≤ z) :
    m*m*(1+u)*u*u*z/4 ≤ 1+u^3*z^8 := by
  have hm2 := OrderedRing.sq_nonneg (a := m)
  have hmu := OrderedRing.mul_nonneg (by grind : 0 ≤ m*m) hu
  have hz1 : 1 ≤ z := by grind
  have hp8 := power_nonneg z 8 (by grind)
  have hu3 := power_nonneg u 3 hu
  have hprod := OrderedRing.mul_nonneg hu3 hp8
  have hz7 := power_ge_base z 6 hz1
  by_cases hu1 : u ≤ 1
  · have hbase := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hmu hu) (by grind : 0 ≤ z)
    have hcomp := OrderedRing.mul_nonneg hbase (by grind : 0 ≤ 3-u)
    suffices h : m*m*u*u*z ≤ 1+u^3*z^8 by grind
    by_cases hsmall : m^3*u^2 ≤ 1
    · by_cases ha : m*m*u*u*z ≤ 1
      · grind
      · have ham := power_ge_base (m*m*u*u*z) 7 (by grind)
        have hM3 := power_nonneg m 3 (by grind)
        have hU2 := power_nonneg u 2 hu
        have hs0 := OrderedRing.mul_nonneg hM3 hU2
        have hs := power_mono (m^3*u^2) (1:R) 6 hs0 hsmall
        have hm16 := power_nonneg m 16 (by grind)
        have hm21 : (1:R) ≤ m^2 := by
          have hh := power_mono (1:R) m 2 (by grind) hm
          rw [one_pow] at hh
          exact hh
        have hm18 := mul_le_mul_nonneg (1:R) (m^2) (m^16) (m^16)
          (by grind) hm16 hm21 (by grind)
        have hu12 := power_nonneg u 12 hu
        have hu13 := mul_le_mul_nonneg u 1 (u^12) (u^12) hu hu12 hu1 (by grind)
        have hc := mul_le_mul_nonneg (m^16) (m^18) (u^13) (u^12)
          hm16 (power_nonneg u 13 hu) (by grind) (by grind)
        have hd := OrderedRing.mul_nonneg hu3 (by grind : 0 ≤ 1-m^16*u^13)
        have he := OrderedRing.mul_nonneg hp8 (by grind : 0 ≤ u^3-m^16*u^16)
        grind
    · have hlarge := power_mono (1:R) (m^3*u^2) 4 (by grind) (by grind)
      have hzmono := power_mono (m*m*u) z 7 hmu (by grind)
      have hmulg := OrderedRing.mul_nonneg hu (by grind : 0 ≤ z^7-m^14*u^7)
      have hmulg2 := OrderedRing.mul_nonneg (by grind : 0 ≤ m*m) (by grind : 0 ≤ m^12*u^8-1)
      have hUZ : m*m ≤ u*z^7 := by grind
      have hu2z := OrderedRing.mul_nonneg (power_nonneg u 2 hu) (by grind : 0 ≤ z)
      have hlast := OrderedRing.mul_nonneg hu2z (by grind : 0 ≤ u*z^7-m*m)
      grind
  · have hm2u := OrderedRing.mul_nonneg (by grind : 0 ≤ m*m) (by grind : 0 ≤ u-1)
    have hMZ : m*m ≤ z^7 := by grind
    have hprod2 := OrderedRing.mul_nonneg hu3 (by grind : 0 ≤ z)
    have hlast := OrderedRing.mul_nonneg hprod2 (by grind : 0 ≤ z^7-m*m)
    have hu2z := OrderedRing.mul_nonneg (power_nonneg u 2 hu) (by grind : 0 ≤ z)
    have hbase := OrderedRing.mul_nonneg (by grind : 0 ≤ m*m) hu2z
    have hcomp := OrderedRing.mul_nonneg hbase (by grind : 0 ≤ 3*u-1)
    grind

-- Exact split-square identity with abstract q, r, a, b and cross factor.
theorem split_identity (x y d e q r c A B : R)
    (hc : 2*A*B=c*x*(1-x)^3*q^16) :
    f x y d e = y*(P x q-A*A)
      + A*A*y*(1-(1-y)*r*r)
      + e*x*(1-x)*(1-(1-x)^2*q^16)
      + x*(1-x)^3*q^16*py y e c r + d*x*(1-x)
      + y*(1-y)*(r*(A+B))*(r*(A+B))
      + d*(1-x)^2 - y*(1-y)*r*r*B*B := by
  unfold f P py
  have h := congrArg (fun t : R => y*(1-y)*r*r*t) hc
  grind

theorem residual_split (x y d b q r : R) :
    d*(1-x)^2 - y*(1-y)*r*r*(b*(1-x)^2*q^15)^2 =
      (1-x)^2*(d*(1-(1-x)^2*q^30)+(1-x)^2*q^30*(d-b*b*y*(1-y)*r*r)) := by grind

theorem cross_factoring (x q c m : R) (hm : m ≠ 0) :
    2*a x q m*(c/m*(1-x)^2*q^15)=c*x*(1-x)^3*q^16 := by
  unfold a
  grind

theorem budget_nonnegative (d b s N : R) (hd : 0 ≤ d) (hN : 0 < N)
    (hs : 4*N*N*s ≤ 1) (h : b*b ≤ 4*N*N*d) : 0 ≤ d-b*b*s := by
  by_cases hn : s ≤ 0
  · have hb := OrderedRing.sq_nonneg (a := b)
    have hp := OrderedRing.mul_nonneg (by grind : 0 ≤ b*b) (by grind : 0 ≤ -s)
    grind
  · have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ s) (by grind : 0 ≤ 4*N*N*d-b*b)
    have h2 := OrderedRing.mul_nonneg hd (by grind : 0 ≤ 1-4*N*N*s)
    grind

#print axioms outside_growth
#print axioms normalized_growth
#print axioms inside_slack
#print axioms mul_le_mul_nonneg
#print axioms power_nonneg
#print axioms power_mono
#print axioms power_ge_base
#print axioms left_slack
#print axioms right_slack
#print axioms split_identity
#print axioms residual_split
#print axioms cross_factoring
#print axioms budget_nonnegative
end BHCSharpJoint109
