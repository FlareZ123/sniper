import Std

/-! Residue and count core of the pure primitive-W2 lane.
Graph/Fourier, unit replacement and sheet-projection bounds are analytic. -/
namespace PureResidue42

def samePair {R : Type} (x y u v : R) : Prop :=
  (x=u ∧ y=v) ∨ (x=v ∧ y=u)

/-- Comparing a mixed first block (1,2) to a coatom whose pair contains
one high grade forces that high residue to join a low residue. -/
theorem high_joins_low {R : Type} (a b c u : R)
    (h : samePair a b u c) : c=a ∨ c=b := by
  rcases h with h | h
  · exact Or.inr h.2.symm
  · exact Or.inl h.1.symm

/-- A residue pair with a low entry in L and high entry in C, L != C,
cannot have both eigenvalue labels low. -/
theorem low_pair_not_cross {R : Type} (l c : R) (hne : l ≠ c)
    (h : samePair l l l c) : False := by
  rcases h with h | h
  · exact hne h.2
  · exact hne h.1

/-- Additive separability with two zero off-diagonal entries and a
positive opposite corner contradicts nonnegative multiplicities. -/
theorem low_rectangle (c00 c01 c10 c11 : Nat)
    (h : c00+c11=c01+c10) (h01 : c01=0) (h10 : c10=0)
    (h11 : c11>0) : False := by omega

/-- The anchored slice supplies the rectangle identity from the two
other class counts, each constant in one of the two directions. -/
theorem class_rectangle (a0 a1 b0 b1 c00 c01 c10 c11 : Nat)
    (h00 : a0+b0+c00=2) (h01 : a0+b1+c01=2)
    (h10 : a1+b0+c10=2) (h11 : a1+b1+c11=2) :
    c00+c11=c01+c10 := by omega

/-- A prime separating grade 3 from grades 4,5 must have grade 3 on
the coatom missing that prime, and grade 4 on the other two coatoms.
Two distinct exceptional primes are impossible. -/
theorem at_most_one_exception (b : Fin 3 -> Nat) (ex : Fin 3 -> Prop)
    (h : ∀ p : Fin 3, ex p -> b p = 3 ∧ ∀ q : Fin 3, q ≠ p -> b q = 4) :
    ∀ p q : Fin 3, p ≠ q -> ex p -> ex q -> False := by
  intro p q hpq hp hq
  have h3 := (h p hp).1
  have h4 := (h q hq).2 p hpq
  omega

/-- Ordered sheet-1 residue equalities on the terminal cube. -/
theorem top_chain {R : Type} (r : Nat -> R)
    (h65 : r 6 = r 5) (h54 : r 5 = r 4) (h43 : r 4 = r 3) :
    r 6 = r 3 ∧ r 5 = r 3 ∧ r 4 = r 3 := by
  exact ⟨h65.trans (h54.trans h43), h54.trans h43, h43⟩

/-- For d=5, after identifying 4~5, a degree-three/four coatom pair
on the sheet-1 coordinate yields the exceptional-prime restrictions. -/
theorem exceptional_coatom {R : Type} (r : Nat -> R) (b : Nat)
    (hb : b=3 ∨ b=4) (hne : r 3 ≠ r 4) :
    (r b = r 3 -> b=3) ∧ (r b = r 4 -> b=4) := by
  rcases hb with rfl | rfl
  · exact ⟨fun _ => rfl, fun h => False.elim (hne h)⟩
  · exact ⟨fun h => False.elim (hne h.symm), fun _ => rfl⟩

#print axioms high_joins_low
#print axioms low_pair_not_cross
#print axioms low_rectangle
#print axioms class_rectangle
#print axioms at_most_one_exception
#print axioms top_chain
#print axioms exceptional_coatom
end PureResidue42
