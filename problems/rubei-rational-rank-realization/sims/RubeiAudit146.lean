import RankTwoRational88

/-!
Agent 146 independent semantic bridges for the frozen Agent 88 certificate.

The source import is the exact file with Git blob
d6e380f8df53883adfa7a90713349849d2a32936.  This file does not use a
finite enumeration of rational values: the factorization and obstruction
statements universally quantify their entries and factors.

The equivalence of field matrix rank <= 2 with a two-column factorization,
and the existence of the real golden-ratio root, are standard linear
algebra / real analysis bridges still stated in the review, not asserted
as formalized by this file.
-/

namespace RubeiAudit146
open RankTwoRational88

-- Type checks against independently supplied propositions, including all
-- matrix entries and all six indices, rather than only fixed constants.
example : ∀ a : Rat, a^2 ≠ 5 := no_rat_sqrt_five
example : ∀ x y z w : Rat,
    x*z = -1 → x+w = 1 → y+z = 1 → y*w = -1 → False :=
  four_star_scalar_obstruction
example : ∀ M : Fin 4 → Fin 4 → Rat,
    (∀ i j, (box i j).1 ≤ M i j ∧ M i j ≤ (box i j).2) →
    (∀ i j k a b c, det3 M i j k a b c = 0) → False :=
  no_rational_completion
example : ∀ i j k a b c : Fin 4, det3 witness i j k a b c = (0 : Quad) :=
  witness_rankLE2

-- Literal display order: row then column. The tuples are lower/upper
-- endpoints; no nonpoint or equality constraint has been silently changed.
theorem literal_box_rows :
    List.ofFn (fun i : Fin 4 => List.ofFn (fun j : Fin 4 => box i j)) =
      [[(1,1),(0,0),(-2,2),(1,1)],
       [(0,0),(1,1),(1,1),(-2,2)],
       [(-2,2),(1,1),(0,0),(1,1)],
       [(1,1),(-2,2),(1,1),(0,0)]] := by decide

-- The determinant identity behind the rank convention. It holds over
-- every commutative ring, without order or a characteristic assumption.
theorem factor_two_minors_zero {K : Type} [Lean.Grind.CommRing K]
    (M : Mat4 K) (u v s t : Fin 4 → K)
    (h : ∀ i j, M i j = u i * s j + v i * t j) : RankLE2 M := by
  intro i j k a b c
  simp only [det3, h]
  grind

-- In particular, there is no rational factorization of any matrix in the
-- literal interval box as the product of a 4x2 and a 2x4 matrix.
theorem no_rational_two_factorization (M : Mat4 Rat) (hM : InBox M)
    (u v s t : Fin 4 → Rat)
    (h : ∀ i j, M i j = u i * s j + v i * t j) : False := by
  exact no_rational_completion M hM (factor_two_minors_zero M u v s t h)

-- Independent symbolic witness: x is any root of x^2-x-1 over a
-- commutative ring. The four-star shape is represented directly.
def shape {K : Type} [Lean.Grind.CommRing K] (x y z w : K) : Mat4 K :=
  fun i j => match i.val, j.val with
  | 0,0 => 1 | 0,1 => 0 | 0,2 => z | 0,_ => 1
  | 1,0 => 0 | 1,1 => 1 | 1,2 => 1 | 1,_ => w
  | 2,0 => x | 2,1 => 1 | 2,2 => 0 | 2,_ => 1
  | _,0 => 1 | _,1 => y | _,2 => 1 | _,_ => 0

def leftA {K : Type} [Lean.Grind.CommRing K] (x : K) (i : Fin 4) : K :=
  match i.val with | 0 => 1 | 1 => 0 | 2 => x | _ => 1
def leftB {K : Type} [Lean.Grind.CommRing K] (x : K) (i : Fin 4) : K :=
  match i.val with | 0 => 0 | 1 => 1 | 2 => 1 | _ => x
def rightA {K : Type} [Lean.Grind.CommRing K] (x : K) (j : Fin 4) : K :=
  match j.val with | 0 => 1 | 1 => 0 | 2 => 1-x | _ => 1
