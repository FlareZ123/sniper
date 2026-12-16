import Std

namespace HeatMesh118

private theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · have hh := Rat.mul_nonneg h h
    grind
  · have hn : 0 <= -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

-- The exact inverse-distance difference numerator in the adjacent-gap ODE.
theorem gap_difference (u delta : Rat) : u-(u+delta) = -delta := by grind

-- After clearing positive denominators, the telescoping outside-root sum.
theorem reciprocal_telescoping (k : Rat) : (k+1)-k=1 := by grind

def telescoping (n : Nat) : Rat :=
  match n with
  | 0 => 0
  | n+1 => telescoping n + 1/((n:Rat)+1) - 1/((n:Rat)+2)

theorem telescope_sum (n : Nat) : telescoping n = 1-1/((n:Rat)+1) := by
  induction n with
  | zero => simp [telescoping]; grind
  | succ n ih =>
    rw [telescoping, ih]
    push_cast
    grind

-- AM-GM inequality for the two reciprocal contributions, cleared.
theorem mesh_reciprocal_bound (i j : Rat) : 4*i*j <= (i+j)^2 := by
  have h := sq_nonneg (i-j)
  grind

-- Heat evolution at t=1 gives delta^2 >= 8/d. Our chosen disk radius
-- eta=1/(4(d+1)) satisfies (4 eta)^2 < 8/d; cleared denominator.
theorem disk_radius_bound (d : Rat) (hd : 0 <= d) : d < 8*(d+1)^2 := by
  have h := sq_nonneg d
  grind

-- Uniform strip denominator: |1+eps*z^2| >= 1+eps*x^2-4eps
-- >= (1+eps*x^2)/2, once eps<=1/8.
theorem strip_lower (eps x : Rat) (he : 0 <= eps) (hsmall : eps <= 1/8) :
    (1+eps*x^2)/2 <= 1+eps*x^2-4*eps := by
  have h := Rat.mul_nonneg he (sq_nonneg x)
  grind

theorem twice_t_bound (t : Rat) : 2*t <= 1+t^2 := by
  have h := sq_nonneg (t-1)
  grind

theorem sqrt_eps_error (s : Rat) (hs : 0 <= s) (hsmall : s <= 1/8) :
    2*s+8*s^2 <= 3*s := by
  have h := Rat.mul_nonneg hs (show 0 <= 1-8*s by grind)
  grind

-- Error 3*sqrt(eps)*d/eta+2*eps*d(d-1)/eta^2 < 1:
-- sqrt(eps)/eta=1/(16(d+1)); use the larger bounds d/(d+1)<=1
-- and d(d-1)/(d+1)^2<=1.  Cleared exact inequalities.
theorem relative_error_degree (d : Rat) (hd : 0 <= d) :
    d <= d+1 ∧ d*(d-1) <= (d+1)^2 := by grind

theorem strict_rouche_constant : (3:Rat)/16+2/256 < 1 := by grind

-- The conjugate-pair log-Laguerre contribution is >= -2/b^2.
-- Clear positive denominators b^2*((x-a)^2+b^2)^2.
theorem conjugate_pair_lower (v b : Rat) :
    2*b^2*(v^2-b^2)+2*(v^2+b^2)^2 >= 0 := by
  have hv := sq_nonneg v
  have hb := sq_nonneg b
  have h1 := Rat.mul_nonneg hv hv
  have h2 := Rat.mul_nonneg hv hb
  grind

theorem gaussian_pair_strict (b : Rat) (hb : 4 < b^2) : 0 < b^2-2 := by grind

-- The commutator polynomial for (1+eps+eps D^2)(G p), after dividing
-- by G and substituting G'/G=-x, G''/G=x^2-1.
theorem gaussian_commutator (eps x p dp ddp : Rat) :
    (1+eps)*p+eps*((x^2-1)*p-2*x*dp+ddp)=
      (1+eps*x^2)*p-2*eps*x*dp+eps*ddp := by grind

#print axioms gap_difference
#print axioms reciprocal_telescoping
#print axioms telescope_sum
#print axioms mesh_reciprocal_bound
#print axioms disk_radius_bound
#print axioms strip_lower
#print axioms twice_t_bound
#print axioms sqrt_eps_error
#print axioms relative_error_degree
#print axioms strict_rouche_constant
#print axioms conjugate_pair_lower
#print axioms gaussian_pair_strict
#print axioms gaussian_commutator
end HeatMesh118
