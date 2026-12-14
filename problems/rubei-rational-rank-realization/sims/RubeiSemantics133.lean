import Lean

/-!
Independent semantic checks for Rubei's rational rank question, by Agent133.
This file does not use a custom axiom, sorry, native_decide, or an assumed
matrix-rank conclusion. The matrix rank content is expressed directly through
row independence, explicit kernel equations, vanishing minors, and factorization.
The generic algebraic theorems below hold over every commutative ring.
-/
namespace RubeiSemantics133

abbrev Matrix (R : Type) (m n : Nat) := Fin m → Fin n → R

def mulVec23 (A : Matrix Rat 2 3) (v : Fin 3 → Rat) (i : Fin 2) : Rat :=
  A i 0 * v 0 + A i 1 * v 1 + A i 2 * v 2

-- Source Corollary 7(2): k=1, selected row 1 and columns 1,2, in one-based notation.
def sourceA (i : Fin 2) (j : Fin 3) : Rat :=
  if i = 0 then (if j = 0 then 1 else 0)
  else (if j = 1 then 1 else 0)

def selectedCofactor (A : Matrix Rat 2 3) (j : Fin 3) : Rat :=
  if j = 0 then (-1)^1 * A 0 1
  else if j = 1 then (-1)^2 * A 0 0
  else 0

def sourceV : Fin 3 → Rat := selectedCofactor sourceA

def RowsIndependent (A : Matrix Rat 2 3) : Prop :=
  ∀ a b : Rat, (∀ j : Fin 3, a * A 0 j + b * A 1 j = 0) → a = 0 ∧ b = 0

theorem source_cofactor_literal : sourceV 0 = 0 ∧ sourceV 1 = 1 ∧ sourceV 2 = 0 := by
  simp [sourceV,selectedCofactor,sourceA] <;> grind

theorem source_full_product : mulVec23 sourceA sourceV 0 = 0 ∧ mulVec23 sourceA sourceV 1 = 1 := by
  simp [mulVec23,sourceV,selectedCofactor,sourceA] <;> grind

theorem source_product_nonzero : ¬ (∀ i : Fin 2, mulVec23 sourceA sourceV i = 0) := by
  intro h
  have h1 := h 1
  have hp := source_full_product.2
  grind

theorem source_rows_independent : RowsIndependent sourceA := by
  intro a b h
  have h0 := h 0
  have h1 := h 1
  simp [sourceA] at h0 h1
  grind

theorem source_third_column_zero : ∀ i : Fin 2, sourceA i 2 = 0 := by decide

theorem source_kernel_exact (v : Fin 3 → Rat) :
    (∀ i : Fin 2, mulVec23 sourceA v i = 0) ↔ v 0 = 0 ∧ v 1 = 0 := by
  constructor
  · intro h
    have h0 := h 0
    have h1 := h 1
    simp [sourceA,mulVec23] at h0 h1
    grind
  · intro h i
    have hi : i = 0 ∨ i = 1 := by omega
    rcases hi with rfl | rfl <;> simp [mulVec23,sourceA,h.1,h.2] <;> grind

theorem source_kernel_line (v : Fin 3 → Rat) :
    (∀ i : Fin 2, mulVec23 sourceA v i = 0) ↔
    ∃ t : Rat, ∀ j : Fin 3, v j = if j = 2 then t else 0 := by
  rw [source_kernel_exact]
  constructor
  · intro h
    refine ⟨v 2,?_⟩
    intro j
    have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
    rcases hj with rfl | rfl | rfl <;> simp [h.1,h.2]
  · rintro ⟨t,h⟩
    have h0 := h 0
    have h1 := h 1
    simp at h0 h1
    grind

theorem source_corollary7_2_counterexample :
    RowsIndependent sourceA ∧ (3 > 2 ∧ 2 ≥ 1) ∧
    sourceV = selectedCofactor sourceA ∧
    ¬ (∀ i : Fin 2, mulVec23 sourceA sourceV i = 0) := by
  exact ⟨source_rows_independent,by decide,rfl,source_product_nonzero⟩

abbrev Mat4 (R : Type) := Matrix R 4 4

def det3 {R : Type} [Add R] [Sub R] [Mul R] (M : Mat4 R)
    (i j k a b c : Fin 4) : R :=
  M i a * (M j b * M k c - M j c * M k b) -
  M i b * (M j a * M k c - M j c * M k a) +
  M i c * (M j a * M k b - M j b * M k a)

def RankLE2 {R : Type} [Zero R] [Add R] [Sub R] [Mul R] (M : Mat4 R) : Prop :=
  ∀ i j k a b c : Fin 4, det3 M i j k a b c = 0

def Anchor {R : Type} [Zero R] [OfNat R 1] (M : Mat4 R) : Prop :=
  M 0 0 = 1 ∧ M 0 1 = 0 ∧ M 1 0 = 0 ∧ M 1 1 = 1

