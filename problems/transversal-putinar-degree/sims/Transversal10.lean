import Std

/- Ordered-field identities for the transversal Putinar degree theorem.
   The companion proof establishes the real-analytic Markov localization,
   Chebyshev kernel estimates, and the interval certificate theorem. -/
namespace Transversal10
open Lean.Grind Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Certificate of ab + c^2 from one-variable residuals.
theorem product_identity (a b p q c : R) :
  let r := a-p*p
  let s := b-q*q
  a*b+c*c = a*q*q+p*p*s+(r+s)*(r+s)/2+
      (c*c-r*r)/2+(c*c-s*s)/2 := by
  dsimp
  grind

-- The elementary replacement of the only product in the interval preordering.
theorem interval_product (t : R) :
  t*(1-t) = t*(1-t)*(1-t)+(1-t)*t*t := by grind

-- A bounded remainder permits a small positive shift using only squares
-- and a certificate for the difference of squares.
theorem shift_identity (v c : R) (hc : c ≠ 0) :
  v+c = ((v+c)*(v+c)+(c*c-v*v))/(2*c) := by grind

-- The telescoping factors for a product of bounded residuals.
theorem telescoping (a b c d : R) :
  c*d-a*b = d*(c-a)+a*(d-b) := by grind

-- Pointwise residual bounds. Here v represents sqrt(t),
-- and k represents the localized approximation error fraction.
theorem residual_bound (v p k : R)
    (hv : 0 ≤ v) (hp : 0 ≤ p) (hpv : p ≤ v)
    (hk : 0 ≤ k) (he : v-p ≤ v*k) :
    0 ≤ v*v-p*p ∧ v*v-p*p ≤ 2*v*v*k := by
  have hsum : 0 ≤ v+p := by grind
  have hdiff : 0 ≤ v-p := by grind
  have h0 := OrderedRing.mul_nonneg hdiff hsum
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ v*k-(v-p) by grind) hsum
  have hvk := OrderedRing.mul_nonneg hv hk
  have h2 := OrderedRing.mul_nonneg hvk (show 0 ≤ v-p by grind)
  grind

theorem residual_square (r c : R) (hr : 0 ≤ r) (hc : r ≤ c) :
    0 ≤ c*c-r*r := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ c-r by grind) (show 0 ≤ c+r by grind)
  grind

-- Recovering derivatives after multiplying by the endpoint kernel.
-- J2 stores ordinary Taylor coefficients at zero.
structure J2 (R : Type) where
  c0 : R
  c1 : R
  c2 : R

def jm (p q : J2 R) : J2 R :=
  ⟨p.c0*q.c0,p.c1*q.c0+p.c0*q.c1,
   p.c2*q.c0+p.c1*q.c1+p.c0*q.c2⟩

theorem unlocalize (p k : J2 R) (hk : k.c0=1) :
  let q := jm p k
  p.c0=q.c0 ∧ p.c1=q.c1-p.c0*k.c1 ∧
  p.c2=q.c2-p.c1*k.c1-p.c0*k.c2 := by
  simp [jm,hk]
  grind

-- From three interior directions (1,1),(1,2),(2,1), recover
-- the mixed second directional derivative of a symmetric bilinear form.
def quadratic (a b c u v : R) : R := a*u*u+2*b*u*v+c*v*v

theorem recover_mixed (a b c : R) :
  2*b = 5*quadratic a b c 1 1 - quadratic a b c 1 2 -
    quadratic a b c 2 1 := by
  unfold quadratic
  grind

-- The first directional derivative is recovered as a difference of two
-- interior directional derivatives; this avoids taking a derivative
-- of an SOS factor on a possibly infeasible straight boundary ray.
theorem recover_first (a b : R) : (a+2*b)-(a+b)=b := by grind

-- Four-coordinate jets in the two transverse tangent directions.
structure Jet (R : Type) where
  v : R
  x : R
  y : R
  xy : R

