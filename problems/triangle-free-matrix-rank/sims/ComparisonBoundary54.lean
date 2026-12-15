import Std
set_option autoImplicit false
set_option warningAsError true

namespace ComparisonGrid

def Point (l : Nat) := Fin (l+1) → Nat

def Boundary {l : Nat} (x : Point l) : Prop := ∃ i, x i = 0

def AEdge {l : Nat} (x y : Point l) : Prop :=
  x 0 ≠ y 0 ∧ ∀ i : Fin (l+1), 0 < i.val → y i < x i

def BEdge {l : Nat} (x y : Point l) : Prop :=
  x 0 = y 0 ∧ ∃ j : Fin (l+1), 0 < j.val ∧
    (∀ i : Fin (l+1), 0 < i.val → i.val < j.val → y i < x i) ∧
    x j < y j ∧ (∀ i : Fin (l+1), j.val < i.val → x i = y i)

def Edge {l : Nat} (x y : Point l) : Prop := AEdge x y ∨ BEdge x y

def TailLT {l : Nat} (x y : Point l) : Prop :=
  ∃ j : Fin (l+1), 0 < j.val ∧ x j < y j ∧
    ∀ i : Fin (l+1), j.val < i.val → x i = y i

theorem tail_irrefl {l : Nat} (x : Point l) : ¬ TailLT x x := by
  rintro ⟨j, _, hj, _⟩
  omega

theorem tail_trans {l : Nat} {x y z : Point l}
    (hxy : TailLT x y) (hyz : TailLT y z) : TailLT x z := by
  obtain ⟨j, hj0, hj, hjtail⟩ := hxy
  obtain ⟨k, hk0, hk, hktail⟩ := hyz
  rcases Nat.lt_trichotomy j.val k.val with h | h | h
  · refine ⟨k, hk0, ?_, ?_⟩
    · rw [hjtail k h]
      exact hk
    · intro i hi
      exact (hjtail i (by omega)).trans (hktail i hi)
  · have hEq : j = k := Fin.ext h
    subst k
    exact ⟨j, hj0, Nat.lt_trans hj hk, fun i hi => (hjtail i hi).trans (hktail i hi)⟩
  · refine ⟨j, hj0, ?_, ?_⟩
    · rw [← hktail j h]
      exact hj
    · intro i hi
      exact (hjtail i hi).trans (hktail i (by omega))

theorem a_source_zero {l : Nat} {x y : Point l} (hx : Boundary x)
    (h : AEdge x y) : x 0 = 0 := by
  obtain ⟨i, hi⟩ := hx
  by_cases h0 : i.val = 0
  · have he : i = 0 := Fin.ext (by simpa using h0)
    simpa [he] using hi
  · have hlt := h.2 i (by omega)
    omega

def BoundaryLT {l : Nat} (x y : Point l) : Prop :=
  (x 0 = 0 ∧ y 0 ≠ 0) ∨ ((x 0 = 0 ↔ y 0 = 0) ∧ TailLT x y)

theorem boundary_irrefl {l : Nat} (x : Point l) : ¬ BoundaryLT x x := by
  rintro (⟨h, hn⟩ | ⟨_, ht⟩)
  · exact hn h
  · exact tail_irrefl x ht

