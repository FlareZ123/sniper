import Lean
open Lean
open Lean.Grind

namespace BinaryEffectiveFlat110

private theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  rcases (show 0 ≤ x ∨ 0 ≤ -x by grind) with h | h
  . exact Rat.mul_nonneg h h
  . have hh := Rat.mul_nonneg h h
    grind

-- Quantitative version of the strictly positive polynomial comparison.
theorem polynomial_margin (s : Rat) (hs : 0 <= s) :
    1/50 < (1-3*s/4)*(1-4*s/3)*(1-4*s/3)
      -s*s*(67/32-s*s-(10/3)*s) := by
  let u := 1/2-s
  have hu' : u <= 1/2 := by grind
  have hq := sq_nonneg u
  have h4 := sq_nonneg (u*u)
  have he : (1-3*s/4)*(1-4*s/3)*(1-4*s/3)
      -s*s*(67/32-s*s-(10/3)*s) =
      u*u*u*u-4*u*u*u+(1781/288)*u*u-(77/288)*u+29/1152 := by grind
  rcases (show 0 <= u ∨ u <= 0 by grind) with hu | hu
  . have h3 := Rat.mul_nonneg hq (show 0 <= 2-4*u by grind)
    have hsquare := sq_nonneg (4820*u-154)
    have hid : 4820*(4820*u*u-308*u+29) =
        (4820*u-154)*(4820*u-154)+116064 := by grind
    grind
  . have h3 := Rat.mul_nonneg hq (show 0 <= -4*u by grind)
    have h2 := Rat.mul_nonneg (show 0 <= (1781:Rat)/288 by grind) hq
    grind

-- The exact small-variance cancellation, retaining the -8V term.
theorem small_variance_budget (V j M x : Rat)
    (hM : (1-j-V)/2-(21/5)*x <= M) :
    1-8*V-j*j <= -6*V+4*M+(84/5)*x := by
  have hh := sq_nonneg (1-j)
  grind

-- Combine the small-variance cover with the cardinality functional.
theorem small_variance_impossible (e t V M m : Rat)
    (he : 0 < e) (ht : 0 <= t) (ht2 : t*t=e)
    (hV : 0 < V) (hVmax : V <= 1/100000)
    (hm : 0 <= m) (hm2 : e*V <= m*m)
    (hM : M <= 125*t*V) (hmM : m/2 <= M) : False := by
  have hmmax : m <= 250*t*V := by grind
  have hh := Rat.mul_nonneg (show 0 <= 250*t*V-m by grind)
    (show 0 <= 250*t*V+m by
      have hp := Rat.mul_nonneg ht (show 0 <= V by grind)
      grind)
  have hsq : m*m <= 62500*(t*t)*V*V := by grind
  rw [ht2] at hsq
  have hEV := Rat.mul_pos he hV
  have hc := Rat.mul_pos hEV (show 0 < 1-62500*V by grind)
  grind

-- Large-variance case: the explicit positive polynomial margin wins.
theorem large_variance_impossible (V X D : Rat)
    (hV : 0 < V) (hX : 5*V/2 <= X)
    (hDV : 3/400 <= D*V) (hDX : D*X < 3/160) : False := by
  have hD : 0 <= D := by
    rcases (show 0 <= D ∨ D < 0 by grind) with h | h
    . exact h
    . have hh := Rat.mul_pos (show 0 < -D by grind) hV
      grind
  have hh := Rat.mul_nonneg hD (show 0 <= X-5*V/2 by grind)
  grind

#print axioms polynomial_margin
#print axioms small_variance_budget
#print axioms small_variance_impossible
#print axioms large_variance_impossible

end BinaryEffectiveFlat110