def jmul (p q : Jet R) : Jet R :=
  ⟨p.v*q.v,p.x*q.v+p.v*q.x,p.y*q.v+p.v*q.y,
   p.xy*q.v+p.x*q.y+p.y*q.x+p.v*q.xy⟩

theorem local_target (g h : Jet R)
    (hg : g.v=0 ∧ g.x=1 ∧ g.y=0)
    (hh : h.v=0 ∧ h.x=0 ∧ h.y=1) :
  (jmul g h).xy=1 := by
  rcases hg with ⟨hg0,hgx,hgy⟩
  rcases hh with ⟨hh0,hhx,hhy⟩
  simp [jmul,hg0,hgx,hgy,hh0,hhx,hhy]
  grind

theorem active_one (g s : Jet R)
    (hg : g.v=0 ∧ g.x=1 ∧ g.y=0) :
  (jmul g s).xy=g.xy*s.v+s.y := by
  rcases hg with ⟨h0,h1,h2⟩
  simp [jmul,h0,h1,h2]
  grind

theorem active_two (g s : Jet R)
    (hg : g.v=0 ∧ g.x=0 ∧ g.y=1) :
  (jmul g s).xy=g.xy*s.v+s.x := by
  rcases hg with ⟨h0,h1,h2⟩
  simp [jmul,h0,h1,h2]
  grind

theorem sos_mixed (p : Jet R) :
  (jmul p p).xy=2*(p.x*p.y+p.v*p.xy) := by
  simp [jmul]
  grind

-- Direct arbitrary-length list calculation of the mixed derivative of
-- an SOS, to distinguish a vector SOS estimate from a single square.
def sumJets : List (Jet R) → Jet R
  | [] => ⟨0,0,0,0⟩
  | p::ps => let t := sumJets ps
             ⟨p.v+t.v,p.x+t.x,p.y+t.y,p.xy+t.xy⟩
def mixedSquares : List (Jet R) → R
  | [] => 0
  | p::ps => 2*(p.x*p.y+p.v*p.xy)+mixedSquares ps

theorem sos_list_mixed (ps : List (Jet R)) :
  (sumJets (ps.map (fun p => jmul p p))).xy=mixedSquares ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp only [List.map_cons,sumJets,mixedSquares,sos_mixed,ih]

-- The key scale algebra after the analytic inequalities have been proved.
-- a denotes m^2 sqrt(epsilon), b denotes 1/m.
theorem inactive_scale (a b : R)
    (ha0 : 0 ≤ a) (ha1 : a ≤ 1) (hb0 : 0 ≤ b) (hb1 : b ≤ 1) :
  (a+b)*(a+b)+a ≤ 3*a+2*b := by
  have hh := OrderedRing.mul_nonneg (show 0 ≤ a+b by grind) (show 0 ≤ 2-a-b by grind)
  grind

theorem active_scale (a b : R)
    (ha0 : 0 ≤ a) (ha1 : a ≤ 1) (hb0 : 0 ≤ b) :
  (b+a)*(1+a) ≤ 2*(b+a) := by
  have hh := OrderedRing.mul_nonneg (show 0 ≤ b+a by grind) (show 0 ≤ 1-a by grind)
  grind

-- One absolute constant suffices even for an arbitrary number of SOS
-- factors and generators once the preceding derivative estimates are summed.
theorem final_scale (a b C : R)
    (hC : 0 < C) (hsmall : C*b ≤ 1/2)
    (hcertificate : 1 ≤ C*(a+b)) : 1/2 ≤ C*a := by grind

#print axioms product_identity
#print axioms interval_product
#print axioms shift_identity
#print axioms telescoping
#print axioms residual_bound
#print axioms residual_square
#print axioms unlocalize
#print axioms recover_mixed
#print axioms recover_first
#print axioms local_target
#print axioms active_one
#print axioms active_two
#print axioms sos_mixed
#print axioms sos_list_mixed
#print axioms inactive_scale
#print axioms active_scale
#print axioms final_scale
end Transversal10
