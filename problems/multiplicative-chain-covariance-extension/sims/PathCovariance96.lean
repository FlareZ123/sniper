import Std

/-!
Arbitrary-length path covariance positivity over linearly ordered commutative
rings.  An edge (s,y) appends vertex value y with doubled covariance s from
the preceding vertex.  Thus Q is exactly sum x_i^2 + sum s_i*x_i*x_(i+1).

The SOS identity is an arbitrary-ring polynomial identity, including the
defect term (1-s_i^2)*x_(i+1)^2.  For s_i^2 <= 1, Q is nonnegative and
vanishes exactly when all vertex values vanish.  This handles positive or negative unit weights,
zero edges and all smaller edge magnitudes without division.

The conversion of a literal divisibility chain with quotient support
{4,6} or {4,6,9} into disjoint paths is not formalized in this file.
-/

namespace PathCovariance96

variable {R : Type} [Lean.Grind.CommRing R]

def pathQ (x : R) : List (R × R) → R
  | [] => x * x
  | (s, y) :: es => x * x + s * x * y + pathQ y es

def finalVertex (x : R) : List (R × R) → R
  | [] => x
  | (_, y) :: es => finalVertex y es

def squareEnergy (x : R) : List (R × R) → R
  | [] => 0
  | (s, y) :: es => (x + s * y) * (x + s * y) + squareEnergy y es

def defectEnergy : List (R × R) → R
  | [] => 0
  | (s, y) :: es => (1 - s * s) * (y * y) + defectEnergy es

def AllZero (x : R) : List (R × R) → Prop
  | [] => x = 0
  | (_, y) :: es => x = 0 ∧ AllZero y es

theorem allZero_iff (x : R) (es : List (R × R)) :
    AllZero x es ↔ x = 0 ∧ ∀ p, p ∈ es → p.2 = 0 := by
  induction es generalizing x with
  | nil => simp [AllZero]
  | cons p es ih =>
    rcases p with ⟨s, y⟩
    simp only [AllZero, ih]
    constructor
    · rintro ⟨hx, hy, ht⟩
      refine ⟨hx, ?_⟩
      intro p hp
      rcases List.mem_cons.mp hp with he | he
      · subst p; exact hy
      · exact ht p he
    · rintro ⟨hx, h⟩
      refine ⟨hx, h (s,y) (by simp), ?_⟩
      intro p hp
      exact h p (List.mem_cons_of_mem _ hp)

theorem path_sos_identity (x : R) (es : List (R × R)) :
    2 * pathQ x es = x * x + finalVertex x es * finalVertex x es +
      squareEnergy x es + defectEnergy es := by
  induction es generalizing x with
  | nil => simp only [pathQ, finalVertex, squareEnergy, defectEnergy]; grind
  | cons p es ih =>
    rcases p with ⟨s, y⟩
    have h := ih y
    simp only [pathQ, finalVertex, squareEnergy, defectEnergy]
    grind

theorem pathQ_zero_of_allZero (x : R) (es : List (R × R))
    (h : AllZero x es) : pathQ x es = 0 := by
  induction es generalizing x with
  | nil =>
    change x = 0 at h
    simp only [pathQ, h]
    grind
  | cons p es ih =>
    rcases p with ⟨s, y⟩
    obtain ⟨hx, ht⟩ := h
    have hy := ih y ht
    simp only [pathQ, hx, hy]
    grind

section Ordered

variable [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R]

def BoundedEdges (es : List (R × R)) : Prop :=
  ∀ p, p ∈ es → p.1 * p.1 ≤ 1

theorem square_nonnegative (x : R) : 0 ≤ x * x := by
  simpa only [Lean.Grind.Semiring.pow_two] using
    (Lean.Grind.OrderedRing.sq_nonneg (a := x))

theorem square_positive (x : R) (hx : x ≠ 0) : 0 < x * x := by
  simpa only [Lean.Grind.Semiring.pow_two] using
    (Lean.Grind.OrderedRing.sq_pos (a := x) hx)

theorem squareEnergy_nonnegative (x : R) (es : List (R × R)) :
    0 ≤ squareEnergy x es := by
  induction es generalizing x with
  | nil => simp only [squareEnergy]; grind
  | cons p es ih =>
    rcases p with ⟨s, y⟩
    have h₁ := square_nonnegative (x + s * y)
    have h₂ := ih y
    simp only [squareEnergy]
    grind

theorem defectEnergy_nonnegative (es : List (R × R)) (h : BoundedEdges es) :
    0 ≤ defectEnergy es := by
  induction es with
  | nil => simp only [defectEnergy]; grind
  | cons p es ih =>
    rcases p with ⟨s, y⟩
    have hs := h (s,y) (by simp)
    have ht : BoundedEdges es := by
      intro q hq
      exact h q (List.mem_cons_of_mem _ hq)
    have hc : 0 ≤ 1 - s * s := by grind
    have hprod := Lean.Grind.OrderedRing.mul_nonneg hc (square_nonnegative y)
    have hi := ih ht
    simp only [defectEnergy]
    grind

theorem leading_square_bound (x : R) (es : List (R × R)) (h : BoundedEdges es) :
    x * x ≤ 2 * pathQ x es := by
  have he := path_sos_identity x es
  have hl := square_nonnegative (finalVertex x es)
  have hs := squareEnergy_nonnegative x es
  have hd := defectEnergy_nonnegative es h
  grind

theorem path_nonnegative (x : R) (es : List (R × R)) (h : BoundedEdges es) :
    0 ≤ pathQ x es := by
  have hb := leading_square_bound x es h
  have hx := square_nonnegative x
  grind

theorem zero_leading_vertex (x : R) (es : List (R × R))
    (h : BoundedEdges es) (hq : pathQ x es = 0) : x = 0 := by
  by_cases hx : x = 0
  · exact hx
  · have hb := leading_square_bound x es h
    have hp := square_positive x hx
    grind

theorem pathQ_zero_implies_allZero (x : R) (es : List (R × R))
    (h : BoundedEdges es) (hq : pathQ x es = 0) : AllZero x es := by
  induction es generalizing x with
  | nil => exact zero_leading_vertex x [] h hq
  | cons p es ih =>
    rcases p with ⟨s, y⟩
    have hx := zero_leading_vertex x ((s,y)::es) h hq
    have ht : BoundedEdges es := by
      intro q hq'
      exact h q (List.mem_cons_of_mem _ hq')
    have hqt : pathQ y es = 0 := by
      simp only [pathQ, hx] at hq
      grind
    exact ⟨hx, ih y ht hqt⟩

theorem path_zero_iff (x : R) (es : List (R × R)) (h : BoundedEdges es) :
    pathQ x es = 0 ↔ x = 0 ∧ ∀ p, p ∈ es → p.2 = 0 := by
  rw [← allZero_iff]
  exact ⟨pathQ_zero_implies_allZero x es h, pathQ_zero_of_allZero x es⟩

theorem path_positive_iff (x : R) (es : List (R × R)) (h : BoundedEdges es) :
    0 < pathQ x es ↔ ¬ (x = 0 ∧ ∀ p, p ∈ es → p.2 = 0) := by
  have hn := path_nonnegative x es h
  have hz := path_zero_iff x es h
  grind

end Ordered

#print axioms path_sos_identity
#print axioms path_nonnegative
#print axioms path_zero_iff
#print axioms path_positive_iff

end PathCovariance96
