import Std

/- Independent C3 companion: quadratic cube, bivariate cubic, general
   cylinder transfer, and scalar core of the sharp square Markov proof.
   Polynomial derivatives, the vector Markov inequality, Cauchy-Schwarz,
   Marshall membership, and real exponential asymptotics are analytic. -/
namespace BHC109
open Lean.Grind Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def quad (x y z d e : R) : R :=
  x*y + z*(x+y) + d*(1-z) + e*z*(1-z)

theorem quad_expanded (x y z d e : R) :
    quad x y z d e = x*y+x*z+y*z+d+(e-d)*z-e*z*z := by
  unfold quad
  grind

theorem quad_face (x y d e : R) : quad x y 0 d e = x*y+d := by
  unfold quad
  grind

theorem quad_chart (a b c d e : R) :
    quad a b (1-c) d e = a+b+(d+e)*c+a*b-a*c-b*c-e*c*c := by
  unfold quad
  grind

theorem quad_nonnegative (x y z d e : R)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) (hz1 : z ≤ 1)
    (hd : 0 < d) (he : 0 < e) : 0 ≤ quad x y z d e := by
  have hxy := OrderedRing.mul_nonneg hx hy
  have hab : 0 ≤ x+y := by grind
  have hza := OrderedRing.mul_nonneg hz hab
  have h1z : 0 ≤ 1-z := by grind
  have hdz := OrderedRing.mul_nonneg (by grind : 0 ≤ d) h1z
  have hez := OrderedRing.mul_nonneg (by grind : 0 ≤ e) hz
  have hezz := OrderedRing.mul_nonneg hez h1z
  unfold quad
  grind

theorem quad_zero (x y z d e : R)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) (hz1 : z ≤ 1)
    (hd : 0 < d) (he : 0 < e) :
    quad x y z d e = 0 ↔ x=0 ∧ y=0 ∧ z=1 := by
  constructor
  · intro h
    have hxy := OrderedRing.mul_nonneg hx hy
    have hab : 0 ≤ x+y := by grind
    have hza := OrderedRing.mul_nonneg hz hab
    have h1z : 0 ≤ 1-z := by grind
    have hez := OrderedRing.mul_nonneg (by grind : 0 ≤ e) hz
    have hezz := OrderedRing.mul_nonneg hez h1z
    have hze : z=1 := by
      by_cases h : z=1
      · exact h
      · have hp : 0 < 1-z := by grind
        have hdp := OrderedRing.mul_pos hd hp
        unfold quad at *
        grind
    subst z
    unfold quad at h
    grind
  · rintro ⟨rfl,rfl,rfl⟩
    unfold quad
    grind

-- A second family in only two variables.
def cubic (x y d e : R) : R :=
  x*y*((1-x)+e*(1-y))+d*(2-x-y)

theorem cubic_expanded (x y d e : R) :
    cubic x y d e = (1+e)*x*y-x*x*y-e*x*y*y+2*d-d*x-d*y := by
  unfold cubic
  grind

theorem cubic_chart (a b d e : R) :
    cubic (1-a) (1-b) d e = (1+d)*a+(e+d)*b-a*a-(1+e)*a*b-e*b*b+a*a*b+e*a*b*b := by
  unfold cubic
  grind

theorem cubic_nonnegative (x y d e : R)
    (hx : 0 ≤ x) (hx1 : x ≤ 1) (hy : 0 ≤ y) (hy1 : y ≤ 1)
    (hd : 0 < d) (he : 0 < e) : 0 ≤ cubic x y d e := by
  have hab := OrderedRing.mul_nonneg hx hy
  have he1 := OrderedRing.mul_nonneg (by grind : 0 ≤ e) (by grind : 0 ≤ 1-y)
  have hsum : 0 ≤ (1-x)+e*(1-y) := by grind
  have h1 := OrderedRing.mul_nonneg hab hsum
  have h2 := OrderedRing.mul_nonneg (by grind : 0 ≤ d) (by grind : 0 ≤ 2-x-y)
  unfold cubic
  grind

theorem cubic_zero (x y d e : R)
    (hx : 0 ≤ x) (hx1 : x ≤ 1) (hy : 0 ≤ y) (hy1 : y ≤ 1)
    (hd : 0 < d) (he : 0 < e) : cubic x y d e = 0 ↔ x=1 ∧ y=1 := by
  constructor
  · intro h
    have hab := OrderedRing.mul_nonneg hx hy
    have he1 := OrderedRing.mul_nonneg (by grind : 0 ≤ e) (by grind : 0 ≤ 1-y)
    have hsum : 0 ≤ (1-x)+e*(1-y) := by grind
    have h1 := OrderedRing.mul_nonneg hab hsum
    by_cases hn : x=1 ∧ y=1
    · exact hn
    · have hp : 0 < 2-x-y := by grind
      have h2 := OrderedRing.mul_pos hd hp
      unfold cubic at h
      grind
  · rintro ⟨rfl,rfl⟩
    unfold cubic
    grind

theorem cubic_local_upper (x y d e : R)
    (hx : 0 ≤ x) (hx1 : x ≤ 1) (hy : 0 ≤ y) (hy1 : y ≤ 1)
    (hd : 0 ≤ d) (he : 0 ≤ e) (he1 : e ≤ 1) :
    cubic x y d e ≤ 2*(x*y+d) := by
  have hab := OrderedRing.mul_nonneg hx hy
  have h0 := OrderedRing.mul_nonneg he hy
  have h1 : (1-x)+e*(1-y) ≤ 2 := by grind
  have h2 := OrderedRing.mul_nonneg hab (by grind : 0 ≤ 2-((1-x)+e*(1-y)))
  have h3 := OrderedRing.mul_nonneg hd (by grind : 0 ≤ x+y)
  unfold cubic
  grind

