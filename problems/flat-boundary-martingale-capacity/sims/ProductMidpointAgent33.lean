import Std

namespace ProductMidpointAgent33

/-- The factorization behind the strict triangle condition for two
endpoint radii u,v and midpoint radius r. -/
theorem triangle_factor (u v r : Rat) :
    ((u+v)*(u+v)-4*r*r)*(4*r*r-(u-v)*(u-v)) =
      8*r*r*(u*u+v*v)-16*r*r*r*r-(u*u-v*v)*(u*u-v*v) := by grind

/-- A perturbation of fixed squared length and fixed inner product
with the midpoint realizes two prescribed, possibly unequal radii. -/
theorem endpoint_norms (r u v a rho h d b L2 D : Rat)
    (hr : r*r = a*a + rho*rho)
    (hL : 2*L2 = u*u+v*v-2*r*r)
    (hD : 4*D = u*u-v*v)
    (hd : a*h+rho*d = D)
    (hb : h*h+d*d+b*b = L2) :
    (a+h)*(a+h)+(rho+d)*(rho+d)+b*b = u*u ∧
    (a-h)*(a-h)+(rho-d)*(rho-d)+b*b = v*v := by
  constructor <;> grind

/-- Complete the square in the odd-block axial coordinate. Multiplying
by r^2 removes divisions and allows the formula over rationals. -/
theorem axial_completion (r a rho h d D L2 : Rat)
    (hr : r*r = a*a+rho*rho)
    (hd : rho*d = D-a*h) :
    r*r*rho*rho*(L2-h*h-d*d) =
      rho*rho*(r*r*L2-D*D)-(r*r*h-D*a)*(r*r*h-D*a) := by
  have hd2 : rho*rho*d*d = (D-a*h)*(D-a*h) := by grind
  grind

/-- Integer-power strict superadditivity, proved without real analysis.
Used for F_|2r-1|(s)>s^d in the ball-fold construction. -/
theorem pow_superadd (a b : Nat) (n : Nat) (hn : 1 <= n) :
    a^n+b^n <= (a+b)^n := by
  induction n with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero => simp
    | succ m =>
      have hi := ih (by omega)
      calc
        a^(m+1+1)+b^(m+1+1) = a^(m+1)*a+b^(m+1)*b := by simp only [Nat.pow_succ]
        _ <= (a^(m+1)+b^(m+1))*(a+b) := by
          rw [Nat.add_mul]
          exact Nat.add_le_add (Nat.mul_le_mul_left _ (by omega)) (Nat.mul_le_mul_left _ (by omega))
        _ <= (a+b)^(m+1)*(a+b) := Nat.mul_le_mul_right _ hi
        _ = (a+b)^(m+1+1) := (Nat.pow_succ _ _).symm

/-- For nonzero a,b and exponent >=2 there is strictness. -/
theorem pow_superadd_strict (a b n : Nat) (ha : 0 < a) (hb : 0 < b) (hn : 2 <= n) :
    a^n+b^n < (a+b)^n := by
  cases n with
  | zero => omega
  | succ m =>
    have hm : 1 <= m := by omega
    have hi := pow_superadd a b m hm
    rw [Nat.pow_succ, Nat.pow_succ, Nat.pow_succ]
    have hpa : 0 < a^m := Nat.pow_pos ha
    have ha' : a < a+b := by omega
    have h1 : a^m*a < a^m*(a+b) := Nat.mul_lt_mul_of_pos_left ha' hpa
    have h2 : b^m*b <= b^m*(a+b) := Nat.mul_le_mul_left _ (by omega)
    have h := Nat.mul_le_mul_right (a+b) hi
    rw [Nat.add_mul] at h
    omega

/-- The half-turn of a circle cannot keep two points in an interval of
length at most 1/2, in either of the two linear lift cases. -/
theorem no_diagonal_halfturn (x y l u : Rat)
    (hxu : l <= x ∧ x < u) (hyu : l <= y ∧ y < u)
    (hlen : u-l <= 1/2) (hshift : y=x+1/2 ∨ x=y+1/2) : False := by
  rcases hshift with h | h <;> grind

#print axioms triangle_factor
#print axioms endpoint_norms
#print axioms axial_completion
#print axioms pow_superadd
#print axioms pow_superadd_strict
#print axioms no_diagonal_halfturn

end ProductMidpointAgent33
