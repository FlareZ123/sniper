import Lean

structure Tournament (V : Type) where
  edge : V → V → Bool
  loopless : ∀ x, edge x x = false
  orientation : ∀ x y, x ≠ y →
    (edge x y = true ∧ edge y x = false) ∨
    (edge y x = true ∧ edge x y = false)

def transitive3 {V : Type} (T : Tournament V) (x y z : V) : Bool :=
  (T.edge x y && T.edge x z && T.edge y z) ||
  (T.edge x z && T.edge x y && T.edge z y) ||
  (T.edge y x && T.edge y z && T.edge x z) ||
  (T.edge y z && T.edge y x && T.edge z x) ||
  (T.edge z x && T.edge z y && T.edge x y) ||
  (T.edge z y && T.edge z x && T.edge y x)

theorem source_outneighbor_has_legal_slide
    {V : Type} (T : Tournament V) (a b c v : V)
    (hab : T.edge a b = true)
    (hbc : T.edge b c = true)
    (_hac : T.edge a c = true)
    (hav : T.edge a v = true)
    (_hab_ne : a ≠ b) (_hac_ne : a ≠ c) (_hbc_ne : b ≠ c)
    (_hav_ne : a ≠ v) (hbv_ne : b ≠ v) (hcv_ne : c ≠ v) :
    transitive3 T v b c = true ∨
      (T.edge c v = true ∧ transitive3 T a b v = true) := by
  by_cases hcv : T.edge c v = true
  · by_cases hvb : T.edge v b = true
    · right
      constructor
      · exact hcv
      · simp [transitive3, hav, hab, hvb]
    · left
      have hbv : T.edge b v = true := by
        rcases T.orientation b v hbv_ne with h | h
        · exact h.1
        · exact False.elim (hvb h.1)
      simp [transitive3, hbc, hcv, hbv]
  · have hvc : T.edge v c = true := by
      rcases T.orientation c v hcv_ne with h | h
      · exact False.elim (hcv h.1)
      · exact h.1
    by_cases hvb : T.edge v b = true
    · left
      simp [transitive3, hvc, hvb, hbc]
    · have hbv : T.edge b v = true := by
        rcases T.orientation b v hbv_ne with h | h
        · exact h.1
        · exact False.elim (hvb h.1)
      left
      simp [transitive3, hvc, hbv, hbc]

#print axioms source_outneighbor_has_legal_slide
