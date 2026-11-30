import Std

/-!
# Odd-run bit-grid classification

Formalization of the two-dimensional bit-grid lemma used in
`constant-split-defect-agent49.md`, Section 4. The hypotheses encode the
incompatibility equations on every adjacent pair of same-side marks in two
odd runs. The conclusion says the grid has one of two orientations: every
row is constant (and row bases flip), or every row alternates (and row bases
stay fixed).

This file formalizes the grid classification only; the graph-theoretic
translation from absence of anchored switches to these equations remains
in the accompanying mathematical review.
-/

namespace OddRunGrid

def Grid (X : Nat -> Nat -> Bool) : Prop :=
  forall i j, X (i + 1) (j + 1) = !(X i j) ∧ X (i + 1) j = !(X i (j + 1))

def RowsConstant (X : Nat -> Nat -> Bool) : Prop :=
  forall i j, X i (j + 1) = X i j

def RowsAlternating (X : Nat -> Nat -> Bool) : Prop :=
  forall i j, X i (j + 1) = !(X i j)

theorem two_periodic {X : Nat -> Nat -> Bool} (h : Grid X) :
    forall i j, X i (j + 2) = X i j := by
  intro i j
  have h1 := (h i j).1
  have h2 := (h i (j + 1)).2
  calc
    X i (j + 2) = !(X (i + 1) (j + 1)) := by rw [h2]; simp
    _ = X i j := by rw [h1]; simp

theorem row_classification {X : Nat -> Nat -> Bool} (h : Grid X) :
    RowsConstant X ∨ RowsAlternating X := by
  have hp := two_periodic h
  by_cases h01 : X 0 1 = X 0 0
  · left
    have hzero : forall j, X 0 (j + 1) = X 0 j := by
      intro j
      induction j with
      | zero => exact h01
      | succ j ih =>
        have hper := hp 0 j
        calc
          X 0 (j + 2) = X 0 j := hper
          _ = X 0 (j + 1) := ih.symm
    intro i
    induction i with
    | zero => exact hzero
    | succ i ih =>
      intro j
      have hij := h i j
      calc
        X (i + 1) (j + 1) = !(X i j) := hij.1
        _ = !(X i (j + 1)) := by rw [ih j]
        _ = X (i + 1) j := by rw [hij.2]
  · right
    have hnot : X 0 1 = !(X 0 0) := by
      cases h0 : X 0 0 <;> cases h1 : X 0 1 <;> simp_all
    have hzero : forall j, X 0 (j + 1) = !(X 0 j) := by
      intro j
      induction j with
      | zero => exact hnot
      | succ j ih =>
        have hper := hp 0 j
        calc
          X 0 (j + 2) = X 0 j := hper
          _ = ! (X 0 (j + 1)) := by rw [ih]; simp
    intro i
    induction i with
    | zero => exact hzero
    | succ i ih =>
      intro j
      have hij := h i j
      calc
        X (i + 1) (j + 1) = !(X i j) := hij.1
        _ = X i (j + 1) := by rw [ih j]
        _ = !(X (i + 1) j) := by rw [hij.2]; simp

theorem grid_orientation {X : Nat -> Nat -> Bool} (h : Grid X) :
    (RowsConstant X ∧ forall i, X (i + 1) 0 = !(X i 0)) ∨
    (RowsAlternating X ∧ forall i, X (i + 1) 0 = X i 0) := by
  rcases row_classification h with hc | ha
  · left
    constructor
    · exact hc
    · intro i
      have hij := h i 0
      calc
        X (i + 1) 0 = !(X i 1) := hij.2
        _ = !(X i 0) := by rw [hc i 0]
  · right
    constructor
    · exact ha
    · intro i
      have hij := h i 0
      calc
        X (i + 1) 0 = !(X i 1) := hij.2
        _ = X i 0 := by rw [ha i 0]; simp

end OddRunGrid

#print axioms OddRunGrid.grid_orientation
