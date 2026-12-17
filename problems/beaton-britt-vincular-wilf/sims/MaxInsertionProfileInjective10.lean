import Lean

/-- The active-bound profile of a descent word under maximum insertion.
For a descent at slot s, the child bound is s+2; otherwise it is n+2. -/
def childBoundProfile (n : Nat) (D : Fin (n - 1) → Bool) (s : Fin (n + 1)) : Nat :=
  if hs : 0 < s.val ∧ s.val < n then
    if D ⟨s.val - 1, by omega⟩ = true then s.val + 2 else n + 2
  else n + 2

/-- Distinct descent words have distinct multisets/functions of child bounds.
This is the formal core of the 2^(n-1) label lower bound. -/
theorem childBoundProfile_injective (n : Nat) :
    Function.Injective (childBoundProfile n) := by
  intro D E h
  funext i
  let s : Fin (n + 1) := ⟨i.val + 1, by omega⟩
  have hs : 0 < s.val ∧ s.val < n := by omega
  have hi : (⟨s.val - 1, by omega⟩ : Fin (n - 1)) = i := by
    apply Fin.ext
    simp [s]
  have hval := congrFun h s
  by_cases hd : D i = true
  · have hd' : D ⟨s.val - 1, by omega⟩ = true := by simpa [hi] using hd
    simp [childBoundProfile, hs, hd'] at hval
    by_cases he : E i = true
    · exact he
    · have he' : E ⟨s.val - 1, by omega⟩ ≠ true := by simpa [hi] using he
      simp [childBoundProfile, hs, he'] at hval
      omega
  · have hd' : D ⟨s.val - 1, by omega⟩ ≠ true := by simpa [hi] using hd
    simp [childBoundProfile, hs, hd'] at hval
    by_cases he : E i = true
    · have he' : E ⟨s.val - 1, by omega⟩ = true := by simpa [hi] using he
      simp [childBoundProfile, hs, he'] at hval
      omega
    · have hD : D i = false := Bool.eq_false_of_not_eq_true hd
      have hE : E i = false := Bool.eq_false_of_not_eq_true he
      simp [hD, hE]

#print axioms childBoundProfile_injective
