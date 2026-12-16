import Std

/- Exact ordered-field statements for the localized Gram construction.
   The multivariate Taylor representation, Markov bounds, semialgebraic
   finiteness and strict Putinar remain analytic ingredients. -/
namespace BHCLocalGram6
open Lean.Grind Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Finite weights, without a partition of unity assumption.
def weightSq : List R → R
  | [] => 0
  | w::ws => w*w + weightSq ws

def weightedEval (r : R) : List R → R
  | [] => 0
  | w::ws => w*w*r + weightedEval r ws

theorem weightedEval_eq (ws : List R) (r : R) :
    weightedEval r ws = weightSq ws * r := by
  induction ws with
  | nil => simp [weightedEval,weightSq]; grind
  | cons w ws ih => simp only [weightedEval,weightSq,ih]; grind

-- The auxiliary coordinates are 1-sum(w_i²) and r itself. No division
-- by inter-node distances appears in this exact Gram identity.
theorem localized_gram_identity (ws : List R) (r : R) :
    weightedEval r ws + (1-weightSq ws)*r = r := by
  rw [weightedEval_eq]; grind

-- Pairs (w_i,d_i²): the distance to the i-th node is bounded below
-- by the nearest-node squared distance, truncated at one.
def mass : List (R × R) → R
  | [] => 0
  | (w,_)::xs => w*w + mass xs

def weightedDist : List (R × R) → R
  | [] => 0
  | (w,d)::xs => w*w*d + weightedDist xs

theorem mass_nonneg (xs : List (R × R)) : 0 ≤ mass xs := by
  induction xs with
  | nil => simp [mass]
  | cons p xs ih =>
    rcases p with ⟨w,d⟩
    have hs : 0 ≤ w^2 := OrderedRing.sq_nonneg
    simp only [mass]; grind

theorem weightedDist_ge (xs : List (R × R)) (c : R)
    (h : ∀ p ∈ xs, c ≤ p.2) : c*mass xs ≤ weightedDist xs := by
  induction xs with
  | nil => simp [mass,weightedDist]; grind
  | cons p xs ih =>
    rcases p with ⟨w,d⟩
    have hd := h (w,d) (by simp)
    have hx : ∀ p ∈ xs, c ≤ p.2 := by intro p hp; exact h p (by simp [hp])
    have hw : 0 ≤ w*w := by have hs : 0 ≤ w^2 := OrderedRing.sq_nonneg; grind
    have hm := OrderedRing.mul_nonneg hw (show 0 ≤ d-c by grind)
    have hi := ih hx
    simp only [mass,weightedDist]
    grind

-- Uniform norm lower bound, valid for an arbitrary number of nodes
-- and arbitrary (possibly signed) cardinal polynomial evaluations.
theorem localized_norm_lower (xs : List (R × R)) (c r : R)
    (hc : 0 ≤ c) (hc1 : c ≤ 1) (h : ∀ p ∈ xs, c ≤ p.2) :
    c/4 ≤ weightedDist xs + (1-mass xs)*(1-mass xs) + r*r := by
  have hmass := mass_nonneg xs
  have hwd := weightedDist_ge xs c h
  have hwd0 : 0 ≤ weightedDist xs := by
    have hm := OrderedRing.mul_nonneg hc hmass
    grind
  have hs : 0 ≤ (1-mass xs)^2 := OrderedRing.sq_nonneg
  have hr : 0 ≤ r^2 := OrderedRing.sq_nonneg
  by_cases hm : (1:R)/2 ≤ mass xs
  · have hh := OrderedRing.mul_nonneg hc (show 0 ≤ mass xs-(1:R)/2 by grind)
    grind
  · have hp := OrderedRing.mul_nonneg (show 0 ≤ (1:R)/2-mass xs by grind)
      (show 0 ≤ (3:R)/2-mass xs by grind)
    grind

-- An arbitrary finite dot product and its exact scaled-coordinate identity.
def dot : List (R × R) → R
  | [] => 0
  | (a,b)::xs => a*b + dot xs

def dotScaled (w : R) : List (R × R) → R
  | [] => 0
  | (a,b)::xs => a*(w*b) + dotScaled w xs

theorem dotScaled_eq (w : R) (xs : List (R × R)) :
    dotScaled w xs = w*dot xs := by
  induction xs with
  | nil => simp [dot,dotScaled]; grind
  | cons p xs ih => rcases p with ⟨a,b⟩; simp only [dot,dotScaled,ih]; grind

