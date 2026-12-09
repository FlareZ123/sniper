import Std

set_option maxHeartbeats 1000000

-- Rational scalar core of the analytic weighted Chebyshev proof.
-- The Chebyshev identities, derivative bounds, and integrations are analytic.
theorem tail_deficit (n c r e w : Rat) :
    (2*(n+1)*(1-c) + 2*(c+r)*e - (1-r*r)*w) - (n*(1-r*r)*(1-c)) =
    2*(n+1)*(1-c) + 2*(c+r)*e - (1-r*r)*(w+n*(1-c)) := by
  grind

theorem bad_side_rewrite (r d w e : Rat) :
    (1-r*r)*w - 2*(d-r)*e =
    (2*(1-d)-(1-r)*(1-r))*w - 2*(d-r)*(e-w) := by
  grind

theorem right_side_scalar (d r : Rat) (hd : d <= 1) (hr : 0 <= r) :
    2*(d-r) <= (1+d)*(1-r) := by
  have h : 0 <= (1+r)*(1-d) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem endpoint_amgm_scalar (n r s : Rat) (hn : 0 <= n) (hr0 : 0 <= r)
    (hr1 : r <= 1) (hs : 2*s >= r*(1+r)) :
    4*((n+1)*(1+r)+2*s) >= (n+2)*(1+r)^3 := by
  have h0 : 0 <= 3*n+2+(n+2)*r := by
    have := Rat.mul_nonneg (show 0 <= n+2 by grind) hr0
    grind
  have h1 := Rat.mul_nonneg (show 0 <= 1-r by grind) h0
  have h2 := Rat.mul_nonneg (show 0 <= 1+r by grind) h1
  grind

theorem sqrt_scalar (s : Rat) (hs0 : 0 <= s) (hs1 : s <= 1) :
    2*s >= s*s*(1+s*s) := by
  have h0 := Rat.mul_nonneg hs0 (show 0 <= 1-s by grind)
  have h1 := Rat.mul_nonneg h0 (show 0 <= s*s+s+2 by
    have := Rat.mul_nonneg hs0 hs0
    grind)
  grind

theorem absorption_scalar (n d : Rat) (hn : 2 <= n) (hd : 0 <= d) :
    n*(n+2)*(n/2-1)*(1+d) >= n*(n*n-4)/3 := by
  have h0 := Rat.mul_nonneg (show 0 <= n by grind) (show 0 <= n+2 by grind)
  have h1 := Rat.mul_nonneg h0 (show 0 <= n-2 by grind)
  have h2 := Rat.mul_nonneg h1 (show 0 <= 1+3*d by grind)
  grind

theorem density_identity (n r : Rat) :
    n*(1-r*r)-(n-1)*r*r*(1-r) = (1-r)*(n*(1+r)-(n-1)*r*r) := by
  grind

theorem density_small (n r : Rat) (hn : 0 <= n) (hr0 : 0 <= r) (hr1 : r <= 1/16) :
    n*(1-r*r)-(n-1)*r*r*(1-r) >= n/2 := by
  have hr2 := Rat.mul_nonneg hr0 (show 0 <= 1/16-r by grind)
  have hr3 := Rat.mul_nonneg (show 0 <= 1/16-r by grind) (show 0 <= 1/16 by grind)
  have h : 0 <= 1/2-2*r*r := by grind
  have h1 := Rat.mul_nonneg hn h
  have h2 := Rat.mul_nonneg hr0 hr0
  have h3 := Rat.mul_nonneg h2 (show 0 <= 1-r by grind)
  have h4 := Rat.mul_nonneg hn (show 0 <= r*r*r by exact Rat.mul_nonneg h2 hr0)
  grind

theorem normalized_lower_bound (n : Rat) (hn : 3 <= n) :
    16*n*(n-2) >= 3*(n+1)^2 := by
  have := Rat.mul_nonneg (show 0 <= n-3 by grind) (show 0 <= 13*n+1 by grind)
  grind

theorem moment_split (n k a b : Rat) :
    2*n*(n-k)*a-(n-1)*(n-k-1)*b =
      (n-k)*(2*n*a-(n-1)*b)+(n-1)*b := by
  grind

#print axioms tail_deficit
#print axioms bad_side_rewrite
#print axioms right_side_scalar
#print axioms endpoint_amgm_scalar
#print axioms sqrt_scalar
#print axioms absorption_scalar
#print axioms density_identity
#print axioms density_small
#print axioms normalized_lower_bound
#print axioms moment_split
