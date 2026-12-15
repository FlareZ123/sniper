import Std

namespace CodedSelector146

structure Coord where
  target : Bool
  rival : Bool
  evaluation : Bool
  weight : Nat

abbrev Pattern := List Coord

def atTarget : Pattern → Pattern
  | [] => []
  | t :: ts => { t with evaluation := t.target } :: atTarget ts
def atRival : Pattern → Pattern
  | [] => []
  | t :: ts => { t with evaluation := t.rival } :: atRival ts

def distance : Pattern → Nat
  | [] => 0
  | t :: ts => (if t.target != t.rival then t.weight else 0) + distance ts

def valuation : Pattern → Nat
  | [] => 0
  | t :: ts => (if t.target != t.rival && t.evaluation == t.target then t.weight else 0) + valuation ts

def scalar (p : Nat) : Pattern → Nat
  | [] => 1
  | t :: ts => (if t.target != t.rival && t.evaluation == t.target then p ^ t.weight else 1) * scalar p ts

theorem target_valuation (ts : Pattern) : valuation (atTarget ts) = distance ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih => simp [atTarget, valuation, distance, ih]

theorem rival_valuation (ts : Pattern) : valuation (atRival ts) = 0 := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    cases t with
    | mk b c x w => cases b <;> cases c <;> simp [atRival, valuation, ih]

theorem scalar_pow (p : Nat) (ts : Pattern) : scalar p ts = p ^ valuation ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    simp only [scalar, valuation, ih]
    split <;> simp [Nat.pow_add, *]

theorem rival_unit (p : Nat) (ts : Pattern) : scalar p (atRival ts) = 1 := by
  rw [scalar_pow, rival_valuation, Nat.pow_zero]

theorem target_divisible (p m : Nat) (ts : Pattern) (h : m ≤ distance ts) :
    p ^ m ∣ scalar p (atTarget ts) := by
  rw [scalar_pow, target_valuation]
  exact Nat.pow_dvd_pow p h

def relationsGcd (modulus : Nat) : List Nat → Nat
  | [] => modulus
  | x :: xs => Nat.gcd x (relationsGcd modulus xs)

theorem all_relations_zero (modulus : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, modulus ∣ x) : relationsGcd modulus xs = modulus := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx : modulus ∣ x := h x (by simp)
    have ht : ∀ y ∈ xs, modulus ∣ y := fun y hy => h y (by simp [hy])
    rw [relationsGcd, ih ht, Nat.gcd_eq_right hx]

theorem unit_relation (modulus : Nat) (xs : List Nat) (h : 1 ∈ xs) :
    relationsGcd modulus xs = 1 := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    simp only [List.mem_cons] at h
    rcases h with h | h
    · subst x; simp [relationsGcd]
    · rw [relationsGcd, ih h, Nat.gcd_one_right]

#print axioms target_valuation
#print axioms rival_valuation
#print axioms scalar_pow
#print axioms rival_unit
#print axioms target_divisible
#print axioms all_relations_zero
#print axioms unit_relation
end CodedSelector146
