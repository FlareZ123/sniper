import Std

set_option autoImplicit false
namespace Overlap321Diagonal46

-- A decreasing triple of span d+1, in a locally 321-free order of radius d,
-- forces the whole d-position interior to increase. Values need only be
-- distinct on the finite interval in question.
theorem interiorIncreasing (v : Nat → Int) (d left mid : Nat)
    (hm₁ : left < mid) (hm₂ : mid < left + d + 1)
    (hi : v mid < v left) (lo : v (left + d + 1) < v mid)
    (distinct : ∀ a b, left ≤ a → a < b → b ≤ left+d+1 → v a ≠ v b)
    (good : ∀ a b c, left ≤ a → a < b → b < c → c ≤ left+d+1 → c-a ≤ d →
      ¬ (v b < v a ∧ v c < v b)) :
    ∀ a b, left < a → a < b → b < left+d+1 → v a < v b := by
  have below : ∀ t, left < t → t < mid → v t < v mid := by
    intro t ht htm
    have hd := distinct t mid (by omega) htm (by omega)
    have hn := good t mid (left+d+1) (by omega) htm hm₂ (by omega) (by omega)
    omega
  have above : ∀ t, mid < t → t < left+d+1 → v mid < v t := by
    intro t hmt ht
    have hd := distinct mid t (by omega) hmt (by omega)
    have hn := good left mid t (by omega) hm₁ hmt (by omega) (by omega)
    omega
  intro a b ha hab hb
  by_cases hbmid : b < mid
  · have h₁ := below a ha (by omega)
    have h₂ := below b (by omega) hbmid
    have hd := distinct a b (by omega) hab (by omega)
    have hn := good left a b (by omega) ha hab (by omega) (by omega)
    omega
  by_cases hma : mid < a
  · have h₁ := above a hma (by omega)
    have h₂ := above b (by omega) hb
    have hd := distinct a b (by omega) hab (by omega)
    have hn := good a b (left+d+1) (by omega) hab hb (by omega) (by omega)
    omega
  by_cases ham : a = mid
  · subst a
    exact above b hab hb
  by_cases hbm : b = mid
  · subst b
    exact below a ha hab
  have h₁ := below a ha (by omega)
  have h₂ := above b (by omega) hb
  omega

-- Discrete boundary: find a last high followed immediately by a nonhigh.
theorem adjacentBoundary (P : Nat → Prop) (a b : Nat)
    (hab : a ≤ b) (ha : P a) (hb : ¬ P b) :
    ∃ j, a ≤ j ∧ j < b ∧ P j ∧ ¬ P (j+1) := by
  induction b with
  | zero =>
    have : a = 0 := by omega
    subst a
    exact False.elim (hb ha)
  | succ b ih =>
    have hab' : a ≤ b := by
      apply Classical.byContradiction
      intro h
      have : a = b+1 := by omega
      subst a
      exact hb ha
    by_cases h : P b
    · exact ⟨b, hab', by omega, h, hb⟩
    · obtain ⟨j,haj,hjb,hj,hnext⟩ := ih hab' h
      exact ⟨j,haj,by omega,hj,hnext⟩

-- Local comparison constraints used in the next two lemmas only concern
-- indices 0,...,3d; no global periodic realization is assumed.
def Good (v : Nat → Int) (d : Nat) : Prop :=
  ∀ a b c, a < b → b < c → c ≤ 3*d → c-a ≤ d →
    ¬ (v b < v a ∧ v c < v b)
def Distinct (v : Nat → Int) (d : Nat) : Prop :=
  ∀ a b, a < b → b ≤ 3*d → v a ≠ v b
def Periodic (v : Nat → Int) (d : Nat) : Prop :=
  ∀ a b, a < b → b+d ≤ 3*d → b-a ≤ d →
    (v b < v a ↔ v (b+d) < v (a+d))

