import Std
open Lean.Grind
namespace TwoPatchCritical105
set_option linter.unusedSectionVars false

section Algebra
variable {R : Type} [CommRing R]

-- Monodromy of [[x1,z1],[0,y1]] then [[y2,0],[z2,x2]].
theorem monodromy_char (l x1 y1 z1 x2 y2 z2 : R) :
    (l-x1*y2)*(l-(x2*y1+z1*z2))-(y2*z1)*(x1*z2) =
      (l-x1*y2)*(l-x2*y1)-l*z1*z2 := by grind

-- The exact endpoint sign factorization, not a heuristic eigenvalue test.
theorem determinant_factor (p d z l : R)
    (h : (l-p)*(l-d)-l*z=0) :
    (1-p)*(1-d)-z=(1-l)*(1-(p+d+z-l)) := by grind

-- c1=m-r1-s2, c2=m-r2-s1; delta1=m+r1-s1, delta2=m+r2-s2.
theorem exponent_cancellation (m r1 r2 s1 s2 : R) :
    (m+r1-s1)+(m+r2-s2) =
    (m-r1-s2)+(m-r2-s1)+2*(r1+r2) := by grind

theorem squared_sum_difference (m S U : R) :
    (2*m+S-U)^2-(2*m-S-U)^2=4*S*(2*m-U) := by grind

-- Unequal migrations m1,m2: the threshold sign depends on S(M-U).
theorem general_exponent_cancellation (m1 m2 r1 r2 s1 s2 : R) :
    (m1+r1-s1)+(m2+r2-s2) =
    (m2-r1-s2)+(m1-r2-s1)+2*(r1+r2) := by grind

theorem general_squared_sum_difference (M S U : R) :
    (M+S-U)^2-(M-S-U)^2=4*S*(M-U) := by grind

-- The quadratic coefficient in the large migration expansion.
theorem rate_square_difference (r1 r2 s1 s2 : R) :
    (r1-s1)^2+(r2-s2)^2-(r1+s2)^2-(r2+s1)^2 =
    -2*(r1+r2)*(s1+s2) := by grind
theorem fig_quadratic_numerator (u : R) :
    100-5*(49-4*u^2)=20*u^2-145 := by grind

theorem product_difference (a b : R) : (a+b)^2-(a-b)^2=4*a*b := by grind

-- The two source examples, in doubled rate units (to avoid division).
theorem fig4_parameters (M : R) :
    M-1-(-3)=M+2 ∧ M-1-(-2)=M+1 ∧
    M+1-(-2)=M+3 ∧ M+1-(-3)=M+4 := by grind

theorem fig5_parameters (M : R) :
    M-(-1)-3=M-2 ∧ M-(-1)-2=M-1 ∧
    M+(-1)-2=M-3 ∧ M+(-1)-3=M-4 := by grind
end Algebra

section Order
open Std
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Algebraic Perron bridge: l is the root strictly exceeding both diagonals.
-- Existence and this strict inequality follow analytically for positive 2x2 matrices.
theorem perron_sign (p d z l : R) (hp : p < 1)
    (hl : d+z < l) (h : (l-p)*(l-d)-l*z=0) :
    (1 < l ↔ (1-p)*(1-d)<z) ∧
    (l = 1 ↔ (1-p)*(1-d)=z) ∧
    (l < 1 ↔ z<(1-p)*(1-d)) := by
  have hf := determinant_factor p d z l h
  have hpos : 0 < 1-(p+d+z-l) := by grind
  have hn : 0 ≤ 1-(p+d+z-l) := by grind
  constructor
  · constructor
    · intro h1
      have hm := OrderedRing.mul_lt_mul_of_pos_right (show 1-l<0 by grind) hpos
      grind
    · intro h1
      by_cases hh : 1<l
      · exact hh
      · have hm := OrderedRing.mul_nonneg (show 0≤1-l by grind) hn
        grind
  · constructor
    · constructor
      · intro h1; grind
      · intro h1
        by_cases he : l=1
        · exact he
        · by_cases hh : l<1
          · have hm := OrderedRing.mul_pos (show 0<1-l by grind) hpos
            grind
          · have hm := OrderedRing.mul_lt_mul_of_pos_right (show 1-l<0 by grind) hpos
            grind
    · constructor
      · intro h1
        have hm := OrderedRing.mul_pos (show 0<1-l by grind) hpos
        grind
      · intro h1
        by_cases hh : l<1
        · exact hh
        · have hm := OrderedRing.mul_le_mul_of_nonneg_right (show 1-l≤0 by grind) hn
          grind

theorem fig_quadratic_positive (u : R) (hu : 3<u) :
    0<20*u^2-145 := by
  have h := OrderedRing.mul_pos (show 0<u-3 by grind) (show 0<u+3 by grind)
  grind

-- Coefficient polynomial h_n(x,y)=sum_{j=0}^{n-1} x^j y^(n-1-j).
-- Set h_0=0. This recursion is precisely the divided difference of X^n.
def H (x y : R) : Nat → R
  | 0 => 0
  | n+1 => y*H x y n + x^n

theorem H_divided_difference (x y : R) (n : Nat) :
    (x-y)*H x y n=x^n-y^n := by
  induction n with
  | zero => simp [H, Semiring.pow_zero, Semiring.mul_zero] <;> grind
  | succ n ih =>
    simp [H, Semiring.pow_succ]
    grind

