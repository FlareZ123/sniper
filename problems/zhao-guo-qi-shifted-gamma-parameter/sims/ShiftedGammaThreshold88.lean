import Std

/-! Rational sublemmas supporting the shifted Gamma quotient theorem.
The analytic integral identities and convexity proof are in the manuscript.
The checks here use the kernel, not native_decide or added axioms. -/
namespace ShiftedGammaThreshold88

structure Q where
  n : Nat
  d : Nat

def Q.add (a b : Q) : Q := ⟨a.n*b.d+b.n*a.d,a.d*b.d⟩
def Q.mul (a b : Q) : Q := ⟨a.n*b.n,a.d*b.d⟩
def Q.lt (a b : Q) : Prop := a.n*b.d < b.n*a.d
instance (a b : Q) : Decidable (Q.lt a b) := inferInstanceAs (Decidable (a.n*b.d < b.n*a.d))

def sumQ (xs : List Q) : Q := xs.foldl Q.add ⟨0,1⟩
def harmonic (n : Nat) : Q := sumQ ((List.range n).map (fun j => ⟨1,j+1⟩))
def zSum : Q := sumQ ((List.range 29).map (fun j => ⟨1,(j+2)^2⟩))
def logLo (p q : Nat) : Q := sumQ ((List.range 8).map (fun j => ⟨2*p^(2*j+1),(2*j+1)*q^(2*j+1)⟩))
def logHi (p q : Nat) : Q := (logLo p q).add ⟨2*p^17*q^2,17*q^17*(q^2-p^2)⟩
def log20Hi : Q := (Q.mul ⟨4,1⟩ (logHi 1 3)).add (logHi 1 9)
def log50Lo : Q := (Q.mul ⟨5,1⟩ (logLo 1 3)).add (logLo 9 41)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem gamma_lower : Q.lt ((log20Hi.add ⟨1,40⟩).add ⟨577,1000⟩) (harmonic 20) := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem gamma_upper : Q.lt (harmonic 50) (log50Lo.add ⟨147,250⟩) := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem zeta_tail_lower : Q.lt ⟨161,250⟩ (zSum.add ⟨1,31⟩) := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem zeta_tail_upper : Q.lt (zSum.add ⟨1,30⟩) ⟨323,500⟩ := by decide

/-- Cross-multiplied comparisons yielding 1/4 < p(0) < 1/2. -/
-- Direct rational forms avoid accidental integer-denominator mismatch.
theorem p0_lower_exact : (5*147 : Nat) < 2*(250+161) := by decide
theorem p0_upper_exact : (2*(500+323) : Nat) < 3*577 := by decide
/-- 3/14 < p(1) < 6/25. -/
theorem p1_lower_exact : (323*7 : Nat) < 2*11*(250-147) := by decide
theorem p1_upper_exact : (38*(1000-577) : Nat) < 161*100 := by decide

theorem endpoint_threshold_order : (2*4 : Nat) < 21 := by decide

theorem two_sided_elasticity_numerator (x l : Rat)
    (hx : 0 ≤ x) (hx1 : x ≤ 1) (hl : 0 < l) :
    l*((2*x-1)*l+x*x) ≤ (l+x)*(l+x*x) := by
  have h1 : 0 ≤ 1-x := by grind
  have h2 := Rat.mul_nonneg (Rat.le_of_lt hl) (Rat.le_of_lt hl)
  have h3 := Rat.mul_nonneg h1 h2
  have h4 := Rat.mul_nonneg hx (Rat.le_of_lt hl)
  have h5 := Rat.mul_nonneg hx hx
  have h6 := Rat.mul_nonneg hx h5
  grind

/-- Convexity at x <= 1: the pointwise squared-difference upper bound is
    dominated by the quadratic curvature. -/
theorem curvature_gate (l x : Rat) (hl : 1 ≤ l) (hx : 0 ≤ x) (hx1 : x ≤ 1) :
    l+x*x ≤ 2*l*l := by
  have h1 : 0 ≤ x := hx
  have h2 : 0 ≤ 1-x := by grind
  have h3 := Rat.mul_nonneg h1 h2
  have h4 : 0 ≤ l-1 := by grind
  have h5 : 0 ≤ 2*l+1 := by grind
  have h6 := Rat.mul_nonneg h4 h5
  grind

/-- x >= 1: the derivative difference is positive. -/
theorem tail_numerator_pos (x l : Rat) (hx : 1 ≤ x) (hl : 0 < l) :
    0 < (2*x-1)*l+x*x := by
  have h1 : 0 < 2*x-1 := by grind
  have h2 : 0 < x := by grind
  have h3 := Rat.mul_pos h1 hl
  have h4 := Rat.mul_pos h2 h2
  grind

/-- If v lies strictly between 0 and 2x/B, the B-scaled bound follows
    without invoking division tactics. -/
theorem tail_curvature_gate (v x b l : Rat) (hv : 0 ≤ v) (hx : 0 < x)
    (hb : b = l+x*x) (hl : 0 < l) (hvlt : v*b < 2*x) :
    v*v*b*b < 4*b := by
  have hxx := Rat.mul_pos hx hx
  have hbp : 0 < b := by grind
  have hsum : 0 < 2*x+v*b := by
    have h := Rat.mul_nonneg hv (Rat.le_of_lt hbp)
    grind
  have hd : 0 < 2*x-v*b := by grind
  have h := Rat.mul_pos hsum hd
  grind

/-- Exact algebra behind the parameter derivative: both bracketed log
    terms have the same strict sign. -/
theorem parameter_sign (u x ell : Rat) (hu : 0 < u) (hx : 0 < x)
    (hlog : ell < u-1) (hent : u-1 < u*ell) :
    (1-2*x*u*u)*ell+(2*x*u-1)*(u-1) < 0 := by
  have h1 : 0 < u*ell-(u-1) := by grind
  have h2 := Rat.mul_pos hx hu
  have h3 := Rat.mul_pos h2 h1
  grind

/-- The extension to negative x for l >= 2. -/
theorem negative_domain_gate (l u : Rat) (hl : 2 ≤ l) (hu : 0 ≤ u) (hu1 : u ≤ 1) :
    l+u*u ≤ 2*l*(l-u) := by
  have h1 : 0 ≤ 1-u := by grind
  have h2 := Rat.mul_nonneg h1 hu
  have h3 : 0 ≤ l-2 := by grind
  have h4 : 0 ≤ l := by grind
  have h5 := Rat.mul_nonneg h3 h4
  have h6 := Rat.mul_nonneg h1 h4
  grind

#print axioms gamma_lower
#print axioms gamma_upper
#print axioms zeta_tail_lower
#print axioms zeta_tail_upper
#print axioms p0_lower_exact
#print axioms p0_upper_exact
#print axioms p1_lower_exact
#print axioms p1_upper_exact
#print axioms two_sided_elasticity_numerator
#print axioms curvature_gate
#print axioms tail_numerator_pos
#print axioms tail_curvature_gate
#print axioms parameter_sign
#print axioms negative_domain_gate
end ShiftedGammaThreshold88
