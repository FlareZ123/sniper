import Std
import Std.Tactic.Omega

open Finset

universe u
variable {V : Type u} [DecidableEq V]

/-- If A and B are disjoint sides, and N is a set of Delta distinct
    neighbours of a vertex in A, then A has at most |A union B|-Delta
    vertices. -/
theorem side_card_bound
    (A B N : Finset V) (Delta : Nat)
    (hdisj : Disjoint A B)
    (hN : N ⊆ B)
    (hNcard : N.card = Delta) :
    A.card ≤ (A ∪ B).card - Delta := by
  have hsum : (A ∪ B).card = A.card + B.card :=
    Finset.card_union_of_disjoint hdisj
  have hle : Delta ≤ B.card := by
    calc
      Delta = N.card := hNcard.symm
      _ ≤ B.card := Finset.card_le_card hN
  omega

/-- In a bipartition, a vertex on side B has all its neighbours in A.
    Therefore a vertex whose degree exceeds |A| cannot lie in B. -/
theorem high_degree_forced_left
    (A B : Finset V) (Nbrs : V → Finset V)
    (r d : Nat) (v : V)
    (hcover : A ∪ B = Finset.univ)
    (hA : A.card ≤ r + 1)
    (hNbr : v ∈ B → Nbrs v ⊆ A)
    (hdeg : (Nbrs v).card = d)
    (hlarge : r + 1 < d) :
    v ∈ A := by
  by_contra hnot
  have hvUnion : v ∈ A ∪ B := by
    rw [hcover]
    exact Finset.mem_univ v
  have hvB : v ∈ B := (Finset.mem_union.mp hvUnion).resolve_left hnot
  have hcard : (Nbrs v).card ≤ A.card := Finset.card_le_card (hNbr hvB)
  omega

/-- If u has degree n-1-r, the side containing u has at most r+1 vertices. -/
theorem max_degree_side_bound
    [Fintype V]
    (A B N : Finset V) (r : Nat)
    (hdisj : Disjoint A B)
    (hcover : A ∪ B = Finset.univ)
    (hN : N ⊆ B)
    (hNcard : N.card = Fintype.card V - 1 - r) :
    A.card ≤ r + 1 := by
  have hsum : A.card + B.card = Fintype.card V := by
    have h := Finset.card_union_of_disjoint hdisj
    rw [hcover] at h
    simpa using h.symm
  have hle : Fintype.card V - 1 - r ≤ B.card := by
    rw [← hNcard]
    exact Finset.card_le_card hN
  omega
