import Std

namespace AffineMixed65

/-- The arithmetic underlying balance of any list of binary pairs. -/
def wbit (b : Bool) : Nat := if b then 1 else 0

def weight (l : List (Bool × Bool)) : Nat :=
  l.foldr (fun p s => wbit p.1 + wbit p.2 + s) 0

def active (l : List (Bool × Bool)) : Nat :=
  l.foldr (fun p s => (if p.1 == p.2 then 1 else 0) + s) 0

def activeOnes (l : List (Bool × Bool)) : Nat :=
  l.foldr (fun p s => (if p.1 && p.2 then 1 else 0) + s) 0

theorem weight_identity (l : List (Bool × Bool)) :
    weight l + active l = l.length + 2 * activeOnes l := by
  induction l with
  | nil => rfl
  | cons p l ih =>
    rcases p with ⟨a,b⟩
    cases a <;> cases b <;> simp [weight, active, activeOnes, wbit, List.foldr] at * <;> omega

theorem balance_parity (l : List (Bool × Bool)) (h : weight l = l.length) :
    active l % 2 = 0 ∧ activeOnes l % 2 = (active l / 2) % 2 := by
  have hw := weight_identity l
  omega

/-- In a complementary partition, either side inherits every translation
    invariance of the other side.  No finite-field assumptions are needed. -/
theorem complement_invariance {A : Type} (P Q : A → Bool) (t : A → A)
    (hc : ∀ x, P x = !Q x) (hi : ∀ x, Q (t x) = Q x) :
    ∀ x, P (t x) = P x := by
  intro x
  rw [hc (t x), hi x, hc x]

/-- The same side is invariant under compositions of the two translations. -/
theorem composed_invariance {A : Type} (P Q : A → Bool) (t u : A → A)
    (hc : ∀ x, P x = !Q x) (ht : ∀ x, P (t x) = P x)
    (hu : ∀ x, Q (u x) = Q x) : ∀ x, P (t (u x)) = P x := by
  intro x
  rw [ht, complement_invariance P Q u hc hu x]

/-- Cardinality of the union of two eight-element affine flats follows from
    the bound on their intersection.  The geometric bound is proved in prose. -/
theorem two_flat_union (a b c u : Nat) (ha : a = 8) (hb : b = 8)
    (hc : c ≤ 4) (hu : u+c=a+b) : 12 ≤ u := by omega

#print axioms weight_identity
#print axioms balance_parity
#print axioms complement_invariance
#print axioms composed_invariance
#print axioms two_flat_union
end AffineMixed65
