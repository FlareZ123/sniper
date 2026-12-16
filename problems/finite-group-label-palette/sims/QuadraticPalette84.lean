import Std

set_option linter.unusedSimpArgs false

namespace QuadraticPalette84

/-- The number of selected unordered pairs among r selected incidences. -/
def pairs : Nat → Nat
  | 0 => 0
  | n+1 => pairs n + n

theorem pair_parity_high (n : Nat) : pairs n % 2 = (n/2)%2 := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [pairs]
    have hdiv : (n+1)/2 = n/2+n%2 := by omega
    rw [hdiv, Nat.add_mod (pairs n) n 2, ih, Nat.add_mod (n/2) (n%2) 2]
    simp

/-- Carry formula for the high bit; at fixed red parity the last term is constant. -/
theorem high_carry (b r : Nat) :
    ((b+r)/2)%2 = ((b/2)%2+(r/2)%2+(b%2)*(r%2))%2 := by
  have hb : b%2 = 0 ∨ b%2 = 1 := by omega
  have hr : r%2 = 0 ∨ r%2 = 1 := by omega
  rcases hb with hb | hb <;> rcases hr with hr | hr <;> simp only [hb,hr,Nat.zero_mul,Nat.one_mul,Nat.mul_zero,Nat.mul_one] <;> omega

/-- Either parity in a coordinate of capacity at least three has both high bits. -/
theorem full_coordinate (a p : Nat) (ha : 3≤a) (hp : p≤1) :
    p≤a ∧ p+2≤a ∧ p%2 = (p+2)%2 ∧ p%4 ≠ (p+2)%4 := by omega

abbrev Rel := List (Nat × Nat)
def plus : Rel := [(0,0),(1,1)]
def minus : Rel := [(0,1),(1,0)]
def g22 : Rel := [(0,1),(1,0),(1,2),(2,1)]
def addRel (A B : Rel) : Rel := A.flatMap fun a => B.map fun b => ((a.1+b.1)%4,(a.2+b.2)%4)
def has (A : Rel) (x y : Fin 4) : Bool := A.any fun a => a.1 == x.val && a.2 == y.val

/-- One positive direct pair plus the odd 2+2 group: exactly two missing pairs. -/
theorem odd_plus_exact : ∀ x y : Fin 4,
    has (addRel plus g22) x y = true ↔
    (x.val+y.val)%2=1 ∧ ¬((x.val=0 ∧ y.val=3) ∨ (x.val=3 ∧ y.val=0)) := by decide

/-- One negative direct pair plus the odd 2+2 group. -/
theorem odd_minus_exact : ∀ x y : Fin 4,
    has (addRel minus g22) x y = true ↔
    (x.val+y.val)%2=0 ∧ ¬((x.val=0 ∧ y.val=0) ∨ (x.val=3 ∧ y.val=3)) := by decide

/-- Even-degree exceptional shape 1: two odd 2+2 groups. -/
theorem even_two_groups_exact : ∀ x y : Fin 4,
    has (addRel g22 g22) x y = true ↔
    (x.val+y.val)%2=0 ∧ ¬(x.val=0 ∧ y.val=0) := by decide

/-- Even-degree exceptional shape 2: one odd 2+2 group and two opposite direct pairs. -/
theorem even_mixed_pairs_exact : ∀ x y : Fin 4,
    has (addRel (addRel plus minus) g22) x y = true ↔
    (x.val+y.val)%2=0 ∧ ¬(x.val=0 ∧ y.val=0) := by decide

/-- Tight even two-root exception: exactly two positive and two negative direct pairs. -/
theorem even_tight_exact : ∀ x y : Fin 4,
    has (addRel (addRel plus plus) (addRel minus minus)) x y = true ↔
    (x.val+y.val)%2=0 ∧ ¬(x.val=0 ∧ y.val=0) := by decide

end QuadraticPalette84

#print axioms QuadraticPalette84.pair_parity_high
#print axioms QuadraticPalette84.high_carry
#print axioms QuadraticPalette84.full_coordinate
#print axioms QuadraticPalette84.odd_plus_exact
#print axioms QuadraticPalette84.odd_minus_exact
#print axioms QuadraticPalette84.even_two_groups_exact
#print axioms QuadraticPalette84.even_mixed_pairs_exact
#print axioms QuadraticPalette84.even_tight_exact