def RowSpanTwo {R : Type} [Add R] [Mul R] (M : Mat4 R) : Prop :=
  ∀ i j : Fin 4, M i j = M i 0 * M 0 j + M i 1 * M 1 j

theorem rankTwoProduct_minors_zero {R : Type} [Lean.Grind.CommRing R]
    (u v a b : Fin 4 → R) :
    RankLE2 (fun i j => u i * a j + v i * b j) := by
  intro i j k x y z
  unfold det3
  grind

theorem rowSpanTwo_implies_minors_zero {R : Type} [Lean.Grind.CommRing R]
    (M : Mat4 R) (h : RowSpanTwo M) : RankLE2 M := by
  have eqM : M = fun i j => M i 0 * M 0 j + M i 1 * M 1 j := by
    funext i j
    exact h i j
  rw [eqM]
  exact rankTwoProduct_minors_zero _ _ _ _

theorem anchor_minors_imply_rowSpanTwo {R : Type} [Lean.Grind.CommRing R]
    (M : Mat4 R) (ha : Anchor M) (hr : RankLE2 M) : RowSpanTwo M := by
  intro i j
  have h := hr 0 1 i 0 1 j
  rcases ha with ⟨h00,h01,h10,h11⟩
  simp [det3,h00,h01,h10,h11] at h
  grind

theorem anchor_minors_iff_rowSpanTwo {R : Type} [Lean.Grind.CommRing R]
    (M : Mat4 R) (ha : Anchor M) : RankLE2 M ↔ RowSpanTwo M := by
  exact ⟨anchor_minors_imply_rowSpanTwo M ha,rowSpanTwo_implies_minors_zero M⟩

def pattern {R : Type} [Zero R] [OfNat R 1] (x y z w : R) (i j : Fin 4) : R :=
  if i = 0 then (if j = 0 then 1 else if j = 1 then 0 else if j = 2 then z else 1)
  else if i = 1 then (if j = 0 then 0 else if j = 1 then 1 else if j = 2 then 1 else w)
  else if i = 2 then (if j = 0 then x else if j = 1 then 1 else if j = 2 then 0 else 1)
  else (if j = 0 then 1 else if j = 1 then y else if j = 2 then 1 else 0)

def FourConstraints {R : Type} [Lean.Grind.CommRing R] (x y z w : R) : Prop :=
  x*z = -1 ∧ x+w = 1 ∧ y+z = 1 ∧ y*w = -1

theorem pattern_anchor {R : Type} [Lean.Grind.CommRing R] (x y z w : R) :
    Anchor (pattern x y z w) := by simp [Anchor,pattern]

theorem pattern_minors_imply_constraints {R : Type} [Lean.Grind.CommRing R]
    (x y z w : R) (h : RankLE2 (pattern x y z w)) : FourConstraints x y z w := by
  have h22 := h 0 1 2 0 1 2
  have h23 := h 0 1 2 0 1 3
  have h32 := h 0 1 3 0 1 2
  have h33 := h 0 1 3 0 1 3
  simp [det3,pattern] at h22 h23 h32 h33
  unfold FourConstraints
  grind

theorem pattern_constraints_imply_factorization {R : Type} [Lean.Grind.CommRing R]
    (x y z w : R) (h : FourConstraints x y z w) : RowSpanTwo (pattern x y z w) := by
  intro i j
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  have hj : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases h with ⟨h1,h2,h3,h4⟩
  rcases hi with rfl | rfl | rfl | rfl <;>
    rcases hj with rfl | rfl | rfl | rfl <;>
    simp [pattern] <;> grind

theorem pattern_minors_iff_constraints {R : Type} [Lean.Grind.CommRing R]
    (x y z w : R) : RankLE2 (pattern x y z w) ↔ FourConstraints x y z w := by
  constructor
  · exact pattern_minors_imply_constraints x y z w
  · intro h
    exact rowSpanTwo_implies_minors_zero _ (pattern_constraints_imply_factorization x y z w h)

-- This is the complete algebraic classification of the four unknown entries.
theorem constraints_iff_golden_normal_form {R : Type} [Lean.Grind.CommRing R]
    (x y z w : R) : FourConstraints x y z w ↔
    y = x ∧ z = 1-x ∧ w = 1-x ∧ x*x-x-1=0 := by
  unfold FourConstraints
  constructor <;> intro h <;> rcases h with ⟨h1,h2,h3,h4⟩ <;> grind

theorem pattern_minors_iff_golden_normal_form {R : Type} [Lean.Grind.CommRing R]
    (x y z w : R) : RankLE2 (pattern x y z w) ↔
    y = x ∧ z = 1-x ∧ w = 1-x ∧ x*x-x-1=0 := by
  exact (pattern_minors_iff_constraints x y z w).trans (constraints_iff_golden_normal_form x y z w)