theorem power_nonnegative (x : R) (hx : 0≤x) (n : Nat) : 0≤x^n := by
  induction n with
  | zero => simp [Semiring.pow_zero] <;> grind
  | succ n ih =>
    rw [Semiring.pow_succ]
    exact OrderedRing.mul_nonneg ih hx

theorem H_nonnegative (x y : R) (hx : 0≤x) (hy : 0≤y) (n : Nat) : 0≤H x y n := by
  induction n with
  | zero => simp [H] <;> grind
  | succ n ih =>
    simp only [H]
    have hp := power_nonnegative x hx n
    have hm := OrderedRing.mul_nonneg hy ih
    grind

-- Compare x^n H(z,y,n) to z^n H(x,y,n). No division, no positivity of H needed.
theorem power_H_order (x z y : R) (hz : 0≤z) (hxz : z≤x) (hy : 0≤y) (n : Nat) :
    0≤x^n*H z y n-z^n*H x y n := by
  induction n with
  | zero => simp [H, Semiring.pow_zero] <;> grind
  | succ n ih =>
    have hx : 0≤x := by grind
    have hdiff : 0≤x-z := by grind
    have hpz := power_nonnegative z hz n
    have hpx := power_nonnegative x hx n
    have hh := H_nonnegative x y hx hy n
    have ha := OrderedRing.mul_nonneg hx ih
    have hb := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hdiff hpz) hh
    have hc := OrderedRing.mul_nonneg hy (show 0≤x*(x^n*H z y n-z^n*H x y n)+(x-z)*z^n*H x y n by grind)
    have hd := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hdiff hpx) hpz
    simp only [H, Semiring.pow_succ]
    grind

-- The same cross-product inequality for any exponent k>=n.
theorem power_H_order_ge (x z y : R) (hz : 0≤z) (hxz : z≤x) (hy : 0≤y)
    (n j : Nat) : 0≤x^(n+j)*H z y n-z^(n+j)*H x y n := by
  have hx : 0≤x := by grind
  have hdiff : 0≤x-z := by grind
  have hh := H_nonnegative x y hx hy n
  induction j with
  | zero => simpa using power_H_order x z y hz hxz hy n
  | succ j ih =>
    have hpz := power_nonnegative z hz (n+j)
    have ha := OrderedRing.mul_nonneg hx ih
    have hb := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hdiff hpz) hh
    rw [Nat.add_succ, Semiring.pow_succ, Semiring.pow_succ]
    grind

-- All coefficient pairs, not just consecutive ones, have the right sign.
-- This is the cross-product monotonicity needed for the entire power series.
theorem H_pair_order (x z y : R) (hz : 0≤z) (hxz : z≤x) (hy : 0≤y)
    (n j : Nat) : 0≤H x y (n+j)*H z y n-H z y (n+j)*H x y n := by
  induction j with
  | zero => simp  <;> grind
  | succ j ih =>
    have ha := OrderedRing.mul_nonneg hy ih
    have hb := power_H_order_ge x z y hz hxz hy n j
    rw [Nat.add_succ]
    simp only [H]
    grind

-- The first pair is strictly positive even if one of x,z,y vanishes.
theorem H_first_strict (x z y : R) (h : z<x) :
    0<H x y 2*H z y 1-H z y 2*H x y 1 := by
  simp [H]
  grind
end Order

-- Exact rational endpoint data, source units (not doubled).
theorem fig4_endpoint_data :
    (1/2:Rat)+(1/2)=1 ∧ (1/2:Rat)-(-1)=3/2 ∧
    (1/2:Rat)-(-3/2)=2 ∧ (3/2:Rat)*2=3 ∧
    (1:Rat)-((-1)+(-3/2))=7/2 := by grind

theorem fig5_endpoint_data :
    ((1:Rat)+(3/2))/2=5/4 ∧ (5/4:Rat)+1/2-3/2=1/4 ∧
    (5/4:Rat)+1/2-1=3/4 ∧ (5/4:Rat)^2/((1/4)*(3/4))=25/3 ∧
    (2:Rat)/(5/4)+1/(1/4)+1/(3/4)=104/15 ∧
    ((-1:Rat)-(5/2))/(-1)=7/2 := by grind

theorem fig3_endpoint_data :
    ((1/2:Rat)+(1/2))/2=1/2 ∧ (1/2:Rat)+1-1/2=1 ∧
    (1/2:Rat)+3/2-1/2=3/2 ∧ (1:Rat)*(3/2)/(1/2)^2=6 ∧
    (2:Rat)/(1/2)+1/1+1/(3/2)=17/3 := by grind

#print axioms monodromy_char
#print axioms determinant_factor
#print axioms exponent_cancellation
#print axioms squared_sum_difference
#print axioms general_exponent_cancellation
#print axioms general_squared_sum_difference
#print axioms rate_square_difference
#print axioms fig_quadratic_numerator
#print axioms fig_quadratic_positive
#print axioms product_difference
#print axioms fig4_parameters
#print axioms fig5_parameters
#print axioms perron_sign
#print axioms H_divided_difference
#print axioms power_nonnegative
#print axioms H_nonnegative
#print axioms power_H_order
#print axioms power_H_order_ge
#print axioms H_pair_order
#print axioms H_first_strict
#print axioms fig4_endpoint_data
#print axioms fig5_endpoint_data
#print axioms fig3_endpoint_data
end TwoPatchCritical105