-- The degree-two family can have exactly prescribed conditioning K,
-- not merely a bound on it.  The normalization follows from its coefficients.
theorem exact_conditioning (K d e : R)
    (hK : 2 < K) (hd : 0 < d) (he : e*(K-2)=3-K*d) :
    K*(d+e)=3+2*e := by grind

-- A cylinder transfer giving exact degree preservation up to +2.
def lift (h p z e : R) : R := (1-z)*(1-z)*h+z*z*p+e*z*(1-z)

theorem lift_face (h p e : R) : lift h p 0 e=h := by
  unfold lift
  grind

theorem lift_chart (h p c e : R) :
    lift h p (1-c) e=c*c*h+(1-c)*(1-c)*p+e*c-e*c*c := by
  unfold lift
  grind

theorem lift_low_degree_residual (h p z e : R) :
    lift h p z e=(1-z)*(1-z)*h+z*z*p+e*(z*(1-z)*(1-z)+(1-z)*z*z) := by
  unfold lift
  grind

theorem lift_zero (h p z e : R) (hh : 0 < h) (hp : 0 ≤ p)
    (hz : 0 ≤ z) (hz1 : z ≤ 1) (he : 0 < e) :
    lift h p z e=0 ↔ z=1 ∧ p=0 := by
  constructor
  · intro h0
    have h1z : 0 ≤ 1-z := by grind
    have hzsq := OrderedRing.mul_nonneg hz hz
    have hpz := OrderedRing.mul_nonneg hzsq hp
    have hez := OrderedRing.mul_nonneg (by grind : 0 ≤ e) hz
    have hezz := OrderedRing.mul_nonneg hez h1z
    have hze : z=1 := by
      by_cases hn : z=1
      · exact hn
      · have ht : 0 < 1-z := by grind
        have hs := OrderedRing.mul_pos ht ht
        have hh1 := OrderedRing.mul_pos hs hh
        unfold lift at h0
        grind
    subst z
    unfold lift at h0
    grind
  · rintro ⟨rfl,rfl⟩
    unfold lift
    grind

-- Tail maximum step: M is a global norm bound and N is the tail maximum.
-- At a maximizing point before h, Markov gives N >= M - (4 D^2 M) h.
-- With h=1/(8D^2), this implies the useful factor two.
theorem tail_maximum (M N D h : R) (hD : 0 < D)
    (hh : 8*D*D*h=1) (hN : M-4*D*D*M*h ≤ N) : M ≤ 2*N := by
  have eq : 8*D*D*M*h=M := by
    calc
      8*D*D*M*h = (8*D*D*h)*M := by grind
      _ = M := by rw [hh]; grind
  grind

-- Literal jet coefficients of p(t)=p(0)+t r(t): the first derivative
-- is r(0), and the second derivative is 2r'(0).
structure Jet2 (R : Type) where
  c0 : R
  c1 : R
  c2 : R

def shifted (a : R) (r : Jet2 R) : Jet2 R := ⟨a,r.c0,r.c1⟩

theorem division_jet (a : R) (r : Jet2 R) :
    (shifted a r).c1=r.c0 ∧ 2*(shifted a r).c2=2*r.c1 := by exact ⟨rfl,rfl⟩

-- The scalar bound uses a=D^2*sqrt(delta) in [0,1].
-- Inactive terms: mixed derivative <= 1344*a, first <= 32*a.
-- Active terms: mixed product derivative <= 8352*a.
theorem inactive_bound (a u v : R) (ha : 0 ≤ a) (ha1 : a ≤ 1)
    (hu : u ≤ 128*a*a) (hv : v ≤ 1216*a) : u+v ≤ 1344*a := by
  have h := OrderedRing.mul_nonneg ha (by grind : 0 ≤ 1-a)
  grind

theorem certificate_sum_bound (a H s0 s1 s2 s3 s4 t3 t4 : R)
    (ha : 0 ≤ a) (hH : 1 ≤ H)
    (h0 : s0 ≤ 1344*a) (h1 : s1 ≤ 8352*a) (h2 : s2 ≤ 8352*a)
    (h3 : s3 ≤ 1344*a) (h4 : s4 ≤ 1344*a)
    (ht3 : -t3 ≤ 32*a) (ht4 : -t4 ≤ 32*a)
    (hcert : H=s0+s1+s2+s3-t3+s4-t4) : 1 ≤ 21000*a := by grind

theorem sharp_scale (D eta : R) (hD : 1 ≤ D) (he : 0 < eta)
    (h : 1 ≤ 21000*(D*D*eta)) : 1 ≤ 441000000*(D*D*D*D)*(eta*eta) := by
  have hA : 0 ≤ 21000*(D*D*eta)-1 := by grind
  have hB : 0 ≤ 21000*(D*D*eta)+1 := by grind
  have hC := OrderedRing.mul_nonneg hA hB
  grind

#print axioms quad_expanded
#print axioms quad_face
#print axioms quad_chart
#print axioms quad_nonnegative
#print axioms quad_zero
#print axioms cubic_expanded
#print axioms cubic_chart
#print axioms cubic_nonnegative
#print axioms cubic_zero
#print axioms cubic_local_upper
#print axioms exact_conditioning
#print axioms lift_face
#print axioms lift_chart
#print axioms lift_low_degree_residual
#print axioms lift_zero
#print axioms tail_maximum
#print axioms division_jet
#print axioms inactive_bound
#print axioms certificate_sum_bound
#print axioms sharp_scale
end BHC109
