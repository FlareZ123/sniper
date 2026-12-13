import Std
open Lean.Grind

namespace MultiBiasSymmetry108

-- A quadratic form invariant under flipping one coordinate has no mixed
-- coefficient involving that coordinate.
theorem sign_flip_kills_cross (a b c : Real)
    (h : forall x y : Real,
      a*x*x + 2*b*x*y + c*y*y = a*(-x)*(-x) + 2*b*(-x)*y + c*y*y) :
    b = 0 := by
  have h11 := h 1 1
  grind

-- Exact two-reservoir Cauchy identity. The right side is a square, so the
-- left side is nonnegative. This is the numerator form of
-- (u^2/r1 + v^2/r2) >= (|u|+|v|)^2/(r1+r2).
theorem allocation_identity (r1 r2 u v : Real) :
    (u*u*r2 + v*v*r1)*(r1+r2) -
      (abs u + abs v)*(abs u + abs v)*r1*r2 =
      (abs u*r2 - abs v*r1)*(abs u*r2 - abs v*r1) := by
  grind

theorem allocation_numerator_nonnegative (r1 r2 u v : Real) :
    (u*u*r2 + v*v*r1)*(r1+r2) >=
      (abs u + abs v)*(abs u + abs v)*r1*r2 := by
  have h := allocation_identity r1 r2 u v
  have hs : 0 <= (abs u*r2 - abs v*r1)*(abs u*r2 - abs v*r1) := by
    exact mul_self_nonneg _
  linarith

-- The shared L1-square reserve dominates the sum of the independent
-- one-coordinate reserves, for nonnegative gamma.
theorem shared_reserve_dominates (alpha gamma x y : Real)
    (hg : 0 <= gamma) :
    alpha*(x*x+y*y) + gamma*(abs x+abs y)*(abs x+abs y) >=
      (alpha+gamma)*(x*x+y*y) := by
  have hxy : 0 <= abs x*abs y := mul_nonneg (abs_nonneg x) (abs_nonneg y)
  have hs : (abs x+abs y)*(abs x+abs y) >= x*x+y*y := by
    have hx : abs x*abs x = x*x := abs_mul_abs_self x
    have hy : abs y*abs y = y*y := abs_mul_abs_self y
    nlinarith [hx,hy,hxy]
  nlinarith

-- For any finite list of real fluxes, the shared L1-square reserve dominates
-- the sum of the independent squared reserves.
theorem sum_abs_nonnegative : forall xs : List Real, 0 <= (xs.map abs).sum := by
  intro xs
  induction xs with
  | nil => simp
  | cons x xs ih =>
      simp only [List.map, List.sum_cons]
      exact add_nonneg (abs_nonneg x) ih

theorem sum_abs_sq_dominates : forall xs : List Real,
    (xs.map abs).sum * (xs.map abs).sum >=
      (xs.map (fun x => x*x)).sum := by
  intro xs
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hs := sum_abs_nonnegative xs
      have hx : abs x * abs x = x*x := abs_mul_abs_self x
      simp only [List.map, List.sum_cons]
      nlinarith [abs_nonneg x, hs, ih, hx]

end MultiBiasSymmetry108
