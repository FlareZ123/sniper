import Std

namespace AwanRectangles23

def member (m : Fin 32) (i : Fin 5) : Bool := m.val.testBit i.val

def count (m : Fin 32) : Nat := ((List.finRange 5).filter (member m)).length

def crosses (m : Fin 32) (i j : Fin 5) : Bool := member m i != member m j

-- By relabeling, the first 3/2 cut has large side {0,1,2}
-- and its unique redundant coordinate is 0.  Every possible second
-- 3/2 cut and its redundant coordinate has a common permitted edge.
theorem commonThreeThree : ∀ (m : Fin 32) (r : Fin 5),
    count m = 3 → member m r = true →
    ∃ (i j : Fin 5), i ≠ 0 ∧ j ≠ 0 ∧ i ≠ r ∧ j ≠ r ∧
      crosses 7 i j = true ∧ crosses m i j = true := by decide

-- Singleton first cut {0}; a redundant coordinate of the second cut
-- cannot be 0 (its ratio has opposite sign to the others).
theorem commonOneThree : ∀ (m : Fin 32) (r : Fin 5),
    count m = 3 → member m r = true → r ≠ 0 →
    ∃ j : Fin 5, j ≠ r ∧ crosses 1 0 j = true ∧ crosses m 0 j = true := by decide

-- If both redundancy witnesses lie in the same sign group, any
-- cross-cut edge misses at least one of them.
theorem crossMissesTwo (m : Fin 32) (a b i j : Fin 5)
    (hab : a ≠ b) (hs : member m a = member m b)
    (hc : crosses m i j = true) :
    (a ≠ i ∧ a ≠ j) ∨ (b ≠ i ∧ b ≠ j) := by
  by_cases hai : a = i
  · subst i
    right
    constructor
    · exact Ne.symm hab
    · intro hbj
      subst j
      simp [crosses, hs] at hc
  · by_cases haj : a = j
    · subst j
      right
      constructor
      · intro hbi
        subst i
        simp [crosses, hs] at hc
      · exact Ne.symm hab
    · exact Or.inl ⟨hai,haj⟩

#print axioms commonThreeThree
#print axioms commonOneThree
#print axioms crossMissesTwo
end AwanRectangles23
