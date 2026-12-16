import Std

/-! Exact rational scalar core for the weighted supporting-cut capsule theorem.
The manuscript proves the real Euclidean/measure statements separately.  No
`native_decide`, `sorry`, mathlib dependency or analytic axioms are used. -/
namespace SupportingCapsule8
set_option maxHeartbeats 2000000

-- A horizontal section of every ball in the swept capsule contains a
-- transverse ball of squared radius R*t/4.
theorem capsule_section (R t z lam b2 : Rat)
    (hR : 0 < R) (ht : 0 < t) (htR : t <= R)
    (hz0 : 0 <= z) (hz : z <= t/4)
    (hl : 1/2 <= lam) (hl1 : lam <= 1)
    (hb : b2 <= R*t/4) :
    (R+z-lam*t)^2+b2 <= R^2 := by
  have hlt : t/2 <= lam*t := by
    have := Rat.mul_le_mul_of_nonneg_right hl (Rat.le_of_lt ht)
    grind
  have hut : lam*t <= t := by
    have := Rat.mul_le_mul_of_nonneg_right hl1 (Rat.le_of_lt ht)
    grind
  let u := lam*t-z
  have hu0 : 0 <= u := by dsimp [u]; grind
  have huR : u <= R := by dsimp [u]; grind
  have hut4 : t/4 <= u := by dsimp [u]; grind
  have hu2 : u*u <= R*u := Rat.mul_le_mul_of_nonneg_right huR hu0
  have hRu : R*(t/4) <= R*u := Rat.mul_le_mul_of_nonneg_left hut4 (Rat.le_of_lt hR)
  have hx : (R-u)^2+b2 <= R^2 := by grind
  dsimp [u] at hx
  grind

-- Cleared-denominator squared-radius inequality (divide by 2R>0).
theorem ball_distance (R z w2 e : Rat) (hR : 0 < R)
    (hz : 0 <= z) (hw : 0 <= w2) (he : 0 <= e)
    (h : (R+e)^2 = (R+z)^2+w2) :
    2*R*e <= 2*R*z+w2 := by
  by_cases hlt : e <= z
  · have hm := Rat.mul_le_mul_of_nonneg_left hlt (show 0 <= 2*R by grind)
    grind
  · have hze : z <= e := by grind
    have h1 := Rat.mul_le_mul_of_nonneg_right hze hz
    have h2 := Rat.mul_le_mul_of_nonneg_left hze he
    have hs : z*z <= e*e := Rat.le_trans h1 h2
    have hident : 2*R*e+e*e = 2*R*z+z*z+w2 := by grind
    grind

-- The distance to the offset body is controlled by the SQUARE of the
-- tangential extent, not the full Euclidean residual length.
-- Multiplication by R gives this equivalent form with no division.
theorem quadratic_distance_guard (R z r D W e : Rat)
    (_hR : 0 < R) (hr : 0 < r) (hD : 0 <= D)
    (hW : 0 <= W) (hW1 : W <= D+r)
    (hz : R*z <= r^2)
    (he : 2*R*e <= 2*R*z+W^2) :
    R*e <= 2*(D+r)^2 := by
  have hd : 0 <= D+r := by grind
  have hw2 : W*W <= (D+r)*(D+r) := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hW1 hW
    have h2 := Rat.mul_le_mul_of_nonneg_left hW1 hd
    exact Rat.le_trans h1 h2
  have hr2 : r*r <= (D+r)*(D+r) := by
    have h1 := Rat.mul_le_mul_of_nonneg_right (show r <= D+r by grind) (Rat.le_of_lt hr)
    have h2 := Rat.mul_le_mul_of_nonneg_left (show r <= D+r by grind) hd
    exact Rat.le_trans h1 h2
  have hsq := Rat.mul_nonneg hd hd
  grind

-- A swept section has both its ordinary ball term and its transverse
-- length term. The reciprocal distance weight cancels the latter length.
theorem cancellation (c V w D r S : Rat)
    (hc : 0 <= c) (hw : 0 <= w)
    (hV : c*(D+r) <= V) (hweight : S <= w*(D+r)) :
    c*S <= w*V := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hweight hc
  have h2 := Rat.mul_le_mul_of_nonneg_left hV hw
  grind

-- Integer exponent form of the convex tangent inequality, all q.
theorem tangent_step_aux (u v U V c : Rat)
    (hu : v <= u) (hv : 0 <= v) (hV : 0 <= V) (hc : 0 <= c)
    (h : c*V*(u-v) <= U*u-V*v) :
    (c+1)*(V*v)*(u-v) <= (U*u)*u-(V*v)*v := by
  have hu0 := Rat.le_trans hv hu
  have h0 := Rat.mul_le_mul_of_nonneg_left h hu0
  have h1 := Rat.mul_le_mul_of_nonneg_right hu
    (Rat.mul_nonneg (Rat.mul_nonneg hc hV) (show 0 <= u-v by grind))
  grind

