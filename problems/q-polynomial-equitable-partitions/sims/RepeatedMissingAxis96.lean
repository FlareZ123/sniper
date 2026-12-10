import Std

set_option warningAsError true

namespace RepeatedMissingAxis96

def PairEq (a b c d : Nat) : Prop :=
  (a = c ∧ b = d) ∨ (a = d ∧ b = c)

/-- Crossing the first-departure top cut at a missing axis must be a
scalar-to-scalar two-step length jump avoiding the departure label. -/
theorem absent_top_cross (l h l' h' t : Nat)
    (hl : l ≤ h) (hh : h ≤ l+1) (hl' : l' ≤ h')
    (hh' : h' ≤ l'+1) (hlo : h < t) (hhi : t ≤ h')
    (hstep : h' ≤ h+2) (lstep : l' ≤ l+2)
    (havoid : h' ≠ t) (lavoid : l' ≠ t) :
    h = t-1 ∧ l = h ∧ h' = t+1 ∧ l' = h' := by omega

/-- Under separation of label one from labels two and three, a
first-supported state stripped into grades at most three stays first;
for a mixed source the target is exactly the mixed first state. -/
theorem stripped_mixed (a b c l h : Nat)
    (hab : a ≠ b) (hac : a ≠ c)
    (hl : 1 ≤ l) (hmin : l ≤ 2) (hle : l ≤ h) (hex : h ≤ l+1)
    (hp : PairEq a b (if l=1 then a else b)
      (if h=1 then a else if h=2 then b else c)) :
    l=1 ∧ h=2 := by
  have hL : l=1 ∨ l=2 := by omega
  have hH : h=1 ∨ h=2 ∨ h=3 := by omega
  rcases hL with hL | hL <;> rcases hH with hH | hH | hH <;>
    subst l <;> subst h <;> simp [PairEq] at hp ⊢ <;> omega

/-- A scalar first block whose lift is full by grade three must remain
scalar first under the same residue separation. -/
theorem scalar_lift (a b c l h : Nat)
    (hab : a ≠ b) (hac : a ≠ c)
    (hl : 1 ≤ l) (hle : l ≤ h) (hh : h ≤ 3)
    (hp : PairEq a a (if l=1 then a else if l=2 then b else c)
      (if h=1 then a else if h=2 then b else c)) :
    l=1 ∧ h=1 := by
  have hL : l=1 ∨ l=2 ∨ l=3 := by omega
  have hH : h=1 ∨ h=2 ∨ h=3 := by omega
  rcases hL with hL | hL | hL <;> rcases hH with hH | hH | hH <;>
    subst l <;> subst h <;> simp [PairEq] at hp ⊢ <;> omega

/-- Low-only projection and a high p-coordinate require length three.
Its residue pair forces the mixed state and the crossed pattern. -/
theorem low_component_high_lift (a b c e h : Nat)
    (_hab : a ≠ b) (hac : a ≠ c) (hl : 3 ≤ h) (hh : h ≤ 4)
    (hp : PairEq a b c (if h=3 then c else e)) :
    h=4 ∧ c=b ∧ e=a := by
  have hH : h=3 ∨ h=4 := by omega
  rcases hH with hH | hH <;> subst h <;> simp [PairEq] at hp ⊢ <;> omega

/-- Binary cross-coset within-layer constants cannot differ when the
outside part exceeds the inside part and the total valencies agree. -/
theorem equal_outside_digits (outside inside a b r s : Nat)
    (ho : inside < outside) (ha : a ≤ 1) (hb : b ≤ 1)
    (hr : r ≤ inside) (hs : s ≤ inside)
    (he : outside*a+r=outside*b+s) : a=b := by
  have hA : a=0 ∨ a=1 := by omega
  have hB : b=0 ∨ b=1 := by omega
  rcases hA with hA | hA <;> rcases hB with hB | hB <;>
    subst a <;> subst b <;> simp at he ⊢ <;> omega

/-- Odd cycles of reciprocal magnitudes force equality: the abstract
pairing is involutive, so iterating it an odd number of times equals
one application. -/
def iter {α : Type} (f : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => f (iter f n x)

theorem iter_even {α : Type} (f : α → α) (hf : ∀ x, f (f x)=x)
    (k : Nat) (x : α) : iter f (2*k) x=x := by
  induction k with
  | zero => rfl
  | succ k ih =>
      have he : 2*(k+1)=2*k+1+1 := by omega
      rw [he]
      simp only [iter, hf, ih]

theorem odd_involution_fixed {α : Type} (f : α → α)
    (hf : ∀ x, f (f x)=x) (k : Nat) (x : α)
    (h : iter f (2*k+1) x=x) : f x=x := by
  simpa only [iter, iter_even f hf] using h

#print axioms absent_top_cross
#print axioms stripped_mixed
#print axioms scalar_lift
#print axioms low_component_high_lift
#print axioms equal_outside_digits
#print axioms iter_even
#print axioms odd_involution_fixed
end RepeatedMissingAxis96
