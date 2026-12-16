import Std

/-! Algebraic certificate for the rank-six scaling-orbit reduction.
The ambient finite field, Frobenius, and cyclicity are mathematical hypotheses
in the accompanying manuscript.  These lemmas use only a commutative field and
check the coefficient identities, including both characteristic branches.
-/
namespace Sniper47
open Lean.Grind
variable {F : Type} [Field F]

-- The three free middle coefficients of a monic cubic skew-factor product
-- are independent of its forced leading, trailing, and adjacent terms.
def admissible (w w1 w2 u u1 u2 u3 v v1 v2 v3 : F) : Prop :=
  v3 + w2*v = -u3*u2 ∧
  v*v1 = w1*u + u3 ∧
  1-w*w-w*u3*v2+v*u1/w1 = 0

-- All seven coefficient equations for the product of P and its complementary
-- skew cubic.  Arguments indexed i stand for Frobenius iterates.
def cubicProduct (w w1 w2 u u1 u2 u3 v v1 v2 v3 d e f : F) : Fin 7 → F
  | 0 => -f*w
  | 1 => -e*w1-f*v
  | 2 => -d*w2-e*v1-f*u
  | 3 => -w-d*v2-e*u1+f
  | 4 => -v3-d*u2+e
  | 5 => -u3+d
  | 6 => 1

theorem factorization_iff (w w1 w2 u u1 u2 u3 v v1 v2 v3 d e f : F)
    (hw : w ≠ 0) (hw1 : w1 ≠ 0) (hw2 : w*w1*w2=1) :
    (∀ i : Fin 7, cubicProduct w w1 w2 u u1 u2 u3 v v1 v2 v3 d e f i =
      (if i=0 then -1 else if i=6 then 1 else 0)) ↔
    d=u3 ∧ e= -w2*v ∧ f=w⁻¹ ∧ admissible w w1 w2 u u1 u2 u3 v v1 v2 v3 := by
  constructor
  · intro h
    have h0 := h 0
    have h1 := h 1
    have h2 := h 2
    have h3 := h 3
    have h4 := h 4
    have h5 := h 5
    simp [cubicProduct] at h0 h1 h2 h3 h4 h5
    have hf : f=w⁻¹ := by grind
    have hd : d=u3 := by grind
    have he : e= -w2*v := by grind
    refine ⟨hd,he,hf,?_,?_,?_⟩
    · grind
    · grind
    · grind
  · intro ⟨hd,he,hf,h4,h2,h3⟩ i
    subst d;subst e;subst f
    have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 := by omega
    rcases hi with h|h|h|h|h|h|h <;> subst i <;> simp [cubicProduct] <;> grind

-- Solving the trace equation after applying the order-two automorphism.
theorem trace_solution (c u u2 u3 u5 v v3 : F)
    (h : v3+c*v= -u3*u2) (hbar : v+c*v3= -u*u5)
    (hc : 1-c*c ≠ 0) :
    v = (c*u3*u2-u*u5)/(1-c*c) := by grind

-- Cancellation without imposing any characteristic restriction.
theorem nonzero_prod {x y : F} (hx : x ≠ 0) (hy : y ≠ 0) : x*y ≠ 0 := by
  intro h; exact (Field.of_mul_eq_zero h).elim hx hy

theorem cross_iff (a b c d : F) (hb : b ≠ 0) (hd : d ≠ 0) :
    a/b=c/d ↔ a*d=c*b := by
  have hb' := Field.mul_inv_cancel hb
  have hd' := Field.mul_inv_cancel hd
  constructor <;> intro h <;> grind

theorem div_iff (a b c : F) (hc : c ≠ 0) : a=b/c ↔ a*c=b := by
  have hc' := Field.mul_inv_cancel hc
  constructor <;> intro h <;> grind

theorem factor_cancel (a b : F) (ha : a ≠ 0) : a*b=0 ↔ b=0 := by
  constructor
  · intro h; exact (Field.of_mul_eq_zero h).resolve_left ha
  · intro h; subst b; grind

-- Generic case: eliminate u and v in favor of r=u*/u and xi=u*u^q*u^(q^2).
theorem generic_substitution (w w1 u u1 u2 r r1 b b1 b2 xi : F)
    (hw1 : w1 ≠ 0) (hu : u ≠ 0) (hx : xi=u*u1*u2)
    (hr : r ≠ 0) (hb : b ≠ 0) (hb1 : b1 ≠ 0) :
    ((u*u2*b)*(u1*(u*r)*b1)=w1*u+u*r ∧
       1-w*w-w*(u*r)*(u2*(u1*r1)*b2)+(u*u2*b)*u1/w1=0) ↔
    (xi=(w1+r)/(r*b*b1) ∧
       1-w*w+xi*(b/w1-w*r*r1*b2)=0) := by
  have hn := nonzero_prod (nonzero_prod hr hb) hb1
  rw [div_iff _ _ _ hn]
  constructor
  · intro ⟨h2,h3⟩
    have heq : u*(xi*(r*b*b1)-(w1+r))=0 := by grind
    have heq' := (factor_cancel _ _ hu).mp heq
    constructor <;> grind
  · intro ⟨h2,h3⟩
    constructor <;> grind

-- Clear denominators of the two remaining equations, using w0*w1*w2=1.
def orbitPoly (w z r a b : F) : F :=
  (w*w*z*z-1)*(r*a*b-1) + z*(w*w-1)*(a*b-r) + w*(z*z-1)*(r*a-b)

