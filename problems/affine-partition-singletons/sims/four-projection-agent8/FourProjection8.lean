import Std

/- Scalar checks; complete geometry and coupling are in the exact replay. -/
def inv17 (x : Nat) := x^15 % 17
def crossRatios (t : Nat) : List Nat :=
  [t, inv17 t, (18-t)%17, inv17 ((18-t)%17),
    t*inv17 ((t+16)%17)%17, (t+16)%17*inv17 t%17]
theorem crossRatioOrbits : ∀ t : Fin 17, 2 ≤ t.val →
  t.val ∈ crossRatios 2 ∨ t.val ∈ crossRatios 3 ∨ t.val ∈ crossRatios 4 := by decide
theorem fifthScaling : ∀ a : Fin 17, 0 < a.val →
  ∃ l : Fin 17, 0 < l.val ∧ a.val*l.val^5%17=1 := by decide
theorem sixthScaling : ∀ a : Fin 17, 0 < a.val →
  ∃ l : Fin 17, 0 < l.val ∧ (a.val*l.val^6%17=1 ∨ a.val*l.val^6%17=3) := by decide
theorem shiftPivot5 : ∀ a : Fin 17, 0 < a.val →
  ∃ b : Fin 17, 6*a.val*b.val%17=1 := by decide
theorem shiftPivot6 : ∀ a : Fin 17, 0 < a.val →
  ∃ b : Fin 17, 7*a.val*b.val%17=1 := by decide
theorem fourZeroDirections (e w : Nat) (he : e ≤ 2) (hw : w = 12) : 4 ≤ 18-(e+w) := by omega
theorem unitTransversal (n : Nat) (h : 12+n=13) : n=1 := by omega
theorem isolatedMomentDegree (k : Nat) (hk : k≤4) : k+11≤15 := by omega
#print axioms crossRatioOrbits
#print axioms fifthScaling
#print axioms sixthScaling
#print axioms shiftPivot5
#print axioms shiftPivot6
#print axioms fourZeroDirections
#print axioms unitTransversal
#print axioms isolatedMomentDegree