-- A same-residue inversion creates a decreasing triple of span d+1.
theorem loopObstruction (v : Nat → Int) (d : Nat) (hd : 0 < d)
    (per : Periodic v d) (loop : v (2*d) < v d) :
    ∃ j, d ≤ j ∧ j < 2*d ∧
      v (2*d) < v j ∧ v (j+d+1) < v (2*d) := by
  have hb : ¬ v (2*d) < v (2*d) := by omega
  obtain ⟨j,hj₁,hj₂,hhi,hnhi⟩ := adjacentBoundary (fun t => v (2*d) < v t) d (2*d) (by omega) loop hb
  have hlo : v (j+1) < v d := by omega
  have htr := (per d (j+1) (by omega) (by omega) (by omega)).mp hlo
  have e₁ : d+d = 2*d := by omega
  have e₂ : j+1+d = j+d+1 := by omega
  rw [e₁,e₂] at htr
  exact ⟨j,hj₁,hj₂,hhi,htr⟩

-- An incoming and outgoing inversion at residue d creates the same witness
-- when the same-residue pair increases. All indices are in [0,3d].
theorem mixedObstruction (v : Nat → Int) (d a b : Nat)
    (hd : 0 < d) (ha : a < d) (hb : d < b) (hbd : b ≤ 2*d)
    (inc : v d < v (2*d)) (hin : v d < v a) (hout : v b < v d)
    (good : Good v d) (per : Periodic v d) :
    ∃ j, d ≤ j ∧ j < 2*d ∧
      v (2*d) < v j ∧ v (j+d+1) < v (2*d) := by
  have hfar : d < b-a := by
    apply Classical.byContradiction
    intro h
    exact (good a d b ha hb (by omega) (by omega)) ⟨hin,hout⟩
  have htr := (per a d ha (by omega) (by omega)).mp hin
  have heq : d+d = 2*d := by omega
  rw [heq] at htr
  have ha0 : 0 < a := by
    apply Classical.byContradiction
    intro h
    have e : a=0 := by omega
    subst a
    simp at htr
    omega
  have hb2 : b < 2*d := by
    apply Classical.byContradiction
    intro h
    have e : b=2*d := by omega
    subst b
    omega
  have hclass : ∀ t, a+d ≤ t → t ≤ b →
      v (2*d) < v t ∨ v t < v d := by
    intro t h₁ h₂
    by_cases hstart : t=a+d
    · subst t
      exact Or.inl htr
    by_cases hend : t=b
    · subst t
      exact Or.inr hout
    have hbad := good (a+d) t b (by omega) (by omega) (by omega) (by omega)
    by_cases hhi : v (2*d) < v t
    · exact Or.inl hhi
    · right
      apply Classical.byContradiction
      intro hlo
      exact hbad ⟨by omega,by omega⟩
  obtain ⟨j,hj₁,hj₂,hhi,hnhi⟩ := adjacentBoundary (fun t => v (2*d) < v t) (a+d) b (by omega) htr (by omega)
  have hlo := (hclass (j+1) (by omega) (by omega)).resolve_left hnhi
  have htr' := (per d (j+1) (by omega) (by omega) (by omega)).mp hlo
  have e₂ : j+1+d = j+d+1 := by omega
  rw [heq,e₂] at htr'
  exact ⟨j,by omega,by omega,hhi,htr'⟩

-- Package the diagonal's structural dichotomy (mixed/loop -> identity window).
theorem witnessInterior (v : Nat → Int) (d j : Nat)
    (hj₁ : d ≤ j) (hj₂ : j < 2*d)
    (hi : v (2*d) < v j) (lo : v (j+d+1) < v (2*d))
    (good : Good v d) (dist : Distinct v d) :
    ∀ a b, j < a → a < b → b < j+d+1 → v a < v b := by
  apply interiorIncreasing v d j (2*d) (by omega) (by omega) hi lo
  · intro a b ha hab hb
    exact dist a b hab (by omega)
  · intro a b c ha hab hbc hc hspan
    exact good a b c hab hbc (by omega) hspan

#print axioms interiorIncreasing
#print axioms adjacentBoundary
#print axioms loopObstruction
#print axioms mixedObstruction
#print axioms witnessInterior
end Overlap321Diagonal46