def rightB {K : Type} [Lean.Grind.CommRing K] (x : K) (j : Fin 4) : K :=
  match j.val with | 0 => 0 | 1 => 1 | 2 => 1 | _ => 1-x

theorem root_shape_factorization {K : Type} [Lean.Grind.CommRing K]
    (x : K) (hx : x*x = x+1) : ∀ i j : Fin 4,
    shape x x (1-x) (1-x) i j =
      leftA x i * rightA x j + leftB x i * rightB x j := by
  intro i j
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  have hj : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases hi with rfl | rfl | rfl | rfl <;>
    rcases hj with rfl | rfl | rfl | rfl <;>
    simp only [shape, leftA, leftB, rightA, rightB] <;> grind

theorem root_shape_minors_zero {K : Type} [Lean.Grind.CommRing K]
    (x : K) (hx : x*x = x+1) : RankLE2 (shape x x (1-x) (1-x)) := by
  exact factor_two_minors_zero _ (leftA x) (leftB x) (rightA x) (rightB x)
    (root_shape_factorization x hx)

theorem root_shape_anchor_det {K : Type} [Lean.Grind.CommRing K]
    (x : K) :
    shape x x (1-x) (1-x) 0 0 * shape x x (1-x) (1-x) 1 1 -
      shape x x (1-x) (1-x) 0 1 * shape x x (1-x) (1-x) 1 0 = 1 := by
  simp only [shape]
  grind

-- The same interval box over an ordered ring, expressed independently by
-- its displayed lower and upper matrices. Rational specialization is
-- proved equivalent to the author's literal InBox definition.
def InDisplayedBox {K : Type} [Lean.Grind.CommRing K] [LE K]
    (M : Mat4 K) : Prop :=
  ∀ i j, shape (-2) (-2) (-2) (-2) i j ≤ M i j ∧
    M i j ≤ shape 2 2 2 2 i j

theorem literal_box_endpoints : ∀ i j : Fin 4,
    box i j = (shape (-2 : Rat) (-2) (-2) (-2) i j,
      shape (2 : Rat) 2 2 2 i j) := by decide

theorem source_box_equivalence (M : Mat4 Rat) :
    InDisplayedBox M ↔ InBox M := by
  simp only [InDisplayedBox, InBox, literal_box_endpoints]

theorem root_shape_in_displayed_box {K : Type} [Lean.Grind.CommRing K]
    [LE K] [LT K] [Std.IsLinearOrder K] [Std.LawfulOrderLT K]
    [Lean.Grind.OrderedRing K]
    (x : K) (hlo : 1 ≤ x) (hhi : x ≤ 2) :
    InDisplayedBox (shape x x (1-x) (1-x)) := by
  intro i j
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  have hj : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases hi with rfl | rfl | rfl | rfl <;>
    rcases hj with rfl | rfl | rfl | rfl <;>
    simp [shape] <;> grind

theorem root_gives_exact_rank_two_witness {K : Type} [Lean.Grind.CommRing K]
    [LE K] [LT K] [Std.IsLinearOrder K] [Std.LawfulOrderLT K]
    [Lean.Grind.OrderedRing K]
    (x : K) (hx : x*x = x+1) (hlo : 1 ≤ x) (hhi : x ≤ 2) :
    ∃ M : Mat4 K, InDisplayedBox M ∧ RankLE2 M ∧
      M 0 0 * M 1 1 - M 0 1 * M 1 0 = 1 := by
  exact ⟨shape x x (1-x) (1-x), root_shape_in_displayed_box x hlo hhi,
    root_shape_minors_zero x hx, root_shape_anchor_det x⟩

#print axioms literal_box_rows
#print axioms factor_two_minors_zero
#print axioms no_rational_two_factorization
#print axioms root_shape_factorization
#print axioms root_shape_minors_zero
#print axioms root_shape_anchor_det
#print axioms literal_box_endpoints
#print axioms source_box_equivalence
#print axioms root_shape_in_displayed_box
#print axioms root_gives_exact_rank_two_witness
end RubeiAudit146
