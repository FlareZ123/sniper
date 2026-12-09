import Std

/- The algebraic core of a quadratic square counterexample with a zero-edge
   obstruction. Includes arbitrary polynomial coefficient lists and arbitrary
   finite SOS lists in the first normal jet. Analytic Markov/extrapolation
   and Taylor-approximation estimates are in the companion manuscript. -/
namespace BHCOptimalSquare109
open Lean.Grind Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def f (x y d e : R) : R := x*y + e*x*(1-x) + d*(1-x)

theorem expanded (x y d e : R) : f x y d e = x*y - e*x*x+(e-d)*x+d := by
  unfold f
  grind

theorem edge (y d e : R) : f 0 y d e=d := by
  unfold f
  grind

theorem chart (a b d e : R) : f (1-a) b d e = b+(e+d)*a-a*b-e*a*a := by
  unfold f
  grind

theorem nonnegative (x y d e : R) (hx : 0 ≤ x) (hx1 : x ≤ 1) (hy : 0 ≤ y)
    (hd : 0 ≤ d) (he : 0 ≤ e) : 0 ≤ f x y d e := by
  have hxy := OrderedRing.mul_nonneg hx hy
  have hex := OrderedRing.mul_nonneg he hx
  have ha : 0 ≤ 1-x := by grind
  have h1 := OrderedRing.mul_nonneg hex ha
  have h2 := OrderedRing.mul_nonneg hd ha
  unfold f
  grind

theorem unique_zero (x y d e : R) (hx : 0 ≤ x) (hx1 : x ≤ 1) (hy : 0 ≤ y)
    (hd : 0 < d) (he : 0 ≤ e) : f x y d e = 0 ↔ x=1 ∧ y=0 := by
  constructor
  · intro h
    have hxy := OrderedRing.mul_nonneg hx hy
    have hex := OrderedRing.mul_nonneg he hx
    have ha : 0 ≤ 1-x := by grind
    have h1 := OrderedRing.mul_nonneg hex ha
    have hxe : x=1 := by
      by_cases hn : x=1
      · exact hn
      · have hb : 0 < 1-x := by grind
        have hp := OrderedRing.mul_pos hd hb
        unfold f at h
        grind
    subst x
    unfold f at h
    grind
  · rintro ⟨rfl,rfl⟩
    unfold f
    grind

theorem exact_conditioning (K d e : R) (h : e*(K-2)=1-K*d) : K*(d+e)=1+2*e := by grind

theorem half_strip_bound (x y d e : R) (hx : 0 ≤ x) (hx1 : x ≤ 1)
    (hy : 0 ≤ y) (hy1 : y ≤ 1) (hd : 0 ≤ d) (hd1 : d ≤ 1/2)
    (he : 0 ≤ e) (he1 : e ≤ 1/2) : f x y d e ≤ 2 := by
  have h1 := OrderedRing.mul_nonneg hx (by grind : 0 ≤ 1-y)
  have heX := OrderedRing.mul_nonneg he hx
  have heX1 := OrderedRing.mul_nonneg he (by grind : 0 ≤ 1-x)
  have heX2 := OrderedRing.mul_nonneg heX hx
  have hdX := OrderedRing.mul_nonneg hd hx
  unfold f
  grind

-- Univariate polynomials by Horner lists, with exact finite-degree scope.
def peval : List R → R → R
  | [], _ => 0
  | a::p, y => a+y*peval p y

noncomputable def mag (a : R) : R := by
  classical
  exact if 0 ≤ a then a else -a

noncomputable def mass : List R → R
  | [] => 0
  | a::p => mag a + mass p

theorem mag_bounds (a : R) : 0 ≤ mag a ∧ a ≤ mag a ∧ -mag a ≤ a := by
  unfold mag
  split <;> grind

theorem mag_eq_zero (a : R) : mag a=0 ↔ a=0 := by
  unfold mag
  split <;> grind

theorem mass_nonneg (p : List R) : 0 ≤ mass p := by
  induction p with
  | nil => simp [mass] <;> grind
  | cons a p ih =>
    have h := (mag_bounds a).1
    simp [mass]
    grind

theorem eval_bound (p : List R) (y : R) (hy : 0 ≤ y) (hy1 : y ≤ 1) :
    -mass p ≤ peval p y ∧ peval p y ≤ mass p := by
  induction p with
  | nil => simp [mass,peval]; grind
  | cons a p ih =>
    have h := mag_bounds a
    have hm := mass_nonneg p
    have h1 := OrderedRing.mul_nonneg hy (by grind : 0 ≤ peval p y + mass p)
    have h2 := OrderedRing.mul_nonneg hy (by grind : 0 ≤ mass p - peval p y)
    have h3 := OrderedRing.mul_nonneg hm (by grind : 0 ≤ 1-y)
    simp [mass,peval]
    grind

