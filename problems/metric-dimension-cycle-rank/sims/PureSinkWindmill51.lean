inductive WindVertex (k : Nat) where
  | root
  | left : Fin k → WindVertex k
  | right : Fin k → WindVertex k
  | sink : Fin k → WindVertex k
  deriving DecidableEq

namespace Windmill

def gapLR (i : Fin k) : WindVertex k → Int
  | .root => 0
  | .left j => if i = j then -2 else 0
  | .right j => if i = j then 2 else 0
  | .sink _ => 0

def gapLS (i : Fin k) : WindVertex k → Int
  | .root => -1
  | .left _ => -1
  | .right j => if i = j then 1 else -1
  | .sink j => if i = j then 1 else -1

def gapRS (i : Fin k) : WindVertex k → Int
  | .root => -1
  | .left j => if i = j then 1 else -1
  | .right _ => -1
  | .sink j => if i = j then 1 else -1

def Varies (f : WindVertex k → Int) (M : WindVertex k → Prop) : Prop :=
  ∃ x, M x ∧ ∃ y, M y ∧ f x ≠ f y

/-- The three local pairs force two of the three vertices in each diamond to be marked. -/
theorem two_local_marks (M : WindVertex k → Prop) (i : Fin k)
    (hLR : Varies (gapLR i) M)
    (hLS : Varies (gapLS i) M)
    (hRS : Varies (gapRS i) M) :
    (M (.left i) ∧ M (.right i)) ∨
    (M (.left i) ∧ M (.sink i)) ∨
    (M (.right i) ∧ M (.sink i)) := by
  by_cases hL : M (.left i)
  · by_cases hR : M (.right i)
    · exact Or.inl ⟨hL, hR⟩
    · by_cases hS : M (.sink i)
      · exact Or.inr (Or.inl ⟨hL, hS⟩)
      · rcases hLS with ⟨x, hx, y, hy, hxy⟩
        have hxv : gapLS i x = -1 := by
          cases x with
          | root => rfl
          | left j => rfl
          | right j => by_cases hj : i = j
                       · subst j; exact False.elim (hR hx)
                       · simp [gapLS, hj]
          | sink j => by_cases hj : i = j
                      · subst j; exact False.elim (hS hx)
                      · simp [gapLS, hj]
        have hyv : gapLS i y = -1 := by
          cases y with
          | root => rfl
          | left j => rfl
          | right j => by_cases hj : i = j
                       · subst j; exact False.elim (hR hy)
                       · simp [gapLS, hj]
          | sink j => by_cases hj : i = j
                      · subst j; exact False.elim (hS hy)
                      · simp [gapLS, hj]
        exact False.elim (hxy (hxv.trans hyv.symm))
  · by_cases hR : M (.right i)
    · by_cases hS : M (.sink i)
      · exact Or.inr (Or.inr ⟨hR, hS⟩)
      · rcases hRS with ⟨x, hx, y, hy, hxy⟩
        have hxv : gapRS i x = -1 := by
          cases x with
          | root => rfl
          | left j => by_cases hj : i = j
                      · subst j; exact False.elim (hL hx)
                      · simp [gapRS, hj]
          | right j => rfl
          | sink j => by_cases hj : i = j
                      · subst j; exact False.elim (hS hx)
                      · simp [gapRS, hj]
        have hyv : gapRS i y = -1 := by
          cases y with
          | root => rfl
          | left j => by_cases hj : i = j
                      · subst j; exact False.elim (hL hy)
                      · simp [gapRS, hj]
          | right j => rfl
          | sink j => by_cases hj : i = j
                      · subst j; exact False.elim (hS hy)
                      · simp [gapRS, hj]
        exact False.elim (hxy (hxv.trans hyv.symm))
    · rcases hLR with ⟨x, hx, y, hy, hxy⟩
      have hxv : gapLR i x = 0 := by
        cases x with
        | root => rfl
        | left j => by_cases hj : i = j
                    · subst j; exact False.elim (hL hx)
                    · simp [gapLR, hj]
        | right j => by_cases hj : i = j
                     · subst j; exact False.elim (hR hx)
                     · simp [gapLR, hj]
        | sink j => rfl
      have hyv : gapLR i y = 0 := by
        cases y with
        | root => rfl
        | left j => by_cases hj : i = j
                    · subst j; exact False.elim (hL hy)
                    · simp [gapLR, hj]
        | right j => by_cases hj : i = j
                     · subst j; exact False.elim (hR hy)
                     · simp [gapLR, hj]
        | sink j => rfl
      exact False.elim (hxy (hxv.trans hyv.symm))

end Windmill

#print axioms Windmill.two_local_marks
