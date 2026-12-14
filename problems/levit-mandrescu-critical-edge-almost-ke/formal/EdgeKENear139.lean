import Std.Tactic

namespace EdgeKENear139

-- The branch-score calculations are independent of all path lengths.
def bit (b : Bool) : Int := if b then 1 else 0
def score (a b c d : Bool) : Int :=
  bit a + bit b + bit c + bit d -
  (bit a * bit b + bit a * bit c + bit a * bit d +
   bit b * bit c + bit b * bit d + bit c * bit d)

theorem intact_score (a b c d : Bool) : score a b c d ≤ 1 := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem even_score (a b c d : Bool) : score a b c d + bit a * bit b ≤ 2 := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem even_eq (a b c d : Bool) :
    score a b c d + bit a * bit b = 2 ↔ a = true ∧ b = true ∧ c = false ∧ d = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem odd_score (a b c d : Bool) : score a b c d + bit (!a) * bit (!b) ≤ 2 := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem odd_eq (a b c d : Bool) :
    score a b c d + bit (!a) * bit (!b) = 2 ↔
      a = false ∧ b = false ∧ (c = true ∨ d = true) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

-- On a path 0,...,2*l+1, an even cut 2*h forces a left even
-- vertex 2*r iff r≤h, and a right odd vertex 2*s+1 iff h≤s.
-- An odd cut 2*h+1 forces an odd left vertex 2*r+1 iff r≤h
-- and a right even vertex 2*s iff h<s.
theorem even_nonadjacent_two_cuts (l r s : Nat) (hs : s ≤ l)
    (gap : 2*r+3 ≤ 2*s+1) :
    ∃ h k : Nat, h < k ∧ k ≤ l ∧ r ≤ h ∧ h ≤ s ∧ r ≤ k ∧ k ≤ s := by
  exact ⟨r,r+1,by omega,by omega,by omega,by omega,by omega,by omega⟩

theorem odd_nonadjacent_two_cuts (l r s : Nat) (hs : s ≤ l)
    (gap : 2*r+1+3 ≤ 2*s) :
    ∃ h k : Nat, h < k ∧ k < l ∧ r ≤ h ∧ h < s ∧ r ≤ k ∧ k < s := by
  exact ⟨r,r+1,by omega,by omega,by omega,by omega,by omega,by omega⟩

theorem unique_left_even (l r : Nat) (hr : r ≤ l) :
    (∀ h : Nat, h ≤ l → r ≤ h → h = l) ↔ r = l := by
  constructor
  · intro f; exact f r hr (Nat.le_refl r)
  · intro e h h1 h2; omega

theorem unique_right_even (l s : Nat) (hs : s ≤ l) :
    (∀ h : Nat, h ≤ l → h ≤ s → h = 0) ↔ s = 0 := by
  constructor
  · intro f; exact f s hs (Nat.le_refl s)
  · intro e h h1 h2; omega

theorem direct_path_unique (l : Nat) : (∀ h : Nat, h ≤ l → h = 0) ↔ l = 0 := by
  constructor
  · intro f; exact f l (Nat.le_refl l)
  · intro e h hh; omega

-- For all added chords joining a fixed pair of preference classes, a
-- witness that omits either complete class survives every chord at once.
theorem cross_class_safe {V : Type} (P Q : V → Prop) (I : V → Prop)
    (h : (∀ x, P x → ¬ I x) ∨ (∀ x, Q x → ¬ I x)) :
    ∀ x y, P x → Q y → ¬ (I x ∧ I y) := by
  intro x y hx hy hi
  cases h with
  | inl hp => exact hp x hx hi.1
  | inr hq => exact hq y hy hi.2

-- The one-loss count rules out a K4 subdivision plus one K2 unless
-- its K2 edge itself is good; two K2s are already too costly.
theorem near_count (mu p : Nat) (h : 2*mu+1 ≤ 2*mu+2-p) : p ≤ 1 := by omega

end EdgeKENear139

#print axioms EdgeKENear139.intact_score
#print axioms EdgeKENear139.even_score
#print axioms EdgeKENear139.even_eq
#print axioms EdgeKENear139.odd_score
#print axioms EdgeKENear139.odd_eq
#print axioms EdgeKENear139.even_nonadjacent_two_cuts
#print axioms EdgeKENear139.odd_nonadjacent_two_cuts
#print axioms EdgeKENear139.unique_left_even
#print axioms EdgeKENear139.unique_right_even
#print axioms EdgeKENear139.direct_path_unique
#print axioms EdgeKENear139.cross_class_safe
#print axioms EdgeKENear139.near_count