-- A polynomial that vanishes throughout the open unit interval has
-- zero evaluation everywhere. Proof uses a sufficiently small algebraic
-- argument, so works over any linearly ordered field, not just the reals.
theorem interval_identity (p : List R)
    (hz : ∀ y : R, 0 < y → y < 1 → peval p y=0) : ∀ y, peval p y=0 := by
  induction p with
  | nil => intro y; rfl
  | cons a p ih =>
    have ha : a=0 := by
      apply Classical.byContradiction
      intro hn
      have hm := (mag_bounds a).1
      have hma : 0 < mag a := by
        have hne : mag a ≠ 0 := by
          intro h
          exact hn ((mag_eq_zero a).1 h)
        grind
      have hp := mass_nonneg p
      let den : R := 2*(1+mag a+mass p)
      have hd : 0 < den := by dsimp [den]; grind
      let y : R := mag a / den
      have hprod : y*den=mag a := by
        dsimp [y]
        grind
      have hy : 0 < y := by
        apply Classical.byContradiction
        intro hny
        have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ -y) (by grind : 0 ≤ den)
        grind
      have hy1 : y < 1 := by
        apply Classical.byContradiction
        intro hny
        have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ y-1) (by grind : 0 ≤ den)
        dsimp [den] at h1 hprod
        grind
      have he := hz y hy hy1
      change a+y*peval p y=0 at he
      have hb := eval_bound p y (by grind) (by grind)
      have hb1 := OrderedRing.mul_nonneg (by grind : 0 ≤ y) (by grind : 0 ≤ peval p y+mass p)
      have hb2 := OrderedRing.mul_nonneg (by grind : 0 ≤ y) (by grind : 0 ≤ mass p-peval p y)
      have hstrict : y*mass p < mag a := by
        have h1 := OrderedRing.mul_pos hy (by grind : 0 < den-mass p)
        grind
      unfold mag at hstrict
      split at hstrict <;> grind
    have htail : ∀ y : R, 0 < y → y < 1 → peval p y=0 := by
      intro y hy hy1
      have he := hz y hy hy1
      change a+y*peval p y=0 at he
      rw [ha] at he
      grind
    intro y
    have hh := ih htail y
    simp [peval,ha,hh]
    grind

-- Every possible first normal jet of a polynomial factor in R[x,y]
-- is represented by two arbitrary univariate polynomial coefficient lists.
structure FactorJet (R : Type) where
  a : List R
  b : List R

def sos0 : List (FactorJet R) → R → R
  | [], _ => 0
  | q::qs, y => peval q.a y * peval q.a y + sos0 qs y

def sos1 : List (FactorJet R) → R → R
  | [], _ => 0
  | q::qs, y => 2 * peval q.a y * peval q.b y + sos1 qs y

theorem sos0_nonneg (qs : List (FactorJet R)) (y : R) : 0 ≤ sos0 qs y := by
  induction qs with
  | nil => simp [sos0] <;> grind
  | cons q qs ih =>
    have h : 0 ≤ peval q.a y * peval q.a y := by
      have hs := OrderedRing.sq_nonneg (a := peval q.a y)
      grind
    simp [sos0]
    grind

theorem sos_zero_interval (qs : List (FactorJet R))
    (h : ∀ y : R, 0 < y → y < 1 → sos0 qs y=0) :
    ∀ y : R, sos0 qs y=0 ∧ sos1 qs y=0 := by
  induction qs with
  | nil => intro y; simp [sos0,sos1]
  | cons q qs ih =>
    have hqa : ∀ y : R, 0 < y → y < 1 → peval q.a y=0 := by
      intro y hy hy1
      have he := h y hy hy1
      have hp := sos0_nonneg qs y
      change peval q.a y * peval q.a y+sos0 qs y=0 at he
      have hsq := OrderedRing.sq_nonneg (a := peval q.a y)
      have hs : peval q.a y * peval q.a y=0 := by grind
      grind
    have hq := interval_identity q.a hqa
    have htail : ∀ y : R, 0 < y → y < 1 → sos0 qs y=0 := by
      intro y hy hy1
      have he := h y hy hy1
      change peval q.a y * peval q.a y+sos0 qs y=0 at he
      rw [hq y] at he
      grind
    intro y
    have hh := ih htail y
    simp [sos0,sos1,hq y,hh.1,hh.2]
    grind

-- The exact zero and first x-coefficients of a weighted SOS certificate.
structure CertJet (R : Type) where
  s0 : List (FactorJet R)
  sx : List (FactorJet R)
  sy : List (FactorJet R)
  s1x : List (FactorJet R)
  s1y : List (FactorJet R)

def cert0 (C : CertJet R) (y : R) : R :=
  sos0 C.s0 y + y*sos0 C.sy y + sos0 C.s1x y + (1-y)*sos0 C.s1y y

def cert1 (C : CertJet R) (y : R) : R :=
  sos1 C.s0 y + sos0 C.sx y + y*sos1 C.sy y + sos1 C.s1x y
  - sos0 C.s1x y + (1-y)*sos1 C.s1y y

