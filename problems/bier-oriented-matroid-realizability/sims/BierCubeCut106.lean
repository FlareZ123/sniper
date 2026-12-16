import Std

/-! Supporting finite/combinatorial lemmas for the Bier-sphere count.
    No oriented-matroid library or formalization is claimed. -/
namespace Bier106

def Cube : Nat → Type
  | 0 => Unit
  | n+1 => Bool × Cube n

def Adj : (n : Nat) → Cube n → Cube n → Prop
  | 0, _, _ => False
  | n+1, x, y => (x.1 ≠ y.1 ∧ x.2 = y.2) ∨ (x.1 = y.1 ∧ Adj n x.2 y.2)

/-- A function constant on cube edges is constant everywhere. -/
theorem cube_connected_const : ∀ (n : Nat) (f : Cube n → Bool),
    (∀ x y, Adj n x y → f x = f y) → ∀ x y, f x = f y := by
  intro n
  induction n with
  | zero =>
    intro f h x y
    cases x
    cases y
    rfl
  | succ n ih =>
    intro f h x y
    have hx : f x = f (y.1, x.2) := by
      by_cases e : x.1 = y.1
      · have he : x = (y.1, x.2) := Prod.ext e rfl
        exact congrArg f he
      · exact h x (y.1, x.2) (Or.inl ⟨e, rfl⟩)
    have ht : f (y.1, x.2) = f (y.1, y.2) :=
      ih (fun z => f (y.1, z)) (fun a b hab => h (y.1,a) (y.1,b) (Or.inr ⟨rfl,hab⟩)) x.2 y.2
    exact hx.trans (ht.trans (by cases y; rfl))

/-- Equality of edge cuts gives equality of the XOR on each edge. -/
theorem xor_edge (a b c d : Bool) (h : (a ≠ b) ↔ (c ≠ d)) :
    xor a c = xor b d := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all

def origin : (n : Nat) → Cube n
  | 0 => ()
  | n+1 => (false, origin n)

/-- Two subsets of a Boolean cube with the same cut agree or are complements. -/
theorem same_cut (n : Nat) (f g : Cube n → Bool)
    (h : ∀ x y, Adj n x y → ((f x ≠ f y) ↔ (g x ≠ g y))) :
    (∀ x, f x = g x) ∨ (∀ x, f x = !g x) := by
  let z := origin n
  have he : ∀ x y, xor (f x) (g x) = xor (f y) (g y) :=
    cube_connected_const n (fun x => xor (f x) (g x))
      (fun x y hxy => xor_edge (f x) (f y) (g x) (g y) (h x y hxy))
  cases hz : xor (f z) (g z) with
  | false =>
    left
    intro x
    have hh := he x z
    rw [hz] at hh
    cases hf : f x <;> cases hg : g x <;> simp_all
  | true =>
    right
    intro x
    have hh := he x z
    rw [hz] at hh
    cases hf : f x <;> cases hg : g x <;> simp_all

/-- An essential decreasing edge cannot also be increasing. -/
theorem essential_flip (a b : Bool) (hdec : b = true → a = true)
    (hinc : a = true → b = true) : a = b := by
  cases a <;> cases b <;> simp_all

#print axioms cube_connected_const
#print axioms same_cut
#print axioms essential_flip
end Bier106
