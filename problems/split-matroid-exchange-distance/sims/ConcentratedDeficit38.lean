import Std

namespace ConcentratedDeficit38

-- A pair of alternative transfers is blocked only by a shared forbidden point.
theorem doubleBlock {α : Type} (S R : α → Prop) {a b : α}
    (hab : a ≠ b)
    (hs : ∀ x y, S x → S y → x = y)
    (hr : ∀ x y, R x → R y → x = y)
    (ha : ¬ (¬ S a ∧ ¬ R b)) (hb : ¬ (¬ S b ∧ ¬ R a)) :
    (S a ∧ R a) ∨ (S b ∧ R b) := by
  classical
  by_cases hsa : S a
  · have hsb : ¬ S b := fun h => hab (hs a b hsa h)
    have hra : R a := by
      by_cases h : R a
      · exact h
      · exact False.elim (hb ⟨hsb, h⟩)
    exact Or.inl ⟨hsa, hra⟩
  · have hrb : R b := by
      by_cases h : R b
      · exact h
      · exact False.elim (ha ⟨hsa, h⟩)
    have hra : ¬ R a := fun h => hab (hr a b h hrb)
    have hsb : S b := by
      by_cases h : S b
      · exact h
      · exact False.elim (hb ⟨h, hra⟩)
    exact Or.inr ⟨hsb, hrb⟩

-- If the common blocker is g, a single preparatory tight-row swap can
-- make a target point transferable and retain a good point in the donor.
theorem prepRepair {α : Type} (S R : α → Prop) {g h p q w : α}
    (hgh : g ≠ h) (hpq : p ≠ q) (hwg : w ≠ g)
    (hs : ∀ x y, S x → S y → x = y)
    (hr : ∀ x y, R x → R y → x = y)
    (hsg : S g) (hrg : R g) :
    (∃ z, (z = p ∨ z = q) ∧ z ≠ g ∧ z ≠ h ∧ ¬ S z ∧ ¬ R h) ∨
    ((h = p ∨ h = q) ∧ ¬ S h ∧ ¬ R w) := by
  classical
  have hgood : ¬ S h := fun hh => hgh (hs g h hsg hh)
  have hrh : ¬ R h := fun hh => hgh (hr g h hrg hh)
  have hrw : ¬ R w := fun hh => hwg (hr w g hh hrg)
  by_cases hpt : p = g
  · have hqg : q ≠ g := fun e => hpq (hpt.trans e.symm)
    by_cases hqh : q = h
    · exact Or.inr ⟨Or.inr hqh.symm, hgood, hrw⟩
    · exact Or.inl ⟨q, Or.inr rfl, hqg, hqh, fun hh => hqg (hs q g hh hsg), hrh⟩
  · by_cases hph : p = h
    · exact Or.inr ⟨Or.inl hph.symm, hgood, hrw⟩
    · exact Or.inl ⟨p, Or.inl rfl, hpt, hph, fun hh => hpt (hs p g hh hsg), hrh⟩

-- L-layer maximum displacement is 0,1,2. A single retained correct point
-- pays the preparatory swap when at least two tight rows remain.
theorem lineSaving (k T D : Nat) (hk : k ≥ 3) (hd : D ≤ 2)
    (h0 : D = 0 → T = 2 * (k - 1))
    (h1 : D = 1 → T ≥ k - 1) : T + D ≥ 2 := by
  by_cases z : D = 0
  · have := h0 z; omega
  by_cases o : D = 1
  · have := h1 o; omega
  omega

theorem lineExtraSaving (k T D : Nat) (hk : k ≥ 3) (hd : D ≤ 2)
    (ht : T ≥ 1) (h0 : D = 0 → T = 2 * (k - 1))
    (h1 : D = 1 → T ≥ k - 1) : T + D ≥ 3 := by
  by_cases z : D = 0
  · have := h0 z; omega
  by_cases o : D = 1
  · have := h1 o; omega
  omega

-- Two internally vertex-disjoint paths have at most k edges total.
theorem twoPathLength (k i j : Nat) (h : i + j + 2 ≤ k) :
    (i + 1) + (j + 1) ≤ k := by omega

-- When there is no separate cycle saving, the paths alone cannot consume
-- all k+2 outsiders without an initial agreement.
theorem outsiderSaving (k A T W : Nat) (hA : A ≤ k)
    (htot : T + W = k + 2) (hgap : A ≤ T) :
    T ≥ A + 1 ∨ W ≥ 1 := by omega

-- Complete cost accounting, expressed without truncated subtraction.
theorem finalBudget (k P A L O TL TO D ε : Nat)
    (hTotal : L + O + TL + TO = 3*k)
    (hL : TL + D ≥ 2 + P) (hO : TO + ε ≥ A + 1)
    (hD : D ≤ L) (hE : ε ≤ O) :
    P + A + (L-D) + (O-ε) ≤ 3*(k-1) := by omega

-- Fixed-deficit hard-row count in either orientation, after cheap rows removed.
theorem hardRowBound (d s t u r k : Nat)
    (hs : s ≤ d) (ht : t ≤ d)
    (hpart : k + u = r + s + t)
    (hcount : r ≤ s+d+(2*s-d)/2) (h2 : d ≤ 2*s) :
    k ≤ 4*d + d/2 := by omega

theorem mixedDeficitTwo (s t u r k : Nat)
    (hs : s = 1) (ht : t = 2)
    (hpart : k + u = r + s + t) (hcount : r ≤ s+2+(2*s-2)/2) :
    k ≤ 6 := by omega

#print axioms doubleBlock
#print axioms prepRepair
#print axioms lineSaving
#print axioms lineExtraSaving
#print axioms twoPathLength
#print axioms outsiderSaving
#print axioms finalBudget
#print axioms hardRowBound
#print axioms mixedDeficitTwo
end ConcentratedDeficit38
