import Lean
open Lean.Grind Std
set_option maxHeartbeats 0

namespace PureCubeS1Reduction102

/-
Exact coefficient arithmetic for the n=5 pure-cube branch.
The surrounding mathematical reduction is documented in
im-results/pure-cube-s1-area-obstruction-agent102.md.
-/

theorem firstMomentCoefficients
    (s a b e : Int)
    (h4 : a + e = 5 * s)
    (h2 : b - 2 * a - 6 * e = -60 * s)
    (h0 : -2 * b = 64 * s) :
    2 * a = s ∧ b = -32 * s ∧ 2 * e = 9 * s := by
  grind

theorem quadraticCoefficients
    (s A B D S2 : Int)
    (hs : s ≠ 0)
    (h2 : 20 * S2 = 9 * s * A^2 + s * B + 2 * D)
    (h0 : -60 * S2 = -9 * s * A^2 - 32 * s * B - 6 * D) :
    29 * B = 18 * A^2 ∧
      58 * D = 580 * S2 - 279 * s * A^2 := by
  have hBmul : s * (29 * B - 18 * A^2) = 0 := by grind
  have hDmul : s * (58 * D - 580 * S2 + 279 * s * A^2) = 0 := by grind
  have hB : 29 * B - 18 * A^2 = 0 := by
    rcases Int.mul_eq_zero.mp hBmul with hs0 | hB0
    · exact (hs hs0).elim
    · exact hB0
  have hD : 58 * D - 580 * S2 + 279 * s * A^2 = 0 := by
    rcases Int.mul_eq_zero.mp hDmul with hs0 | hD0
    · exact (hs hs0).elim
    · exact hD0
  omega

theorem pureCubeCoefficient
    (s A c : Int)
    (hs : s ≠ 0)
    (hA : A ≠ 0)
    (h : s * A^3 * (162 - 899 * c) = 0) :
    899 * c = 162 := by
  rcases Int.mul_eq_zero.mp h with hsa | hc0
  · rcases Int.mul_eq_zero.mp hsa with hs0 | hA3
    · exact (hs hs0).elim
    · exact False.elim ((Int.pow_ne_zero hA) hA3)
  · omega

theorem quarticCoefficient
    (s A B D E c S2 S4 : Int)
    (hB : 29 * B = 18 * A^2)
    (hD : 58 * D = 580 * S2 - 279 * s * A^2)
    (hE : 2 * E = 9 * s * A)
    (hc : 899 * c = 162)
    (h4 : 5 * S4 = B * D + c * A^3 * E) :
    130355 * S4 = 161820 * A^2 * S2 - 56700 * s * A^4 := by
  grind

theorem areaMultiplierAtForcedValue :
    (1 : Rat) - (6 : Rat) / 29 * (29 / 6) = 0 := by
  native_decide

theorem areaScaleIdentity (r : Int) :
    6 * (174 * r^2) = 29 * (6 * r)^2 := by
  grind

end PureCubeS1Reduction102
