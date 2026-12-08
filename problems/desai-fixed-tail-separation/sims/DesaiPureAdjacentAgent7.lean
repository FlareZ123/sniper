import Lean

/- Arithmetic cores for the resonant two-short-offset obstructions.
   The beta integrals and asymptotic lattice argument are in the written proof. -/
namespace DesaiPureAdjacentAgent7

theorem resonantBezout (z : Rat) :
    6 * (1/6 + z*(5-2*z+z*z)) - 6*(z+1)*(z*z-3*z-1/2) = 51*z+4 := by
  grind

theorem noTwoResonantCorrections (z : Rat)
    (h : 1/2+3*z-z*z = 0) :
    1/6+z*(5-2*z+z*z) ≠ 0 := by
  intro h2
  have h3 := resonantBezout z
  have hz : z*z-3*z-1/2 = 0 := by grind
  rw [h2, hz] at h3
  have hz2 : z = -4/51 := by grind
  rw [hz2] at h
  have hbad : (1/2 : Rat)+3*(-4/51)-(-4/51)*(-4/51) ≠ 0 := by grind
  exact hbad h

theorem lateResonanceCoefficient :
    (1/6 : Rat) - (1/2)*(9-2) = -10/3 := by grind

theorem leadingWeightPositive (b : Rat) (h : 3 ≤ b) (t : Rat)
    (ht : -(b-2) ≤ t) (u : Rat) (hu : 0 ≤ u) (hu' : u*b ≤ 1) :
    0 < 1+t*u := by
  have hmul := Rat.mul_nonneg (by grind : 0 ≤ t+b-2) hu
  have hprod := Rat.mul_nonneg (by grind : 0 ≤ b-2) (by grind : 0 ≤ 1-u*b)
  have hmul2 := Rat.mul_nonneg (by grind : 0 ≤ b) hmul
  by_cases hpos : 0 < 1+t*u
  · exact hpos
  · have hneg := Rat.mul_nonneg (by grind : 0 ≤ b) (by grind : 0 ≤ -(1+t*u))
    grind

#print axioms resonantBezout
#print axioms noTwoResonantCorrections
#print axioms lateResonanceCoefficient
#print axioms leadingWeightPositive
end DesaiPureAdjacentAgent7
