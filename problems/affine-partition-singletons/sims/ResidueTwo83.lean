import Std

/-- Dual defect: eliminating residues 0,1,2 leaves w≤4. -/
theorem residueTwoExcess (e D W : Nat)
    (hW : W = 84 + 11 * e) (hD : 3 * W ≤ D)
    (hbudget : D + 44 * e ≤ 462) : e ≤ 2 := by omega

/-- In a mass-eleven slice with two missing signed points, variance 154,
    six nonconstant directions, and per-direction variance 22 or 44,
    exactly one direction is of the second type. -/
theorem uniqueTypeB (a b : Nat) (hn : a + b = 6)
    (hv : 22*a + 44*b = 154) : b = 1 := by omega

/-- Radial count around a missing point, including the other missing point
    on one constant-profile line. -/
theorem sixDirections (n : Nat) (hn : n ≤ 12)
    (hcount : 2 * (12-n) + 1 = 13) : n = 6 := by omega

/-- Sextic identity in GF(11), evaluated for all linear-form pairs. -/
theorem sextic : ∀ v w : Fin 11,
  ((2 * ((-2*v+1*w)^6 + (-2*v+3*w)^6 + (-2*v+4*w)^6 +
          (-2*v+5*w)^6 + (-2*v+9*w)^6) + 2*(6*v)^6 - 2*v^6) : Fin 11)
      = v*w^5-v^6 := by decide

#print axioms residueTwoExcess
#print axioms uniqueTypeB
#print axioms sixDirections
#print axioms sextic
