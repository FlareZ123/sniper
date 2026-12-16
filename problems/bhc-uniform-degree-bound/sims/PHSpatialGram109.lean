import Std

/-! Algebraic cores of high-flat spatial localization and bounded Gram repair.
The analytic kernel estimates and real multivariate derivative bounds are
proved in the accompanying manuscript, not formalized here. -/
namespace PHSpatialGram109
open Lean.Grind Std
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- The quadratic square-root truncation cancels the cubic generator term.
theorem jet_cancel (a t : R) :
    t * (1-a*t-a^2*t^2/2)^2 = t-2*a*t^2+a^3*t^4+a^4*t^5/4 := by
  grind

-- Probability of zero successes and exactly one success, with arbitrary length.
def mass (xs : List R) : R × R :=
  match xs with
  | [] => (1,0)
  | x :: rest => let (z,o) := mass rest
                ((1-x)*z, x*z+(1-x)*o)

theorem mass_bound (xs : List R) (h : forall x, x ∈ xs -> 0 <= x /\ x <= 1) :
    0 <= (mass xs).1 /\ 0 <= (mass xs).2 /\ (mass xs).1+(mass xs).2 <= 1 := by
  induction xs with
  | nil => simp [mass]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : forall y, y ∈ xs -> 0 <= y /\ y <= 1 := by
      intro y hy
      exact h y (by simp [hy])
    obtain ⟨hz,ho,hzo⟩ := ih ht
    have h1 := OrderedRing.mul_nonneg (show 0 <= 1-x by grind) hz
    have h2 := OrderedRing.mul_nonneg hx.1 hz
    have h3 := OrderedRing.mul_nonneg (show 0 <= 1-x by grind) ho
    have h4 := OrderedRing.mul_nonneg hx.1 ho
    simp [mass]; grind

-- Exact squared weights consume no more mass than the original probabilities.
theorem weight_square (x : R) (h0 : 0 <= x) (h1 : x <= 1) :
    0 <= x^2 /\ x^2 <= x := by
  have h := OrderedRing.mul_nonneg h0 (show 0 <= 1-x by grind)
  have hs := OrderedRing.mul_nonneg h0 h0
  grind

theorem bad_mass (a c z : R) (ha : 0 <= a) (ha' : a <= 1)
    (hc : 0 <= c) (hz : 0 <= z) (h : a*(c+z) <= z/2) :
    z/2 <= (1-a)*z-a*c := by grind

-- Exact local Gram decomposition, with an arbitrary number of windows.
theorem gram_identity (r S u : R) (h : u=1-S) : S*r+u*r=r := by grind

theorem scaled_syzygy (D w h q : R) (he : q=D*w*h) (hD : D ≠ 0) :
    w*h-q/D=0 := by grind

-- Near a node, H0 has no cross block between its good block and complement.
-- X,Y,Z,A stand for squared norms of x,y,y-Ax, and the graph norm squared.
theorem local_block_penalty (X Y Z A b B K H : R)
    (hX : 0 <= X) (hY : 0 <= Y) (hZ : 0 <= Z) (hA : 0 <= A)
    (hb : 0 <= b) (hB : b <= B)
    (ht : Y <= 2*Z+2*A*X) (ha : 4*B*A <= b)
    (hK : 3*B <= K) (hH : b*X-B*Y+K*Z <= H) :
    b*X/2+B*Z <= H := by
  have hB0 : 0 <= B := by grind
  have h1 := OrderedRing.mul_nonneg hB0 (show 0 <= 2*Z+2*A*X-Y by grind)
  have h2 := OrderedRing.mul_nonneg hX (show 0 <= b-4*B*A by grind)
  have h3 := OrderedRing.mul_nonneg hZ (show 0 <= K-3*B by grind)
  grind

theorem graph_norm (X Y Z A b B : R)
    (hX : 0 <= X) (hY : 0 <= Y) (hZ : 0 <= Z) (hA : 0 <= A)
    (ha : A <= 1) (hb : 0 <= b) (hB : b <= B)
    (ht : Y <= 2*Z+2*A*X) :
    b*(X+Y)/6 <= b*X/2+B*Z := by
  have h1 := OrderedRing.mul_nonneg hX (show 0 <= 1-A by grind)
  have h2 := OrderedRing.mul_nonneg hb (show 0 <= 3*X+2*Z-(X+Y) by grind)
  have h3 := OrderedRing.mul_nonneg hZ (show 0 <= B-b/3 by grind)
  grind

-- Polynomial scalar blending preserves the represented polynomial exactly.
theorem blend_identity (r s l psi : R) (h : s*psi=1-l) :
    l*r+psi*r*s=r := by grind

theorem blend_norm (l a b B : R) (hl : 0 <= l) (hl' : l <= 1)
    (ha : -B <= a /\ a <= B) (hb : -B <= b /\ b <= B) :
    -B <= l*a+(1-l)*b /\ l*a+(1-l)*b <= B := by
  have h1 := OrderedRing.mul_nonneg hl (show 0 <= B-a by grind)
  have h2 := OrderedRing.mul_nonneg (show 0 <= 1-l by grind) (show 0 <= B-b by grind)
  have h3 := OrderedRing.mul_nonneg hl (show 0 <= a+B by grind)
  have h4 := OrderedRing.mul_nonneg (show 0 <= 1-l by grind) (show 0 <= b+B by grind)
  grind

theorem blend_near (l a b m : R) (hl : 0 <= l) (hl' : l <= 1)
    (ha : m <= a) (hb : m <= b) : m <= l*a+(1-l)*b := by
  have h1 := OrderedRing.mul_nonneg hl (show 0 <= a-m by grind)
  have h2 := OrderedRing.mul_nonneg (show 0 <= 1-l by grind) (show 0 <= b-m by grind)
  grind

theorem blend_far (l a b m B : R) (hl : 0 <= l) (hl' : l <= 1)
    (ha : -B <= a) (hb : m <= b) (hm : 0 <= m) (hB : m <= B)
    (hsmall : 4*l*B <= m) : m/2 <= l*a+(1-l)*b := by
  have h1 := OrderedRing.mul_nonneg hl (show 0 <= a+B by grind)
  have h2 := OrderedRing.mul_nonneg (show 0 <= 1-l by grind) (show 0 <= b-m by grind)
  have h3 := OrderedRing.mul_nonneg hl (show 0 <= B-m by grind)
  grind

#print axioms jet_cancel
#print axioms mass_bound
#print axioms weight_square
#print axioms bad_mass
#print axioms gram_identity
#print axioms scaled_syzygy
#print axioms local_block_penalty
#print axioms graph_norm
#print axioms blend_identity
#print axioms blend_norm
#print axioms blend_near
#print axioms blend_far
end PHSpatialGram109
