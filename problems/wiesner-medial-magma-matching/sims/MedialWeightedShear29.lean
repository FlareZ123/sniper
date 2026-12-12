import Std
open Lean.Grind

namespace MedialWeightedShear29
variable {K : Type} [Field K]

-- A row pair (s,t), (s+h,t-h*x) has equal ordinates at z on a
-- slot with affine-scaled parameters and intercept correction J,
-- whenever a*z=c*x-k and J(s+h)-J(s)=h*k.
-- The arbitrary shape ordinate f cancels exactly.
theorem paired_chord (s t h x z a b c J0 J1 k f : K)
    (hk : J1-J0=h*k) (hz : a*z=c*x-k) :
    f+(a*s+b)*z+c*t+J0 = f+(a*(s+h)+b)*z+c*(t-h*x)+J1 := by
  grind

-- Pull the secant position back through the endpoint tangent coordinate.
-- The formal polynomial difference correction is e/c.
theorem tangent_secant (a c x z d k e : K)
    (he : c*e=k-d) (hz : a*z=c*(x-e)-d) :
    a*z=c*x-k := by
  grind

-- The two endpoint corrections give the very same secant coordinate.
theorem paired_endpoints (a c x z0 z1 d0 d1 k e0 e1 : K)
    (ha : a ≠ 0) (he0 : c*e0=k-d0) (he1 : c*e1=k-d1)
    (hz0 : a*z0=c*(x-e0)-d0) (hz1 : a*z1=c*(x-e1)-d1) :
    z0=z1 := by
  grind

-- A bounded-degree polynomial correction plus an arbitrary additive
-- shear linear on the step subspace has the asserted secant slope.
theorem hybrid_secant (p0 p1 l0 l1 h k lambda : K)
    (hp : p1-p0=h*k) (hl : l1-l0=h*lambda) :
    (p1+l1)-(p0+l0)=h*(k+lambda) := by
  grind

-- Composition in the triangular transformation group:
-- (s,x,t) -> (s+a,x+P(s),t+L*x+Q(s)).
-- This is the t-coordinate identity; P2,Q2 have been evaluated at s+a.
theorem triangular_composition (t x L1 L2 P1 Q1 Q2 : K) :
    (t+L1*x+Q1)+L2*(x+P1)+Q2 = t+(L1+L2)*x+(Q1+L2*P1+Q2) := by
  grind

-- The shear V_h(s,x,t)=(s+h,x,t-h*x) is an additive homomorphism.
theorem base_shear_hom (s t x h j : K) :
    s+h+j=s+(h+j) ∧ (t-h*x)-j*x=t-(h+j)*x := by
  constructor <;> grind

-- Finite integer-grid analogue of adding minimum contributions on
-- distinct common points. Using lists preserves the varying slot count.
theorem sum_min_ge (xs : List (Nat × Nat × Nat))
    (h : ∀ p ∈ xs, p.1 ≤ p.2.1 ∧ p.1 ≤ p.2.2) :
    (xs.map (fun p => p.1)).sum ≤ (xs.map (fun p => min p.2.1 p.2.2)).sum := by
  induction xs with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have hs : ∀ u ∈ ps, u.1 ≤ u.2.1 ∧ u.1 ≤ u.2.2 := by
      intro u hu
      exact h u (by simp [hu])
    have hi := ih hs
    simp only [List.map_cons, List.sum_cons]
    omega

#print axioms paired_chord
#print axioms tangent_secant
#print axioms paired_endpoints
#print axioms hybrid_secant
#print axioms triangular_composition
#print axioms base_shear_hom
#print axioms sum_min_ge
end MedialWeightedShear29
