import Std

/-! Algebraic certificate for a quadrature-free corner contraction bound.
The real-analytic integration and fixed point argument are in the companion manuscript.
The polynomial part is universal over a linearly ordered commutative ring, rather
than an assertion at finitely many rational samples. -/
namespace ReuleauxDecay
open Lean.Grind Std

variable {R : Type} [CommRing R] [LE R] [LT R] [IsPartialOrder R]
  [LawfulOrderLT R] [OrderedRing R]

private theorem pow_nn (x : R) (hx : 0 ≤ x) (n : Nat) : 0 ≤ x^n := by
  induction n with
  | zero => rw [Semiring.pow_zero]; exact OrderedRing.zero_le_one
  | succ n ih => rw [Semiring.pow_succ]; exact OrderedRing.mul_nonneg ih hx

private theorem add_nn {x y : R} (hx : 0 ≤ x) (hy : 0 ≤ y) : 0 ≤ x+y := by
  have h := OrderedAdd.add_le_right x hy
  rw [Semiring.add_zero] at h
  exact Std.IsPreorder.le_trans _ _ _ hx h

private theorem term_nn (c x y : R) (hc : 0 ≤ c) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (i j : Nat) : 0 ≤ c*x^i*y^j :=
  OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hc (pow_nn x hx i)) (pow_nn y hy j)

/-- Integer-scaled polynomial majorant: P = 1+u+u^2, Q = 8-12u+3u^2+2u^3.
    P^3 Q^2 <= 64 for the entire closed unit interval. -/
theorem majorant (u : R) (hu : 0 ≤ u) (hu1 : u ≤ 1) :
    (1+u+u^2)^3 * (8-12*u+3*u^2+2*u^3)^2 ≤ (64 : R) := by
  have hv : 0 ≤ 1-u := OrderedAdd.sub_nonneg_iff.mpr hu1
  let v := 1-u
  have hv' : 0 ≤ v := hv
  have id : (64 : R) - (1+u+u^2)^3*(8-12*u+3*u^2+2*u^3)^2 =
      u^3 * (168*v^9+1479*u*v^8+5745*u^2*v^7+12749*u^3*v^6+
        17550*u^4*v^5+15282*u^5*v^4+8302*u^6*v^3+2739*u^7*v^2+
        525*u^8*v+37*u^9) := by
    dsimp [v]
    grind
  have h0 := term_nn (168 : R) u v (by grind) hu hv' 0 9
  have h1 := term_nn (1479 : R) u v (by grind) hu hv' 1 8
  have h2 := term_nn (5745 : R) u v (by grind) hu hv' 2 7
  have h3 := term_nn (12749 : R) u v (by grind) hu hv' 3 6
  have h4 := term_nn (17550 : R) u v (by grind) hu hv' 4 5
  have h5 := term_nn (15282 : R) u v (by grind) hu hv' 5 4
  have h6 := term_nn (8302 : R) u v (by grind) hu hv' 6 3
  have h7 := term_nn (2739 : R) u v (by grind) hu hv' 7 2
  have h8 := term_nn (525 : R) u v (by grind) hu hv' 8 1
  have h9 := term_nn (37 : R) u v (by grind) hu hv' 9 0
  simp only [Semiring.pow_zero, Semiring.pow_one, Semiring.mul_one] at h0 h1 h8 h9
  have hb : 0 ≤ (168*v^9+1479*u*v^8+5745*u^2*v^7+12749*u^3*v^6+
        17550*u^4*v^5+15282*u^5*v^4+8302*u^6*v^3+2739*u^7*v^2+
        525*u^8*v+37*u^9) := by
    exact add_nn (add_nn (add_nn (add_nn (add_nn (add_nn (add_nn (add_nn (add_nn (h0) h1) h2) h3) h4) h5) h6) h7) h8) h9
  have hh := OrderedRing.mul_nonneg (pow_nn u hu 3) hb
  rw [← id] at hh
  exact OrderedAdd.sub_nonneg_iff.mp hh

/-- The nonnegative lower bound Q >= 1 on [0,1]. -/
theorem numerator_pos (u : R) (hu : 0 ≤ u) (hu1 : u ≤ 1) :
    (1 : R) ≤ 8-12*u+3*u^2+2*u^3 := by
  have hv : 0 ≤ 1-u := OrderedAdd.sub_nonneg_iff.mpr hu1
  have hp : (0 : R) ≤ 7+2*u := add_nn (by grind) (OrderedRing.mul_nonneg (by grind) hu)
  have h := OrderedRing.mul_nonneg (pow_nn (1-u) hv 2) hp
  have id : (8-12*u+3*u^2+2*u^3) - 1 = (1-u)^2*(7+2*u) := by grind
  rw [← id] at h
  exact OrderedAdd.sub_nonneg_iff.mp h

-- All constants below are exact rationals, not floating quadrature.
def Aupper (b : Rat) : Rat := (3/2)/(1-b)-(3/8)/(2-b)-(1/4)/(3-b)
def c : Rat := 3/8
def beta : Rat := 1/10
def Dupper : Rat := 1/9

theorem contraction : c*(Dupper + beta/(c-beta)*Aupper beta +
    2*Aupper (beta-c) + c/(c-beta)*Dupper) = (29142139387/29479297848 : Rat) := by unfold c beta Dupper Aupper; decide +kernel

theorem strict_contraction : c*(Dupper + beta/(c-beta)*Aupper beta +
    2*Aupper (beta-c) + c/(c-beta)*Dupper) < 1 := by unfold c beta Dupper Aupper; decide +kernel

#print axioms majorant
#print axioms numerator_pos
#print axioms strict_contraction
end ReuleauxDecay
