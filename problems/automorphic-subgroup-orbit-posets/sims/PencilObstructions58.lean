import Std

set_option warningAsError true

namespace PencilObstructions58

/-- A rank-monotone orbit order in which comparison at equal rank is equality. -/
structure RankedOrder (P : Type) where
  le : P → P → Prop
  rank : P → Nat
  trans : ∀ {a b c}, le a b → le b c → le a c
  rankMono : ∀ {a b}, le a b → rank a ≤ rank b
  rankEq : ∀ {a b}, le a b → rank a = rank b → a = b

/-- Distinct rank-r objects with distinct rank-(r+1) common uppers have no join.
    Used for both the two-line and two-plane pencil obstructions. -/
theorem double_upper_no_join {P : Type} (R : RankedOrder P)
    {a b c d : P} {r : Nat}
    (ha : R.rank a = r) (hb : R.rank b = r) (hab : a ≠ b)
    (hc : R.rank c = r+1) (hd : R.rank d = r+1) (hcd : c ≠ d)
    (hac : R.le a c) (hbc : R.le b c)
    (had : R.le a d) (hbd : R.le b d) :
    ¬ ∃ j, R.le a j ∧ R.le b j ∧
      (∀ u, R.le a u → R.le b u → R.le j u) := by
  rintro ⟨j, haj, hbj, hj⟩
  have hjc := hj c hac hbc
  have hjd := hj d had hbd
  have h1 := R.rankMono haj
  have h2 := R.rankMono hjc
  have hjne : R.rank j ≠ r := by
    intro h
    apply hab
    exact (R.rankEq haj (ha.trans h.symm)).trans
      (R.rankEq hbj (hb.trans h.symm)).symm
  have hjr : R.rank j = r+1 := by omega
  exact hcd ((R.rankEq hjc (hjr.trans hc.symm)).symm.trans
    (R.rankEq hjd (hjr.trans hd.symm)))

/-- A candidate common upper must have both maximal horizontal and central
    ranks if it embeds in the indicated comparison witness. -/
theorem paired_rank_equality {h z h' z' : Nat}
    (hh : h ≤ h') (hz : z ≤ z') (ht : h'+z' ≤ h+z) : h = h' ∧ z = z' := by
  omega

/-- A finite rank obstruction applies even if some larger upper bounds exist. -/
theorem no_rank_gap_join {P : Type} (R : RankedOrder P)
    {a b c d : P} {r : Nat}
    (ha : R.rank a = r) (hb : R.rank b = r) (hab : a ≠ b)
    (hc : R.rank c = r+1)
    (hac : R.le a c) (hbc : R.le b c)
    (had : R.le a d) (hbd : R.le b d) (hcd : ¬ R.le c d) :
    ¬ ∃ j, R.le a j ∧ R.le b j ∧
      (∀ u, R.le a u → R.le b u → R.le j u) := by
  rintro ⟨j, haj, hbj, hj⟩
  have hjc := hj c hac hbc
  have hjd := hj d had hbd
  have h1 := R.rankMono haj
  have h2 := R.rankMono hjc
  have hjne : R.rank j ≠ r := by
    intro h
    apply hab
    exact (R.rankEq haj (ha.trans h.symm)).trans
      (R.rankEq hbj (hb.trans h.symm)).symm
  have hjr : R.rank j = r+1 := by omega
  have eq := R.rankEq hjc (hjr.trans hc.symm)
  exact hcd (eq ▸ hjd)

#print axioms double_upper_no_join
#print axioms paired_rank_equality
#print axioms no_rank_gap_join

end PencilObstructions58
