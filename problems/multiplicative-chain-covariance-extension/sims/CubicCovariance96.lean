import Std

/-!
Scalar kernel targets for the real degree-three homogeneous covariance
criterion. These statements quantify over arbitrary commutative rings, and
the inequalities over arbitrary linearly ordered commutative rings. They
are polynomial identities and global pointwise inequalities, not tests of
sample arithmetic. The analytic moment/Toeplitz bridge, matrix elimination,
and exact Python decision procedure are separate mathematical obligations.
-/

namespace CubicCovariance96

set_option maxRecDepth 100000
set_option maxHeartbeats 0

variable {R : Type} [Lean.Grind.CommRing R]
attribute [local instance] Lean.Grind.Ring.intCast

def h (t : R) : R := t * (1 - t)
def P (u v t : R) : R := h t - u^2 * (1-t) - v^2*t
def Q (w z t : R) : R := h t - w^2 * (1-t) - z^2*t
def C (u v w z t : R) : R := u*w*(1-t) + v*z*t
def L (w t : R) : R := 2*w^2*(1-t) - h t
def U (z t : R) : R := h t - 2*z^2*t
def delta (u v w z : R) : R := u*z-v*w

def JL (u v w z t : R) : R :=
  ((u+w)^2-(v+z)^2-4*w^2)*t^2 +
  ((delta u v w z)^2-(u+w)^2+4*w^2*(1+w^2-u*w+v*z))*t +
  4*w^3*(u-w)

def JU (u v w z t : R) : R :=
  ((v-z)^2-(u-w)^2-4*z^2)*t^2 +
  (2*(u-w)^2-(v-z)^2-(delta u v w z)^2+
    4*z^2*(1-z^2-v*z+u*w))*t +
  (delta u v w z)^2-(u-w)^2-4*u*w*z^2

theorem interval_width (w z t : R) :
    U z t - L w t = 2 * Q w z t := by
  simp only [U, L, Q, h]
  grind

theorem lower_quadratic_factor (u v w z t : R) :
    P u v t * Q w z t - (L w t - C u v w z t)^2 =
      (1-t) * JL u v w z t := by
  simp only [P, Q, L, C, h, JL, delta]
  grind

theorem upper_quadratic_factor (u v w z t : R) :
    P u v t * Q w z t - (C u v w z t - U z t)^2 =
      t * JU u v w z t := by
  simp only [P, Q, C, U, h, JU, delta]
  grind

def chebyshev3 (t : R) : R := 4*t^3-3*t

theorem palindromic_boundary_factor (u w : R) :
    (u*w-(2*w^2-1))^2-(1-u^2)*(1-w^2) =
      (u-w)*(u-chebyshev3 w) := by
  simp only [chebyshev3]
  grind

theorem antipalindromic_boundary_factor (v z : R) :
    (v*z-(1-2*z^2))^2-(1-v^2)*(1-z^2) =
      (v+z)*(v+chebyshev3 z) := by
  simp only [chebyshev3]
  grind

theorem cubic_tangent_factor (s t : R) :
    chebyshev3 s - chebyshev3 t - (12*t^2-3)*(s-t) =
      4*(s-t)^2*(s+2*t) := by
  simp only [chebyshev3]
  grind

theorem cubic_lower_flat_factor (s : R) :
    chebyshev3 s + 1 = (s+1)*(2*s-1)^2 := by
  simp only [chebyshev3]
  grind

theorem cubic_upper_flat_factor (s : R) :
    1 - chebyshev3 s = (1-s)*(2*s+1)^2 := by
  simp only [chebyshev3]
  grind

section Ordered

variable [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R]

theorem cubic_tangent_minorant (s t : R)
    (hs : -(1 : R) ≤ s) (ht : (1 : R) ≤ 2*t) :
    chebyshev3 t + (12*t^2-3)*(s-t) ≤ chebyshev3 s := by
  have hl : 0 ≤ s+2*t := by grind
  have h4 : 0 ≤ (4 : R) := by grind
  have hsquare : 0 ≤ (s-t)^2 := Lean.Grind.OrderedRing.sq_nonneg (a := s-t)
  have hp := Lean.Grind.OrderedRing.mul_nonneg
    (Lean.Grind.OrderedRing.mul_nonneg h4 hsquare) hl
  have he := cubic_tangent_factor s t
  grind

theorem cubic_unit_interval_bounds (s : R)
    (hlo : -(1 : R) ≤ s) (hhi : s ≤ (1 : R)) :
    -(1 : R) ≤ chebyshev3 s ∧ chebyshev3 s ≤ (1 : R) := by
  have hleft : 0 ≤ s+1 := by grind
  have hright : 0 ≤ 1-s := by grind
  have hsquareL : 0 ≤ (2*s-1)^2 := Lean.Grind.OrderedRing.sq_nonneg (a := 2*s-1)
  have hsquareU : 0 ≤ (2*s+1)^2 := Lean.Grind.OrderedRing.sq_nonneg (a := 2*s+1)
  have hpL := Lean.Grind.OrderedRing.mul_nonneg hleft hsquareL
  have hpU := Lean.Grind.OrderedRing.mul_nonneg hright hsquareU
  have heL := cubic_lower_flat_factor s
  have heU := cubic_upper_flat_factor s
  grind

end Ordered

end CubicCovariance96