theorem inactive_zero (C : CertJet R) (y : R) (hy : 0 < y) (hy1 : y < 1)
    (h : cert0 C y=0) :
    sos0 C.s0 y=0 ∧ sos0 C.sy y=0 ∧ sos0 C.s1x y=0 ∧ sos0 C.s1y y=0 := by
  have h0 := sos0_nonneg C.s0 y
  have h1 := sos0_nonneg C.sy y
  have h2 := sos0_nonneg C.s1x y
  have h3 := sos0_nonneg C.s1y y
  have h4 := OrderedRing.mul_nonneg (by grind : 0 ≤ y) h1
  have h5 := OrderedRing.mul_nonneg (by grind : 0 ≤ 1-y) h3
  unfold cert0 at h
  have hs : y*sos0 C.sy y=0 := by grind
  have ht : (1-y)*sos0 C.s1y y=0 := by grind
  have hsy : sos0 C.sy y=0 := by
    by_cases hn : sos0 C.sy y=0
    · exact hn
    · have hp := OrderedRing.mul_pos hy (by grind : 0 < sos0 C.sy y)
      grind
  have hs1y : sos0 C.s1y y=0 := by
    by_cases hn : sos0 C.s1y y=0
    · exact hn
    · have hp := OrderedRing.mul_pos (by grind : 0 < 1-y) (by grind : 0 < sos0 C.s1y y)
      grind
  grind

-- Exact degree-free obstruction at d=0. No SOS count or degree bound;
-- the normal jet must be y+e, impossible at any y with y+e<0.
theorem no_edge_certificate (C : CertJet R) (e : R)
    (hz : ∀ y : R, 0 < y → y < 1 → cert0 C y=0)
    (h1 : ∀ y : R, cert1 C y=y+e) : False := by
  have hi := fun y hy hy1 => inactive_zero C y hy hy1 (hz y hy hy1)
  have h0 := sos_zero_interval C.s0 (fun y hy hy1 => (hi y hy hy1).1)
  have hy := sos_zero_interval C.sy (fun y hy hy1 => (hi y hy hy1).2.1)
  have hx := sos_zero_interval C.s1x (fun y hy hy1 => (hi y hy hy1).2.2.1)
  have hy1 := sos_zero_interval C.s1y (fun y hy hy1 => (hi y hy hy1).2.2.2)
  let t : R := -e-1
  have he := h1 t
  have hp := sos0_nonneg C.sx t
  unfold cert1 at he
  rw [(h0 t).2,(hy t).2,(hx t).2,(hx t).1,(hy1 t).2] at he
  dsimp [t] at *
  grind

-- Exact upper-certificate identity. The value s is the polynomial square
-- approximation and t is the divided residual (e+y-s^2)/y.
theorem upper_certificate_identity (x y d e s t : R)
    (hr : y+e=s*s+y*t) :
    f x y d e =
      x*(1-x)*(1-x)*(s*s+d)+(1-x)*x*x*(s*s+d)
      + y*(x+(1-x)*t/2)*(x+(1-x)*t/2)
      + (1-x)*(1-x)*(d-t*t/4)
      + (1-y)*(1-x)*(1-x)*t*t/4 := by
  unfold f
  have h := congrArg (fun z : R => x*(1-x)*z) hr
  grind

theorem residual_nonnegative (d t M : R) (hd : M*M ≤ 4*d)
    (hM : 0 ≤ M) (hlo : -M ≤ t) (hhi : t ≤ M) : 0 ≤ d-t*t/4 := by
  have h1 := OrderedRing.mul_nonneg (by grind : 0 ≤ M-t) (by grind : 0 ≤ M+t)
  grind

-- Scalar aggregation of the edge-Markov/extrapolation lower bound.
theorem edge_jet_error (sigma v e d a0 a1 a2 a3 b B : R)
    (h0 : -48*B ≤ a0 ∧ a0 ≤ 48*B)
    (h1 : -48*B ≤ a1 ∧ a1 ≤ 48*B)
    (h2 : -48*B ≤ a2 ∧ a2 ≤ 48*B)
    (h3 : -48*B ≤ a3 ∧ a3 ≤ 48*B)
    (hb : 0 ≤ b ∧ b ≤ B)
    (hcert : v+e-d=sigma+a0+a1+a2+a3-b) :
    -193*B ≤ sigma-(v+e-d) ∧ sigma-(v+e-d) ≤ 193*B := by grind

theorem outside_gap (sigma e d : R) (hs : 0 ≤ sigma) (he : e ≤ 1/2) (hd : 0 ≤ d) :
    1/2 ≤ sigma-(-1+e-d) := by grind

#print axioms expanded
#print axioms edge
#print axioms chart
#print axioms nonnegative
#print axioms unique_zero
#print axioms exact_conditioning
#print axioms half_strip_bound
#print axioms mag_bounds
#print axioms mag_eq_zero
#print axioms mass_nonneg
#print axioms eval_bound
#print axioms interval_identity
#print axioms sos0_nonneg
#print axioms sos_zero_interval
#print axioms inactive_zero
#print axioms no_edge_certificate
#print axioms upper_certificate_identity
#print axioms residual_nonnegative
#print axioms edge_jet_error
#print axioms outside_gap
end BHCOptimalSquare109
