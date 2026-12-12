import Std.Tactic

namespace Agent80

def box (m : Nat) (f : Bool) (x : Nat) : Prop :=
  x <= m ∧ (f = true ∨ x = m)

def sumRank (x y b : Nat) : Prop :=
  (x = y ∧ b <= x) ∨ (x < y ∧ b = y) ∨ (y < x ∧ b = x)

def low (ms mt b : Nat) (fs ft : Bool) : Nat :=
  if fs = false then ms else
    if mt < b then b else if ft = false ∧ b < mt then mt else 0

def high (ms mt b : Nat) : Nat := min ms (max b mt)

theorem flexible_other (mt v b : Nat) :
    (∃ w, box mt true w ∧ sumRank v w b) ↔
    (if mt < b then v = b else v <= mt) := by
  simp [box, sumRank]
  split <;> rename_i hh
  · constructor
    · rintro ⟨w, hw, h | h | h⟩ <;> omega
    · intro h
      exact ⟨mt, Nat.le_refl mt, Or.inr (Or.inr (by omega))⟩
  · constructor
    · rintro ⟨w, hw, h | h | h⟩ <;> omega
    · intro h
      by_cases hv : b <= v
      · exact ⟨v, h, Or.inl ⟨rfl, hv⟩⟩
      · exact ⟨b, by omega, Or.inr (Or.inl ⟨by omega, rfl⟩)⟩

theorem fixed_other (mt v b : Nat) :
    (∃ w, box mt false w ∧ sumRank v w b) ↔
    (if mt < b then v = b else if b < mt then v = mt else v <= mt) := by
  simp only [box, Bool.false_eq_true, false_or, sumRank]
  constructor
  · rintro ⟨w, ⟨hw, hw'⟩, h⟩
    subst w
    by_cases h1 : mt < b <;> by_cases h2 : b < mt <;> simp [h1,h2] <;> omega
  · intro h
    refine ⟨mt, ⟨Nat.le_refl mt, rfl⟩, ?_⟩
    by_cases h1 : mt < b <;> by_cases h2 : b < mt <;> simp [h1,h2] at h <;> omega

-- Exact subword order interval, assuming the full word is attainable.
theorem subword_interval (ms mt b v : Nat) (fs ft : Bool)
    (feasible : ∃ v w, box ms fs v ∧ box mt ft w ∧ sumRank v w b) :
    (box ms fs v ∧ ∃ w, box mt ft w ∧ sumRank v w b) ↔
    low ms mt b fs ft <= v ∧ v <= high ms mt b := by
  cases fs
  · rcases feasible with ⟨v0,w,hv0,hw,hb⟩
    have he : v0 = ms := by simpa [box] using hv0.2
    subst v0
    have hbnd : ms <= max b mt := by
      have hw' := hw.1
      unfold sumRank at hb
      omega
    have hhigh : high ms mt b = ms := by simp [high, Nat.min_eq_left hbnd]
    rw [hhigh]
    simp [low, box]
    constructor
    · rintro ⟨⟨hv,hv'⟩, _⟩
      omega
    · rintro ⟨hv,hv'⟩
      have he : v = ms := by omega
      subst v
      exact ⟨⟨Nat.le_refl ms,rfl⟩,w,hw,hb⟩
  · cases ft
    · rw [fixed_other]
      simp [box, low, high]
      by_cases h1 : mt < b <;> by_cases h2 : b < mt <;> simp [h1,h2] <;> omega
    · rw [flexible_other]
      simp [box, low, high]
      by_cases h1 : mt < b <;> simp [h1] <;> omega

-- Two pairs and one singleton: target possible iff singleton is dominant exact
-- or it can be absorbed in one of the pairs' freely attainable rank range.
def pairSingle (a c b : Nat) : Prop := ∃ x, x <= a ∧ sumRank x c b

theorem pair_single (a c b : Nat) : pairSingle a c b ↔
    (c <= a ∧ b <= a) ∨ (a < c ∧ b = c) := by
  unfold pairSingle
  constructor
  · rintro ⟨x,hx,h⟩
    unfold sumRank at h
    omega
  · intro h
    rcases h with ⟨hc,hb⟩ | ⟨hc,hb⟩
    · by_cases hbc : b <= c
      · exact ⟨c,hc,Or.inl ⟨rfl,hbc⟩⟩
      · exact ⟨b,hb,Or.inr (Or.inr (by omega))⟩
    · exact ⟨0,Nat.zero_le a,Or.inr (Or.inl (by omega))⟩

theorem pair_required_disjoint (a b c t : Nat)
    (full : pairSingle (max a b) c t) : pairSingle a c t ∨ pairSingle b c t := by
  by_cases hab : a <= b
  · right
    simpa [Nat.max_eq_right hab] using full
  · left
    simpa [Nat.max_eq_left (by omega : b <= a)] using full

theorem singleton_required (a b c t : Nat)
    (full : pairSingle (max a b) c t) (need : max a b < t) :
    c = t ∧ pairSingle a c t ∧ pairSingle b c t := by
  rw [pair_single] at full ⊢
  rw [pair_single]
  omega

#print axioms flexible_other
#print axioms fixed_other
#print axioms subword_interval
#print axioms pair_single
#print axioms pair_required_disjoint
#print axioms singleton_required
end Agent80