theorem minors_force_sqrt_five {R : Type} [Lean.Grind.CommRing R]
    (x y z w : R) (h : RankLE2 (pattern x y z w)) : (2*x-1)^2=5 := by
  have hq := (pattern_minors_iff_golden_normal_form x y z w).mp h
  rcases hq with ⟨_,_,_,hq⟩
  grind

theorem pattern_two_rows_independent {R : Type} [Lean.Grind.CommRing R]
    (x y z w a b : R)
    (h : ∀ j : Fin 4, a * pattern x y z w 0 j + b * pattern x y z w 1 j = 0) :
    a = 0 ∧ b = 0 := by
  have h0 := h 0
  have h1 := h 1
  simp [pattern] at h0 h1
  grind

-- Ordered-field part: this is conditional on a supplied square root s of 5.
-- It is NOT a construction of the real numbers or a proof that such an s exists.
section OrderedWitness
variable {R : Type} [Lean.Grind.Field R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R]

def goldenPattern (s : R) : Mat4 R :=
  pattern ((1+s)/2) ((1+s)/2) ((1-s)/2) ((1-s)/2)

def intervalBox (i j : Fin 4) : R × R :=
  if (i = 0 ∧ j = 2) ∨ (i = 1 ∧ j = 3) ∨
     (i = 2 ∧ j = 0) ∨ (i = 3 ∧ j = 1) then (-2,2)
  else if (i = 0 ∧ j = 0) ∨ (i = 0 ∧ j = 3) ∨
          (i = 1 ∧ j = 1) ∨ (i = 1 ∧ j = 2) ∨
          (i = 2 ∧ j = 1) ∨ (i = 2 ∧ j = 3) ∨
          (i = 3 ∧ j = 0) ∨ (i = 3 ∧ j = 2) then (1,1)
  else (0,0)

def InIntervalBox (M : Mat4 R) : Prop :=
  ∀ i j : Fin 4, (intervalBox i j).1 ≤ M i j ∧ M i j ≤ (intervalBox i j).2

theorem golden_constraints (s : R) (hs : s*s=5) :
    FourConstraints ((1+s)/2) ((1+s)/2) ((1-s)/2) ((1-s)/2) := by
  unfold FourConstraints
  grind

theorem golden_rank_minors (s : R) (hs : s*s=5) : RankLE2 (goldenPattern s) := by
  exact (pattern_minors_iff_constraints _ _ _ _).mpr (golden_constraints s hs)

theorem golden_row_factorization (s : R) (hs : s*s=5) : RowSpanTwo (goldenPattern s) := by
  exact pattern_constraints_imply_factorization _ _ _ _ (golden_constraints s hs)

theorem golden_inside_literal_box (s : R) (hl : (2:R) < s) (hu : s < 3) :
    InIntervalBox (goldenPattern s) := by
  intro i j
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  have hj : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases hi with rfl | rfl | rfl | rfl <;>
    rcases hj with rfl | rfl | rfl | rfl <;>
    simp [intervalBox,goldenPattern,pattern] <;> grind

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R] in
theorem golden_two_rows_independent (s a b : R)
    (h : ∀ j : Fin 4, a * goldenPattern s 0 j + b * goldenPattern s 1 j = 0) :
    a = 0 ∧ b = 0 := by
  exact pattern_two_rows_independent _ _ _ _ _ _ h

theorem ordered_witness_certificate (s : R) (hs : s*s=5)
    (hl : (2:R) < s) (hu : s < 3) :
    InIntervalBox (goldenPattern s) ∧ Anchor (goldenPattern s) ∧
    RankLE2 (goldenPattern s) ∧ RowSpanTwo (goldenPattern s) ∧
    (∀ a b : R, (∀ j : Fin 4, a * goldenPattern s 0 j + b * goldenPattern s 1 j = 0) →
      a = 0 ∧ b = 0) := by
  exact ⟨golden_inside_literal_box s hl hu,pattern_anchor _ _ _ _,golden_rank_minors s hs,
    golden_row_factorization s hs,golden_two_rows_independent s⟩

end OrderedWitness

#print axioms source_cofactor_literal
#print axioms source_full_product
#print axioms source_rows_independent
#print axioms source_kernel_exact
#print axioms source_kernel_line
#print axioms source_corollary7_2_counterexample
#print axioms rankTwoProduct_minors_zero
#print axioms rowSpanTwo_implies_minors_zero
#print axioms anchor_minors_imply_rowSpanTwo
#print axioms anchor_minors_iff_rowSpanTwo
#print axioms pattern_minors_imply_constraints
#print axioms pattern_constraints_imply_factorization
#print axioms pattern_minors_iff_constraints
#print axioms constraints_iff_golden_normal_form
#print axioms pattern_minors_iff_golden_normal_form
#print axioms minors_force_sqrt_five
#print axioms pattern_two_rows_independent
#print axioms golden_constraints
#print axioms golden_rank_minors
#print axioms golden_row_factorization
#print axioms golden_inside_literal_box
#print axioms golden_two_rows_independent
#print axioms ordered_witness_certificate
end RubeiSemantics133