theorem pow_tangent (u v : Rat) (hv : 0 <= v) (hu : v <= u) (n : Nat) :
    (n+1 : Nat) * (v^n) * (u-v) <= u^(n+1)-v^(n+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ u n, Rat.pow_succ v n] at ih
    have h := tangent_step_aux u v (u^n) (v^n) (n+1 : Nat) hu hv
      (Rat.pow_nonneg hv) (show 0 <= ((n+1 : Nat) : Rat) by grind) ih
    simp only [Rat.pow_succ]
    have hc : ((n+1+1 : Nat) : Rat) = ((n+1 : Nat) : Rat)+1 := by grind
    rw [hc]
    exact h

-- Weighted Abel step in inverse square-root coordinates (q=n+1).
theorem abel_power_aux (u v U V c : Rat)
    (h : (c+1)*V*(u-v) <= U*u-V*v) :
    c*(U*u-V*v) <= (c+1)*u*(U-V) := by grind

theorem abel_power_step (u v : Rat) (hv : 0 <= v) (hu : v <= u) (n : Nat) :
    (n : Rat)*(u^(n+1)-v^(n+1)) <=
      (n+1 : Nat)*u*(u^n-v^n) := by
  have h := pow_tangent u v hv hu n
  rw [Rat.pow_succ u n, Rat.pow_succ v n] at h
  rw [Rat.pow_succ u n, Rat.pow_succ v n]
  have hc : ((n+1 : Nat) : Rat) = (n : Rat)+1 := by grind
  rw [hc] at h ⊢
  exact abel_power_aux u v (u^n) (v^n) (n : Rat) h

def sumN (f : Nat -> Rat) : Nat -> Rat
  | 0 => 0
  | n+1 => sumN f n + f n

-- Finite Abel identity, no monotonicity premise hidden.
theorem abel_identity (F w : Nat -> Rat) (k : Nat) :
    sumN (fun i => (F i-F (i+1))*w i) (k+1) =
      F 0*w 0 + sumN (fun i => F (i+1)*(w (i+1)-w i)) k - F (k+1)*w k := by
  induction k with
  | zero => simp [sumN]; grind
  | succ k ih =>
    change sumN (fun i => (F i-F (i+1))*w i) (k+1) +
      (F (k+1)-F (k+2))*w (k+1) = _
    rw [ih]
    simp [sumN]
    grind

-- Packing lower construction: earlier unit directions separated by rho
-- have cross support at most old radius when rho^2=2*delta/new radius.
theorem layer_support (R delta dot rho2 : Rat)
    (hR : 0 < R) (hd : 0 < delta)
    (hsep : dot <= 1-rho2/2)
    (h : rho2*(R+delta) = 2*delta) :
    (R+delta)*dot <= R := by
  have hpos : 0 <= R+delta := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hsep hpos
  grind

-- Conversely the covering net gives the old-radius ball in the new hull.
theorem layer_cover (R delta dot rho2 : Rat)
    (hR : 0 < R) (hd : 0 < delta)
    (hsep : 1-rho2/2 <= dot)
    (h : rho2*(R+delta) = 2*delta) :
    R <= (R+delta)*dot := by
  have hpos : 0 <= R+delta := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hsep hpos
  grind

-- Exact farthest norm realization: if the projected residual and Euclidean
-- residual have the bounds in the manuscript, max-norm cost is at most t.
theorem max_norm_upper (t D eps proj eucl : Rat)
    (_hD : 0 < D) (_ht : 0 < t) (heps : eps*D = t)
    (he0 : 0 <= eps) (hp : proj <= t) (he : eucl <= D) :
    max proj (eps*eucl) <= t := by
  have h := Rat.mul_le_mul_of_nonneg_left he he0
  grind

theorem max_norm_exact (t D eps eucl : Rat)
    (hD : 0 < D) (ht : 0 < t) (heps : eps*D = t)
    (he0 : 0 <= eps) (he : eucl <= D) :
    max t (eps*eucl) = t := by
  have h := max_norm_upper t D eps t eucl hD ht heps he0 (Rat.le_refl) he
  grind

#print axioms capsule_section
#print axioms ball_distance
#print axioms quadratic_distance_guard
#print axioms cancellation
#print axioms pow_tangent
#print axioms abel_power_step
#print axioms abel_identity
#print axioms layer_support
#print axioms layer_cover
#print axioms max_norm_upper
#print axioms max_norm_exact
end SupportingCapsule8