theorem trace_poly (w z r a b : F) (hw : w ≠ 0) (hz : z ≠ 0) :
    orbitPoly w z r a b = w*z*((w*z-(w*z)⁻¹)*(r*a*b-1) +
      (w-w⁻¹)*(a*b-r)+(z-z⁻¹)*(r*a-b)) := by
  unfold orbitPoly; grind

-- The exact cleared numerators of xi^q-r*xi and the middle coefficient.
-- Here z=w^q, a=r^q and b=r^(q^2).  The accompanying proof shows all
-- canceled denominator factors are nonzero in the generic case.
def xiNum (w z r a b : F) : F :=
  (1+w*z*a)*(1-z*z)*(r-b*w*z) - (z+r)*(w*w*z*z-1)*(z*a*b-1)
def middleNum (w z r a b : F) : F :=
  z*(w*a*r-1)*(r-b*w*z)*(1-z*z)+(z+r)*(r-b*w*z)*(1-z*z)
    -(z+r)*(w*w*z*z-1)*r*(z*a*b-1)

theorem xi_clear (w z r a b : F) : xiNum w z r a b = -z*orbitPoly w z r a b := by
  unfold xiNum orbitPoly; grind

theorem middle_clear (w z r a b : F) : middleNum w z r a b = -r*z*orbitPoly w z r a b := by
  unfold middleNum orbitPoly; grind

theorem generic_criterion (w z r a b : F) (hz : z ≠ 0) (hr : r ≠ 0) :
    (xiNum w z r a b=0 ∧ middleNum w z r a b=0) ↔ orbitPoly w z r a b=0 := by
  rw [xi_clear,middle_clear]
  have hn : -z ≠ 0 := by grind
  have hn' : -r ≠ 0 := by grind
  rw [factor_cancel _ _ hn, factor_cancel _ _ (nonzero_prod hn' hz)]
  exact ⟨fun h => h.1, fun h => ⟨h,h⟩⟩

-- Check the special w=1 substitution, in cleared form.
theorem special_substitution (r t v v1 v2 xi : F)
    (hr : r ≠ 0) (ht : t ≠ 0) (hs : 1+r ≠ 0) (hv : v ≠ 0)
    (hx : xi=v*v1*v2) :
    v*(1+t)*(1+r)^2 = -(r*(v*v1))*(t*(v*v2)) ↔
    xi= -(1+t)*(1+r)^2/(r*t) := by
  rw [div_iff _ _ _ (nonzero_prod hr ht)]
  constructor
  · intro h
    have he : v*(xi*(r*t)+(1+t)*(1+r)^2)=0 := by grind
    have he' := (factor_cancel _ _ hv).mp he
    grind
  · intro h; grind

-- Odd-characteristic Cayley substitution.  Products of the three
-- denominators are explicit, so this is valid even before assuming odd char.
def oddNum (A B C x y z t : F) : F :=
  -C*((x-t)*(y+t)*(z-t)-(x+t)*(y-t)*(z+t))
  +A*((x+t)*(y+t)*(z-t)-(x-t)*(y-t)*(z+t))
  +B*((x-t)*(y+t)*(z+t)-(x+t)*(y-t)*(z-t))

theorem odd_cayley (A B C x y z t : F) :
    oddNum A B C x y z t = -2*t*((A+B+C)*t*t +
      (A-B-C)*x*y + (C-A-B)*x*z + (B-C-A)*y*z) := by
  unfold oddNum; grind

-- In characteristic two use theta^q=theta+1.  The identity below is
-- in the same denominator-cleared coordinates as the odd case.
def evenNum (A B C x y z t : F) : F :=
  -C*((x+t)*(y+t+1)*(z+t)-(x+t+1)*(y+t)*(z+t+1))
  +A*((x+t+1)*(y+t+1)*(z+t)-(x+t)*(y+t)*(z+t+1))
  +B*((x+t)*(y+t+1)*(z+t+1)-(x+t+1)*(y+t)*(z+t))

theorem even_cayley [IsCharP F 2] (A B C x y z t : F) :
    evenNum A B C x y z t = (A+B+C)*(t*t+t+x*y+x*z+y*z)+B*x+C*y+A*z := by
  unfold evenNum; grind

-- Nonzero trace and polar coefficient factors.
theorem trace_factor (w z : F) (hw : w ≠ 0) (hz : z ≠ 0) :
    (w-w⁻¹)+(z-z⁻¹)+((w*z)⁻¹-w*z)= -(w-1)*(z-1)*(w*z-1)/(w*z) := by grind

theorem polar_factor (w z : F) (hw : w ≠ 0) (hz : z ≠ 0) :
    (w-w⁻¹)-(z-z⁻¹)-((w*z)⁻¹-w*z)= (w-1)*(z+1)*(w*z+1)/(w*z) := by grind

-- The normalized Frobenius chart action, after multiplying denominators.
theorem normalized_chart (t t1 t2 t3 z1 w1 a1 a2 a3 : F)
    (_ht : t ≠ 0) (ht1 : t1 ≠ 0) (ht2 : t2 ≠ 0) (ht3 : t3 ≠ 0)
    (h1 : a1=t/t1) (h2 : a2=t/t2) (h3 : a3=t/t3) :
    (t1*a1=t) ∧ (t1*t2*z1*a2=t*t1*z1) ∧
    (t1*t2*t3*w1*a3=t*t1*t2*w1) := by grind

#print axioms factorization_iff
#print axioms trace_solution
#print axioms generic_substitution
#print axioms trace_poly
#print axioms generic_criterion
#print axioms special_substitution
#print axioms odd_cayley
#print axioms even_cayley
#print axioms trace_factor
#print axioms polar_factor
#print axioms normalized_chart
end Sniper47
