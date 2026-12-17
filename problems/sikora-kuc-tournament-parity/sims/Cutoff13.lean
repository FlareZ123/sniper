import Std

/-! Finite scalar cores of the two-scale cutoff and diffuse obstruction.
The measure-theoretic, probabilistic, and optimizer statements are not formalized. -/
namespace Cutoff13

theorem minority_cost (n d : Nat) (h : 2*d ≤ n) (b : Bool) :
    d ≤ (if b then n-d else d) := by
  cases b <;> simp <;> omega

theorem overlap_bound (x eta : Nat) (h : x ≤ eta) : x*x ≤ eta*x :=
  Nat.mul_le_mul_right x h

theorem row_separation (distance h support ex ez d0 : Nat)
    (hd : distance ≤ h+support+ex+ez)
    (hh : 4*h ≤ d0) (hs : 4*support ≤ d0)
    (hx : 8*ex ≤ d0) (hz : 8*ez ≤ d0) (hp : 0 < d0) :
    distance < d0 := by omega

theorem symmetric_edit_lower (actual covered omitHigh omitNeighbor : Nat)
    (h : covered ≤ actual + omitHigh + omitNeighbor) :
    2*covered ≤ 2*actual + 2*omitHigh + 2*omitNeighbor := by omega

-- A mark of mass at least twice the maximum original residual-type mass
-- cannot be assigned a residual type without at least half its mass bad.
theorem residual_bad_mass (mark good bad cap : Nat)
    (hpart : mark = good + bad) (hgood : good ≤ cap)
    (hmark : 2*cap ≤ mark) : mark ≤ 2*bad := by omega

-- If the retained mass is at least half its target expectation and the
-- one-direction discarded mass is at most a quarter of that expectation,
-- symmetric discarded mass is at most the retained mass. All quantities
-- can be scaled by the same rational denominator and error parameter.
theorem relative_loss (retained loss target : Nat)
    (hr : target ≤ 2*retained) (hl : 4*loss ≤ target) :
    2*loss ≤ retained := by omega

#print axioms minority_cost
#print axioms overlap_bound
#print axioms row_separation
#print axioms symmetric_edit_lower
#print axioms residual_bad_mass
#print axioms relative_loss
end Cutoff13
