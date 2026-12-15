import Std

/-
Two distinct elementary breaks are each supported on a pair of deleted
vertices.  If their supports are distinct, they overlap in at most one
vertex.  This lemma records the exact 3-or-4 vertex witness extraction used
in the ladder separator reduction.
-/

def pairWitness (a b c d : Nat) : List Nat :=
  if a = c then [a, b, d]
  else if a = d then [a, b, c]
  else if b = c then [a, b, d]
  else if b = d then [a, b, c]
  else [a, b, c, d]

theorem pairWitness_nodup (a b c d : Nat)
    (hab : a ≠ b) (hcd : c ≠ d)
    (hnotEq : a ≠ c ∨ b ≠ d)
    (hnotRev : a ≠ d ∨ b ≠ c) :
    (pairWitness a b c d).Nodup := by
  by_cases hac : a = c
  · have hbd : b ≠ d := by
      rcases hnotEq with h | h
      · exact (h hac).elim
      · exact h
    have had : a ≠ d := by simpa [hac] using hcd
    simp [pairWitness, hac, hab, had, hbd]
  · by_cases had : a = d
    · have hbc : b ≠ c := by
        rcases hnotRev with h | h
        · exact (h had).elim
        · exact h
      have hca : c ≠ a := Ne.symm (by simpa [had] using hcd)
      simp [pairWitness, hac, had, hab, hbc, hca]
    · by_cases hbc : b = c
      · have hbd : b ≠ d := by simpa [hbc] using hcd
        simp [pairWitness, hac, had, hbc, hab, hbd]
      · by_cases hbd : b = d
        · have hac' : a ≠ c := by
            rcases hnotEq with h | h
            · exact h
            · exact (h hbd).elim
          have hbc' : b ≠ c := by
            have h : c ≠ d := hcd
            simpa [hbd] using Ne.symm h
          simp [pairWitness, hac, had, hbc, hbd, hab, hac', hbc']
        · simp [pairWitness, hac, had, hbc, hbd, hab]

theorem pairWitness_length_three_or_four (a b c d : Nat)
    (hab : a ≠ b) (hcd : c ≠ d)
    (hnotEq : a ≠ c ∨ b ≠ d)
    (hnotRev : a ≠ d ∨ b ≠ c) :
    (pairWitness a b c d).length = 3 ∨
      (pairWitness a b c d).length = 4 := by
  by_cases hac : a = c
  · simp [pairWitness, hac]
  · by_cases had : a = d
    · simp [pairWitness, hac, had]
    · by_cases hbc : b = c
      · simp [pairWitness, hac, had, hbc]
      · by_cases hbd : b = d
        · simp [pairWitness, hac, had, hbc, hbd]
        · simp [pairWitness, hac, had, hbc, hbd]
