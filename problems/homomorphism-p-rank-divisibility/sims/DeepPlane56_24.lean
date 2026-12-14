import Std

namespace DeepPlane56_24

-- A class-two orbit module with one common translation image: three block
-- coordinates plus a central coordinate. These are basis-level identities.
abbrev Vec := Fin 4 → Fin 3

def basis (i : Fin 4) : Vec := fun j => if i = j then 1 else 0

def dt (v : Vec) : Vec := fun i =>
  match i.val with
  | 0 => v 2 - v 0
  | 1 => v 0 - v 1
  | 2 => v 1 - v 2
  | _ => 0

def db (a b c : Fin 3) (v : Vec) : Vec := fun i =>
  if i = 3 then a*v 0 + b*v 1 + c*v 2 else 0

def gen (g : Fin 3) (v : Vec) : Vec :=
  match g.val with
  | 0 => dt v
  | 1 => db 1 2 0 v
  | _ => db 0 1 2 v

-- In the sum-zero base model, every triple product in the augmentation
-- generators annihilates each basis vector. Linearity gives I^3 W = 0.
theorem sumZeroTriple : ∀ (a b c : Fin 3) (i j : Fin 4),
    gen a (gen b (gen c (basis i))) j = 0 := by decide

-- In the full base model, the triple product can be the central basis line.
theorem fullTriple : ∀ j : Fin 4,
    db 1 0 0 (dt (dt (basis 0))) j = basis 3 j := by decide

-- All cyclic IA differences agree only in the sum-zero plane.
theorem iaSumZero : ∀ a b c : Fin 3,
    a-b = b-c → b-c = c-a → a+b+c = 0 := by decide

-- The cyclic sum is orthogonal to each generator for the alternating
-- form with cyclic pair entries 1, reverse entries -1.
def beta (i j : Fin 3) : Fin 3 :=
  if i = j then 0 else if j = i + 1 then 1 else 2

theorem cyclicSumRadical : ∀ j : Fin 3,
    beta 0 j + beta 1 j + beta 2 j = 0 := by decide

-- The exceptional full-base automorphism commutation relation forces
-- another translation vector to lie in the same projective line if the
-- first central character is nonzero.
theorem commutingTranslations : ∀ (a b : Fin 3) (u v : Fin 3 → Fin 3),
    a ≠ 0 → (∀ i, a * v i = b * u i) →
    (∀ i, v i = 0) ∨ (∀ i, v i = u i) ∨ (∀ i, v i = -u i) := by
  have scalar : ∀ a b : Fin 3, a ≠ 0 → ∃ k : Fin 3,
      ∀ u v : Fin 3, a*v = b*u → v=k*u := by decide
  intro a b u v ha h
  obtain ⟨k,hk⟩ := scalar a b ha
  have kcases : k = 0 ∨ k = 1 ∨ k = 2 := by omega
  have z : ∀ x : Fin 3, (0 : Fin 3)*x = 0 := by decide
  have o : ∀ x : Fin 3, (1 : Fin 3)*x = x := by decide
  have t : ∀ x : Fin 3, (2 : Fin 3)*x = -x := by decide
  rcases kcases with rfl | rfl | rfl
  · exact Or.inl (fun i => (hk (u i) (v i) (h i)).trans (z _))
  · exact Or.inr (Or.inl (fun i => (hk (u i) (v i) (h i)).trans (o _)))
  · exact Or.inr (Or.inr (fun i => (hk (u i) (v i) (h i)).trans (t _)))

-- When a nonzero character of the full wreath group vanishes on the
-- coset core, its restriction to the translation base is proportional to
-- coordinate sum. Diagonal translations have character zero.
theorem diagonalCharacter : ∀ a b : Fin 3, a*b+a*b+a*b=0 := by decide

-- Normal regular C3^2 model: each degree >= 3 monomial in the truncated
-- polynomial ring contains X and two more factors.
theorem highMonomial : ∀ (i j : Fin 3), 3 ≤ i.val+j.val →
    1 ≤ i.val ∧ 2 ≤ i.val-1+j.val := by decide

-- Exact bound from the A117 incidence: with h medium roots, q medium
-- central-cube nonroots, m low maximizers, l other low roots, n nonroots,
-- the normalized coefficient is at most 37/39 of N B0.
theorem incidence (N h q m l n : Nat)
    (part : N = h+m+l+n) (small : 9*(h+q) ≤ N)
    (edges : 4*m ≤ 9*n+18*q) :
    39*(9*h+3*m+l) ≤ 111*N := by omega

theorem thresholdStrict (N : Nat) (hn : 0 < N) : 111*N < 117*N := by omega

#print axioms sumZeroTriple
#print axioms fullTriple
#print axioms iaSumZero
#print axioms cyclicSumRadical
#print axioms commutingTranslations
#print axioms diagonalCharacter
#print axioms highMonomial
#print axioms incidence
#print axioms thresholdStrict
end DeepPlane56_24
