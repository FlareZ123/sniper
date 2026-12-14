import Std

namespace UpperIdealProjection78

def Upper (P : Nat → Prop) (r h : Nat → Nat) : Prop :=
  ∀ i j, i < j → j ≤ r i →
    (P i → ¬ P j → h j < h i) ∧ (¬ P i → P j → h i < h j)

def Edge (r h : Nat → Nat) (i j : Nat) : Prop :=
  i < j ∧ j ≤ r i ∧ h i < h j

-- A straddling edge with a nonfull endpoint must start at a nonfull
-- vertex, and that vertex hits the intervening upper-ideal P site.
theorem straddle_contact (P : Nat → Prop) (r h : Nat → Nat)
    (H : Upper P r h) (i k j : Nat) (hik : i < k) (hkj : k < j)
    (hk : P k) (he : Edge r h i j) (hm : ¬ (P i ∧ P j)) :
    ¬ P i ∧ Edge r h i k := by
  have hn : ¬ P i := by
    intro hi
    have hnj : ¬ P j := fun hj => hm ⟨hi,hj⟩
    have hb := (H i j he.1 he.2.1).1 hi hnj
    have hc := he.2.2
    omega
  have hr : k ≤ r i := by
    have := he.2.1
    omega
  exact ⟨hn,hik,hr,(H i k hik hr).2 hn hk⟩

-- Complement-transitivity in the displayed order implies the last selected
-- occurrence of a color detects every new conflict with that color.
abbrev Color := Fin 3

def Umbrella (E : Nat → Nat → Prop) : Prop :=
  ∀ i k j, i < k → k < j → E i j → E i k ∨ E k j

theorem last_sufficient (E : Nat → Nat → Prop) (f : Nat → Color)
    (U : Umbrella E) (t p : Nat) (hp : p < t) (hcol : f p = f t)
    (hlast : ∀ i, i < t → f i = f t → i ≤ p)
    (hproper : ∀ i j, i < j → j < t → f i = f j → ¬ E i j)
    (hnew : ¬ E p t) : ∀ i, i < t → f i = f t → ¬ E i t := by
  intro i hi hic
  have hip := hlast i hi hic
  by_cases heq : i = p
  · simpa [heq] using hnew
  have hlt : i < p := by omega
  intro hbad
  rcases U i p t hlt hp hbad with hleft | hright
  · exact hproper i p hlt hp (hic.trans hcol.symm) hleft
  · exact hnew hright

-- Exact local relation from a proper two-vertex B path with lists
-- {0,1},{1,2}, each site pinned by one full P neighbor.
theorem scope_pair : ∀ x y : Color,
    (∃ a b : Color, (a=0 ∨ a=1) ∧ (b=1 ∨ b=2) ∧
       a ≠ x ∧ b ≠ y ∧ a ≠ b) ↔ ¬ (x=0 ∧ y=2) := by
  decide

-- The four unscoped connector palettes erase all information about the
-- previous scoped site's color, without disconnecting the B graph.
theorem reset_connector : ∀ x y : Color,
    ∃ a b c d : Color, (a=0 ∨ a=1) ∧ (b=1 ∨ b=2) ∧
      (c=0 ∨ c=1) ∧ (d=0 ∨ d=2) ∧
      x ≠ a ∧ a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ y := by
  decide

#print axioms straddle_contact
#print axioms last_sufficient
#print axioms scope_pair
#print axioms reset_connector
end UpperIdealProjection78
