import Std

/-! Finite rational algebra for the analytic-kernel continuation argument.
The real/complex analytic convergence and matrix positivity are not formalized. -/
namespace LocalKernelCritic

abbrev Weighted (X : Type) := X × Rat

def row (K : X → X → Rat) (p : Weighted X) : List (Weighted X) → Rat
  | [] => 0
  | q :: qs => p.2 * q.2 * K p.1 q.1 + row K p qs

def pairSum (K : X → X → Rat) : List (Weighted X) → List (Weighted X) → Rat
  | [], _ => 0
  | p :: ps, qs => row K p qs + pairSum K ps qs

def scale (c : Rat) (ps : List (Weighted X)) : List (Weighted X) :=
  ps.map fun p => (p.1, c * p.2)

def PositiveKernel (K : X → X → Rat) : Prop :=
  ∀ ps, 0 ≤ pairSum K ps ps

def pullback (K : X → X → Rat) (st : Y → List (Weighted X)) (a b : Y) : Rat :=
  pairSum K (st a) (st b)

def expand (st : Y → List (Weighted X)) : List (Weighted Y) → List (Weighted X)
  | [] => []
  | p :: ps => scale p.2 (st p.1) ++ expand st ps

theorem row_append (K : X → X → Rat) (p : Weighted X) (l r : List (Weighted X)) :
    row K p (l ++ r) = row K p l + row K p r := by
  induction l with
  | nil => simp [row, Rat.zero_add]
  | cons q qs ih => simp [row, ih, Rat.add_assoc]

theorem pair_append_left (K : X → X → Rat) (l r s : List (Weighted X)) :
    pairSum K (l ++ r) s = pairSum K l s + pairSum K r s := by
  induction l with
  | nil => simp [pairSum, Rat.zero_add]
  | cons p ps ih => simp [pairSum, ih, Rat.add_assoc]

theorem pair_append_right (K : X → X → Rat) (l r s : List (Weighted X)) :
    pairSum K l (r ++ s) = pairSum K l r + pairSum K l s := by
  induction l with
  | nil => simp [pairSum, Rat.zero_add]
  | cons p ps ih =>
    simp [pairSum, row_append, ih, Rat.add_assoc, Rat.add_comm, Rat.add_left_comm]

theorem row_scale_left (K : X → X → Rat) (c : Rat) (p : Weighted X)
    (qs : List (Weighted X)) :
    row K (p.1, c * p.2) qs = c * row K p qs := by
  induction qs with
  | nil => simp [row]
  | cons q qs ih => simp [row, ih, Rat.mul_assoc, Rat.mul_add]

theorem row_scale_right (K : X → X → Rat) (c : Rat) (p : Weighted X)
    (qs : List (Weighted X)) :
    row K p (scale c qs) = c * row K p qs := by
  induction qs with
  | nil => simp [row, scale]
  | cons q qs ih =>
    change p.2 * (c * q.2) * K p.1 q.1 + row K p (scale c qs) =
      c * (p.2 * q.2 * K p.1 q.1 + row K p qs)
    rw [ih, Rat.mul_add]
    congr 1
    rw [← Rat.mul_assoc p.2 c q.2, Rat.mul_comm p.2 c, Rat.mul_assoc c p.2 q.2, Rat.mul_assoc]

theorem pair_scale_left (K : X → X → Rat) (c : Rat) (l r : List (Weighted X)) :
    pairSum K (scale c l) r = c * pairSum K l r := by
  induction l with
  | nil => simp [pairSum, scale]
  | cons p ps ih =>
    simp only [scale, List.map_cons, pairSum]
    rw [row_scale_left, ← scale, ih, Rat.mul_add]

theorem pair_scale_right (K : X → X → Rat) (c : Rat) (l r : List (Weighted X)) :
    pairSum K l (scale c r) = c * pairSum K l r := by
  induction l with
  | nil => simp [pairSum]
  | cons p ps ih => simp [pairSum, row_scale_right, ih, Rat.mul_add]

theorem pair_nil_right (K : X → X → Rat) (l : List (Weighted X)) :
    pairSum K l [] = 0 := by
  induction l with
  | nil => rfl
  | cons p ps ih => simp [pairSum, row, ih, Rat.zero_add]

theorem row_expand_right (K : X → X → Rat) (st : Y → List (Weighted X))
    (p : Weighted Y) (r : List (Weighted Y)) :
    pairSum K (scale p.2 (st p.1)) (expand st r) = row (pullback K st) p r := by
  induction r with
  | nil =>
    simp [expand, row, pair_nil_right]
  | cons q qs ih =>
    rw [expand, pair_append_right, pair_scale_left, pair_scale_right, ih, row]
    simp [pullback, Rat.mul_assoc]

theorem pullback_identity (K : X → X → Rat) (st : Y → List (Weighted X))
    (l r : List (Weighted Y)) :
    pairSum K (expand st l) (expand st r) = pairSum (pullback K st) l r := by
  induction l with
  | nil => simp [expand, pairSum]
  | cons p ps ih => rw [expand, pair_append_left, row_expand_right, ih, pairSum]

/-- Every finite stencil congruence of a positive kernel is positive.
Lists may contain repeated labels, as in finite-difference stencils. -/
theorem positive_stencil (K : X → X → Rat) (st : Y → List (Weighted X))
    (h : PositiveKernel K) : PositiveKernel (pullback K st) := by
  intro l
  rw [← pullback_identity]
  exact h (expand st l)

/-- Pointwise nonnegativity tests for a scalar kernel are included. -/
theorem positive_diagonal (K : X → X → Rat) (h : PositiveKernel K) (x : X) :
    0 ≤ K x x := by
  have hh := h [(x, 1)]
  simpa [pairSum, row, Rat.one_mul, Rat.add_zero] using hh

#print axioms pullback_identity
#print axioms positive_stencil
#print axioms positive_diagonal
end LocalKernelCritic