-- h is any coordinate with vanishing zero jet, expressed by Taylor as
-- h=(X-z)^T V_h(X)(X-z). The pairs are entries of V_h(X)(X-z), X-z.
-- This is the syzygy w*h - sum_l coeff_l*q_l = 0 for q=w(X-z).
theorem local_syzygy (w h : R) (xs : List (R × R)) (ht : h=dot xs) :
    w*h-dotScaled w xs=0 := by
  rw [dotScaled_eq, ht]; grind

-- Sum of squares of all additional syzygy evaluations. At a node,
-- the basis syzygies give precisely the squared complement norm.
def sumSq : List R → R
  | [] => 0
  | a::xs => a*a+sumSq xs

theorem sumSq_nonneg (xs : List R) : 0 ≤ sumSq xs := by
  induction xs with
  | nil => simp [sumSq]
  | cons a xs ih =>
    have hs : 0 ≤ a^2 := OrderedRing.sq_nonneg
    simp only [sumSq]; grind

theorem sumSq_append (xs ys : List R) :
    sumSq (xs ++ ys)=sumSq xs+sumSq ys := by
  induction xs with
  | nil => simp [sumSq]; grind
  | cons a xs ih => simp only [List.cons_append,sumSq,ih]; grind

theorem node_penalty_lower (outside extra : List R) :
    sumSq outside ≤ sumSq (outside++extra) := by
  rw [sumSq_append]
  have h := sumSq_nonneg extra
  grind

-- Quantitative PSD penalty bridge for tangent/normal block norms.
-- The matrix eigenvalue decomposition is a separate linear algebra step.
theorem block_penalty_margin (b L ct u v : R)
    (hb : 0 < b) (hct : L+2*L*L/b+b/2 ≤ ct) :
    (b/2)*(u*u+v*v) ≤ b*u*u-2*L*u*v+(ct-L)*v*v := by
  have hs : 0 ≤ (b*u-2*L*v)^2 := OrderedRing.sq_nonneg
  have hv : 0 ≤ v*v := by have h : 0 ≤ v^2 := OrderedRing.sq_nonneg; grind
  have hm := OrderedRing.mul_nonneg (show 0 ≤ ct-L-2*L*L/b-b/2 by grind) hv
  have hcross : 0 ≤ (b/2)*u*u-2*L*u*v+(2*L*L/b)*v*v := by
    have he : 2*b*((b/2)*u*u-2*L*u*v+(2*L*L/b)*v*v) = (b*u-2*L*v)^2 := by grind
    by_cases hgood : 0 ≤ (b/2)*u*u-2*L*u*v+(2*L*L/b)*v*v
    · exact hgood
    · have hpos : 0 < 2*b := by grind
      have hp := OrderedRing.mul_pos hpos (show 0 < -((b/2)*u*u-2*L*u*v+(2*L*L/b)*v*v) by grind)
      have heNeg : 2*b*(-((b/2)*u*u-2*L*u*v+(2*L*L/b)*v*v)) = -(b*u-2*L*v)^2 := by grind
      rw [heNeg] at hp
      grind
  grind

-- Scalar Fejer-damping bridge: W is the normalized window value and
-- m is its positive length as a field element. The polynomial window
-- construction proves 0<=W<=1 and u² W<=m^-2 separately.
theorem window_damping (u W m : R) (hu : 0 ≤ u) (hW : 0 ≤ W) (hW1 : W ≤ 1)
    (hm : 0 < m) (hwindow : m*m*u*u*W ≤ 1) :
    m*u*W*W ≤ 1 := by
  have hmu : 0 ≤ m*u := OrderedRing.mul_nonneg (by grind) hu
  have hWsq : 0 ≤ W*W := by have hs : 0 ≤ W^2 := OrderedRing.sq_nonneg; grind
  have hWsq1 : W*W ≤ 1 := by
    have hp := OrderedRing.mul_nonneg (show 0 ≤ 1-W by grind) (show 0 ≤ 1+W by grind)
    grind
  by_cases h : m*u ≤ 1
  · have hp := OrderedRing.mul_nonneg (show 0 ≤ 1-m*u by grind) hWsq
    grind
  · have hp := OrderedRing.mul_nonneg (show 0 ≤ m*u-1 by grind) (OrderedRing.mul_nonneg hmu hW)
    have hw := OrderedRing.mul_nonneg (show 0 ≤ 1-W by grind) (OrderedRing.mul_nonneg hmu hW)
    grind

#print axioms weightedEval_eq
#print axioms localized_gram_identity
#print axioms mass_nonneg
#print axioms weightedDist_ge
#print axioms localized_norm_lower
#print axioms dotScaled_eq
#print axioms local_syzygy
#print axioms sumSq_nonneg
#print axioms sumSq_append
#print axioms node_penalty_lower
#print axioms block_penalty_margin
#print axioms window_damping
end BHCLocalGram6
