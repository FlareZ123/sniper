import Std

/-
A finite counterexample to the claimed equivalence between:
  (i) three pairwise-disjoint predecessors A,B,C with A,B <= E and C <= F;
  (ii) the actual lower-rank pair condition, which requires A,B to be
       disjoint from the endpoint F itself.

The source pair inequality requires the two predecessors of E to avoid F.
A predecessor C of F is not a substitute for F.
-/

def E : Nat × Nat := (4, 5)
def F : Nat × Nat := (2, 6)
def A : Nat × Nat := (3, 4)
def B : Nat × Nat := (1, 2)
def C : Nat × Nat := (0, 5)

def componentwiseLE (p q : Nat × Nat) : Prop :=
  p.1 ≤ q.1 ∧ p.2 ≤ q.2

def disjoint2 (p q : Nat × Nat) : Prop :=
  p.1 ≠ q.1 ∧ p.1 ≠ q.2 ∧ p.2 ≠ q.1 ∧ p.2 ≠ q.2

theorem triple_admissible_but_not_pair_admissible :
    componentwiseLE A E ∧ componentwiseLE B E ∧ componentwiseLE C F ∧
    disjoint2 A B ∧ disjoint2 A C ∧ disjoint2 B C ∧ ¬ disjoint2 B F := by
  constructor
  · unfold componentwiseLE A E
    omega
  constructor
  · unfold componentwiseLE B E
    omega
  constructor
  · unfold componentwiseLE C F
    omega
  constructor
  · unfold disjoint2 A B
    omega
  constructor
  · unfold disjoint2 A C
    omega
  constructor
  · unfold disjoint2 B C
    omega
  · intro h
    unfold disjoint2 B F at h
    omega

#eval (A, B, C, E, F)
