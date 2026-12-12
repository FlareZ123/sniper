import Std

/-! Exact scalar algebra supporting the all-dimensional local Radon inverse.
    The analytic parameter inversions, residues, integration and gluing
    are in the accompanying manuscript, not asserted as Lean theorems. -/
namespace LocalRadon50

/-- A partial Legendre reduction preserves positive definiteness on a
    nonzero remaining direction: specialize the full quadratic form
    to the minimizing eliminated scalar.  `r` is the proposed scalar
    cross-term quotient `b/a`, so `a*r=b`. -/
theorem schurPositive (a b c r : Rat) (_ha : 0 < a) (hr : a*r=b)
    (h : ∀ u : Rat, 0 < a*u*u+2*b*u+c) :
    0 < c-b*r := by
  have hh := h (-r)
  have he : a*(-r)*(-r)+2*b*(-r)+c=c-b*r := by grind
  grind

/-- Exact cap offset after minimizing the eliminated coordinate. -/
theorem reducedGap (c bdotw gstar h : Rat) :
    (c-h)-(gstar-bdotw-h)=c+bdotw-gstar := by grind

theorem capGapBounds (c bdotw gstar h : Rat)
    (hm : h <= gstar-bdotw) (he : gstar <= c+bdotw) :
    0 <= c+bdotw-gstar ∧ c+bdotw-gstar <= c-h := by grind

/-- One step of the triangular exponent bookkeeping, with exponents
    doubled to avoid half integers. -/
theorem exponentStep (d B : Nat) (hd : 1 <= d) (hB : d <= B) :
    B-(d-1) >= 1 ∧ (B-(d-1))-1 = B-d := by omega

/-- A single even vertical derivative order realizes every jet
    through order m with input exponent at least d/2. -/
theorem jetOrder (d m j : Nat) (hj : j <= m) :
    let N := 2*(d+m+2)
    d <= 2*(N-1-m) ∧ m < N ∧
    N-1-j = (N-1-m)+(m-j) ∧ N % 2 = 0 := by
  dsimp
  omega

/-- Exact expansion of the quartic tangent defect, used by the
    one-variable contour construction on g(x)=x^2+x^4. -/
theorem quarticTangentDefect (x w : Rat) :
    (x+w)^2+(x+w)^4-(2*(x+w)+4*(x+w)^3)*w-(x^2+x^4) =
      -w^2*(1+6*x^2+8*x*w+3*w^2) := by grind

/-- Quartic graph cannot lie in a quadric: coefficient comparison
    forces the y-dependent coefficients to vanish. -/
theorem quarticCoefficients (ayy axy ay axx ax a0 : Rat)
    (h8 : ayy=0) (h5 : axy=0) (h4 : ayy+ay=0)
    (h2 : axx+ay=0) (h1 : ax=0) (h0 : a0=0) :
    ayy=0 ∧ axy=0 ∧ ay=0 ∧ axx=0 ∧ ax=0 ∧ a0=0 := by grind

/-- Homogeneous support perturbation u^3 is odd. -/
theorem constantWidth (eps u : Rat) :
    (1+eps*u^3)+(1+eps*(-u)^3)=2 := by grind

/-- Curvature bound for b=1+u^3/16: if |u|<=1 and 0<=v2<=1,
    the spherical support Hessian in a unit tangent direction is
    1+(6*u*v2-2*u^3)/16 >= 1/2. -/
theorem curvatureBound (u v2 : Rat)
    (hu : -1 <= u) (hu' : u <= 1) (hv : 0 <= v2) (hv' : v2 <= 1) :
    1/2 <= 1+(6*u*v2-2*u^3)/16 := by
  have h1 : -1 <= u*v2 := by
    have hh := Rat.mul_nonneg (show 0 <= u+1 by grind) hv
    grind
  have h2 : u^3 <= 1 := by
    by_cases h : 0 <= u
    · have hsq : 0 <= u*u := Rat.mul_nonneg h h
      have h3 := Rat.mul_nonneg hsq (show 0 <= 1-u by grind)
      have h4 := Rat.mul_nonneg h (show 0 <= 1-u by grind)
      grind
    · have hsq : 0 <= (-u)*(-u) := Rat.mul_nonneg (by grind) (by grind)
      have h3 := Rat.mul_nonneg hsq (show 0 <= -u by grind)
      grind
  grind

/-- The nonzero cubic perturbation cannot be linear on [-1,1]. -/
theorem notLinear (eps c : Rat) (he : eps ≠ 0)
    (h1 : c=eps) (hh : c*(1/2)=eps*(1/2)^3) : False := by grind

#print axioms schurPositive
#print axioms reducedGap
#print axioms capGapBounds
#print axioms exponentStep
#print axioms jetOrder
#print axioms quarticTangentDefect
#print axioms quarticCoefficients
#print axioms constantWidth
#print axioms curvatureBound
#print axioms notLinear
end LocalRadon50
