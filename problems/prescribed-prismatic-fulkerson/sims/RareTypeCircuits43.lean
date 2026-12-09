import Std

namespace RareTypeCircuits43
abbrev Colour := Bool × Bool

def bx (a b : Bool) : Bool := Bool.xor a b

def pairOK (e : Bool) (x y u v : Colour) : Prop :=
  x ≠ y ∧ u ≠ v ∧
  (if e then x ≠ u ∧ x ≠ v ∧ y ≠ u ∧ y ≠ v
   else (x = u ∧ y = v) ∨ (x = v ∧ y = u))

def aOK (r e : Bool) (x y u v : Bool) : Prop :=
  bx x y = !r ∧ bx u v = !r ∧ (if r then bx x u = e else True)

def bOK (r e : Bool) (x y u v : Colour) : Prop :=
  if r then bx x.2 y.2 = true ∧ bx u.2 v.2 = true
  else if x.1 == u.1 then bx x.2 u.2 = e ∧ bx y.2 v.2 = e
       else bx x.2 v.2 = e ∧ bx y.2 u.2 = e

-- All possible four-colour local boundary assignments, kernel checked.
set_option maxHeartbeats 0 in
theorem local_equiv : ∀ (r e : Bool) (x y u v : Colour),
    (pairOK e x y u v ∧ (x.1 == y.1) = r) ↔
    aOK r e x.1 y.1 u.1 v.1 ∧ bOK r e x y u v := by
  intro r e x y u v
  rcases x with ⟨x1,x2⟩; rcases y with ⟨y1,y2⟩
  rcases u with ⟨u1,u2⟩; rcases v with ⟨v1,v2⟩
  cases r <;> cases e <;> cases x1 <;> cases x2 <;> cases y1 <;> cases y2 <;>
    cases u1 <;> cases u2 <;> cases v1 <;> cases v2 <;> simp [pairOK,aOK,bOK,bx]

structure DLink where
  x : Nat
  y : Nat
  u : Nat
  v : Nat
  mark : Bool
  rare : Bool

def colour (a b : Nat → Bool) (i : Nat) : Colour := (a i,b i)

def full (a b : Nat → Bool) (d : DLink) : Prop :=
  pairOK d.mark (colour a b d.x) (colour a b d.y)
    (colour a b d.u) (colour a b d.v) ∧ (a d.x == a d.y) = d.rare

def first (a : Nat → Bool) (d : DLink) : Prop :=
  aOK d.rare d.mark (a d.x) (a d.y) (a d.u) (a d.v)

def second (a b : Nat → Bool) (d : DLink) : Prop :=
  bOK d.rare d.mark (colour a b d.x) (colour a b d.y)
    (colour a b d.u) (colour a b d.v)

-- Simultaneous local constraints on an arbitrary number of D links.
theorem global_equiv (ds : List DLink) (a b : Nat → Bool) :
    (∀ d ∈ ds, full a b d) ↔
    (∀ d ∈ ds, first a d) ∧ (∀ d ∈ ds, second a b d) := by
  constructor
  · intro h
    constructor <;> intro d hd
    · exact ((local_equiv d.rare d.mark _ _ _ _).mp (h d hd)).1
    · exact ((local_equiv d.rare d.mark _ _ _ _).mp (h d hd)).2
  · intro h d hd
    exact (local_equiv d.rare d.mark _ _ _ _).mpr ⟨h.1 d hd,h.2 d hd⟩

-- Global inversion of first bits preserves the selected second-bit equations.
theorem first_flip : ∀ r e x y u v : Bool,
    aOK r e (!x) (!y) (!u) (!v) ↔ aOK r e x y u v := by
  intro r e x y u v
  cases r <;> cases e <;> cases x <;> cases y <;> cases u <;> cases v <;> simp [aOK,bx]

set_option maxHeartbeats 0 in
theorem second_flip : ∀ (r e : Bool) (x y u v : Colour),
    bOK r e (!x.1,x.2) (!y.1,y.2) (!u.1,u.2) (!v.1,v.2) ↔
    bOK r e x y u v := by
  intro r e x y u v
  rcases x with ⟨x1,x2⟩; rcases y with ⟨y1,y2⟩
  rcases u with ⟨u1,u2⟩; rcases v with ⟨v1,v2⟩
  cases r <;> cases e <;> cases x1 <;> cases u1 <;> simp [bOK]

def advance (z : Bool) (marks : List Bool) : Bool :=
  marks.foldl bx z

theorem advance_flip (z : Bool) (marks : List Bool) :
    advance (!z) marks = !(advance z marks) := by
  induction marks generalizing z with
  | nil => rfl
  | cons w ws ih =>
    simp only [advance, List.foldl_cons] at *
    rw [show bx (!z) w = !(bx z w) by cases z <;> cases w <;> rfl]
    exact ih (bx z w)

theorem cycle_consistency (marks : List Bool) :
    (∃ z, advance z marks = z) ↔ advance false marks = false := by
  constructor
  · rintro ⟨z,h⟩
    cases z
    · exact h
    · have h' := advance_flip false marks
      simp only [Bool.not_false] at h'
      rw [h] at h'
      have hh := congrArg Bool.not h'
      simpa only [Bool.not_true, Bool.not_not] using hh.symm
  · intro h
    exact ⟨false,h⟩

theorem cycle_two_roots (marks : List Bool) (h : advance false marks = false) :
    ∀ z, advance z marks = z := by
  intro z
  cases z
  · exact h
  · have h' := advance_flip false marks
    simp only [Bool.not_false, h] at h'
    exact h'

#print axioms local_equiv
#print axioms global_equiv
#print axioms first_flip
#print axioms second_flip
#print axioms cycle_consistency
#print axioms cycle_two_roots
end RareTypeCircuits43