theorem boundary_trans {l : Nat} {x y z : Point l}
    (hxy : BoundaryLT x y) (hyz : BoundaryLT y z) : BoundaryLT x z := by
  rcases hxy with ⟨hx, hy⟩ | ⟨hxy, htxy⟩
  · rcases hyz with ⟨hy', _⟩ | ⟨hyz, _⟩
    · exact False.elim (hy hy')
    · exact Or.inl ⟨hx, fun hz => hy (hyz.mpr hz)⟩
  · rcases hyz with ⟨hy, hz⟩ | ⟨hyz, htyz⟩
    · exact Or.inl ⟨hxy.mpr hy, hz⟩
    · exact Or.inr ⟨hxy.trans hyz, tail_trans htxy htyz⟩

theorem boundary_edge {l : Nat} {x y : Point l}
    (hx : Boundary x) (h : Edge x y) : BoundaryLT x y := by
  rcases h with ha | hb
  · have hz := a_source_zero hx ha
    exact Or.inl ⟨hz, fun hy => ha.1 (hz.trans hy.symm)⟩
  · obtain ⟨he, j, hj0, _, hj, hjtail⟩ := hb
    exact Or.inr ⟨by rw [he], ⟨j, hj0, hj, hjtail⟩⟩

inductive Walk {α : Type} (R : α → α → Prop) : α → α → Prop where
  | step {x y : α} : R x y → Walk R x y
  | cons {x y z : α} : R x y → Walk R y z → Walk R x z

def BoundaryPoint (l : Nat) := {x : Point l // Boundary x}

def RestrictedEdge {l : Nat} (x y : BoundaryPoint l) : Prop := Edge x.val y.val

theorem boundary_walk {l : Nat} {x y : BoundaryPoint l}
    (h : Walk RestrictedEdge x y) : BoundaryLT x.val y.val := by
  induction h with
  | step h => exact boundary_edge (Subtype.property _) h
  | cons h _ ih => exact boundary_trans (boundary_edge (Subtype.property _) h) ih

theorem boundary_no_cycle {l : Nat} (x : BoundaryPoint l) :
    ¬ Walk RestrictedEdge x x :=
  fun h => boundary_irrefl x.val (boundary_walk h)

-- Literal three-coordinate signed matrix, expanded in boundary orthants.
structure Triple where
  a : Nat
  b : Nat
  c : Nat

def ind (p : Prop) [Decidable p] : Int := if p then 1 else 0
def orth (u x : Triple) : Int := ind (u.a ≤ x.a ∧ u.b ≤ x.b ∧ u.c ≤ x.c)

def entry (x y : Triple) : Int :=
  ind (y.b < x.b ∧ y.c < x.c) +
    ind (y.a = x.a) * (ind (y.c = x.c) - ind (y.b < x.b))

theorem orthant_expansion (x y : Triple) :
    entry x y =
      orth ⟨0,y.b+1,y.c+1⟩ x
      + orth ⟨y.a,0,y.c⟩ x
      - orth ⟨y.a+1,0,y.c⟩ x
      - orth ⟨y.a,0,y.c+1⟩ x
      + orth ⟨y.a+1,0,y.c+1⟩ x
      - orth ⟨y.a,y.b+1,0⟩ x
      + orth ⟨y.a+1,y.b+1,0⟩ x := by
  simp only [entry, orth, ind, Nat.zero_le, true_and, and_true,
    Nat.succ_le_iff]
  by_cases ha : y.a = x.a <;> by_cases hb : y.b < x.b <;>
    by_cases hc : y.c = x.c <;> by_cases hd : y.c < x.c <;>
    by_cases he : y.a ≤ x.a <;> by_cases hf : y.a < x.a <;>
    by_cases hg : y.c ≤ x.c <;>
    simp [ha, hb, hc, hd, he, hf, hg] <;> omega


def triplePoint (x : Triple) : Point 2 := fun i =>
  if i.val = 0 then x.a else if i.val = 1 then x.b else x.c

theorem fin3_cases (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by
  have h : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 := by omega
  rcases h with h | h | h
  · exact Or.inl (Fin.ext h)
  · exact Or.inr (Or.inl (Fin.ext h))
  · exact Or.inr (Or.inr (Fin.ext h))

theorem triple_a_edge (x y : Triple) :
    AEdge (triplePoint x) (triplePoint y) ↔
    x.a ≠ y.a ∧ y.b < x.b ∧ y.c < x.c := by
  constructor
  · intro h
    exact ⟨h.1, h.2 1 (by decide), h.2 2 (by decide)⟩
  · rintro ⟨h, hb, hc⟩
    refine ⟨h, ?_⟩
    intro i hi
    rcases fin3_cases i with h0 | h1 | h2
    · subst i
      exact False.elim ((by decide : ¬ (0 < (0 : Fin 3).val)) hi)
    · subst i
      exact hb
    · subst i
      exact hc

theorem triple_b_edge (x y : Triple) :
    BEdge (triplePoint x) (triplePoint y) ↔
    x.a = y.a ∧ ((x.b < y.b ∧ x.c = y.c) ∨
      (y.b < x.b ∧ x.c < y.c)) := by
  constructor
  · rintro ⟨he, j, hj0, hjlow, hj, hjhigh⟩
    refine ⟨he, ?_⟩
    rcases fin3_cases j with h0 | h1 | h2
    · subst j
      exact False.elim ((by decide : ¬ (0 < (0 : Fin 3).val)) hj0)
    · subst j
      exact Or.inl ⟨hj, hjhigh 2 (by decide)⟩
    · subst j
      exact Or.inr ⟨hjlow 1 (by decide) (by decide), hj⟩
  · rintro ⟨he, h | h⟩
    · refine ⟨he, 1, by decide, ?_, h.1, ?_⟩
      · intro i hi hj
        change i.val < 1 at hj
        omega
      · intro i hi
        change 1 < i.val at hi
        have eq : i = 2 := Fin.ext (by change i.val = 2; omega)
        subst i
        exact h.2
    · refine ⟨he, 2, by decide, ?_, h.2, ?_⟩
      · intro i hi hj
        change i.val < 2 at hj
        have eq : i = 1 := Fin.ext (by change i.val = 1; omega)
        subst i
        exact h.1
      · intro i hi
        change 2 < i.val at hi
        omega

theorem entry_diag (x : Triple) : entry x x = 1 := by
  simp [entry, ind]

theorem entry_offdiag_support (x y : Triple) (hne : x ≠ y) :
    entry x y ≠ 0 ↔ Edge (triplePoint x) (triplePoint y) := by
  rw [Edge, triple_a_edge, triple_b_edge]
  have hn : ¬ (x.a = y.a ∧ x.b = y.b ∧ x.c = y.c) := by
    intro h
    apply hne
    cases x
    cases y
    simp_all
  have hEqA : (y.a = x.a) = (x.a = y.a) := propext eq_comm
  have hEqC : (y.c = x.c) = (x.c = y.c) := propext eq_comm
  simp only [entry, ind, hEqA, hEqC]
  by_cases ha : x.a = y.a <;> by_cases hb : y.b < x.b <;>
    by_cases hc : x.c = y.c <;> by_cases hd : y.c < x.c <;>
    by_cases he : x.b < y.b <;> by_cases hf : x.c < y.c <;>
    simp [ha, hb, hc, hd, he, hf] <;> omega

end ComparisonGrid
#print axioms ComparisonGrid.tail_trans
#print axioms ComparisonGrid.boundary_no_cycle
#print axioms ComparisonGrid.orthant_expansion
#print axioms ComparisonGrid.entry_diag
#print axioms ComparisonGrid.entry_offdiag_support
