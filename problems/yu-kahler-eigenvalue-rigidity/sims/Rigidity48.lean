import Std
open Lean.Grind
namespace YuR72
set_option linter.unusedSimpArgs false

/-- Algebra in the square-zero variable: if f = p + x*q and w = w0 + x*a,
    the x-coefficient of w*f*f is a*p*p + 2*w0*p*q. The degree and
    square-zero multiplication are verified by the explicit pair operation. -/
def sqMul {R : Type u} [CommRing R] (p q : R × R) : R × R :=
  (p.1 * q.1, p.1*q.2 + p.2*q.1)

theorem square_coefficient {R : Type u} [CommRing R] (p q w a : R) :
    (sqMul (w,a) (sqMul (p,q) (p,q))).2 = a*p*p + 2*w*p*q := by
  simp [sqMul]
  grind

/-- For the u'-primitive lift: u'p=0, q=-a*g, and w'=u'-c*v'. -/
theorem u_primitive_identity {R : Type u} [CommRing R]
    (u v p g a b c : R) (hu : u*p = 0) :
    (sqMul (u-c*v,a-c*b) (sqMul (p,-a*g) (p,-a*g))).2 =
      (a-c*b)*p*p + 2*c*a*v*p*g := by
  rw [square_coefficient]
  grind

/-- For the v'-primitive lift: v'p=0 and q=-b*g. -/
theorem v_primitive_identity {R : Type u} [CommRing R]
    (u v p g a b c : R) (hv : v*p = 0) :
    (sqMul (u-c*v,a-c*b) (sqMul (p,-b*g) (p,-b*g))).2 =
      (a-c*b)*p*p - 2*b*u*p*g := by
  rw [square_coefficient]
  grind

/-- Ring-algebra verification of the lift into ker(uv), with L=uv and
    g solving L*g=v*p (or L*g=u*p). -/
theorem u_lift {R : Type u} [CommRing R]
    (u v p g a b : R) (hu : u*p = 0) (hg : u*v*g = v*p) :
    sqMul (sqMul (u,a) (v,b)) (p,-a*g) = (0,0) := by
  simp [sqMul]
  constructor <;> grind

theorem v_lift {R : Type u} [CommRing R]
    (u v p g a b : R) (hv : v*p = 0) (hg : u*v*g = u*p) :
    sqMul (sqMul (u,a) (v,b)) (p,-b*g) = (0,0) := by
  simp [sqMul]
  constructor <;> grind

/-- Mixed primitivity required for the lower-degree Hodge-Riemann sign. -/
theorem u_lower_primitive {R : Type u} [CommRing R]
    (u v p g : R) (hu : u*p=0) (hg : u*v*g=v*p) : u*u*v*g=0 := by grind

theorem v_lower_primitive {R : Type u} [CommRing R]
    (u v p g : R) (hv : v*p=0) (hg : u*v*g=u*p) : u*v*v*g=0 := by grind

/-- The two Hodge-Riemann signs, after multiplying all top pairings by
    (-1)^k, force the coordinate equality. The HR theorem itself is a
    cited analytic input, not a Lean axiom or a theorem claimed here. -/
theorem coordinate_rigidity {K : Type u} [CommRing K] [LE K] [LT K]
    [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]
    (a b c Pu Pv Nu Nv : K)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hPu : 0 < Pu) (hPv : 0 < Pv) (hNu : Nu ≤ 0) (hNv : Nv ≤ 0)
    (h1 : (a-c*b)*Pu + 2*c*a*Nu = 0)
    (h2 : (a-c*b)*Pv - 2*b*Nv = 0) : a = c*b := by
  have twoPos : (0 : K) < 2 := by grind [OrderedRing.zero_lt_one (R := K)]
  have tca : 0 < 2*c*a := OrderedRing.mul_pos (OrderedRing.mul_pos twoPos hc) ha
  have tb : 0 < 2*b := OrderedRing.mul_pos twoPos hb
  have hprod2 : 2*c*a*Nu ≤ 0 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos (Std.le_of_lt tca) hNu
  have hprod3 : 2*b*Nv ≤ 0 := OrderedRing.mul_nonpos_of_nonneg_of_nonpos (Std.le_of_lt tb) hNv
  rcases Std.lt_trichotomy (a-c*b) 0 with hneg | heq | hpos
  · have hprod : (a-c*b)*Pu < 0 := by
      simpa only [Semiring.zero_mul] using OrderedRing.mul_lt_mul_of_pos_right hneg hPu
    grind
  · grind
  · have hprod : 0 < (a-c*b)*Pv := OrderedRing.mul_pos hpos hPv
    grind

/-- Complete local reduction with the scalar trace explicitly modeled. R is
    the smaller squarefree algebra, K its scalar field, i the scalar inclusion,
    and tr the signed top coefficient. The existence of primitive elements and
    their signs is the (external) mixed Hodge-Riemann input. -/
theorem rigidity_from_primitive_lifts
    {R K : Type u} [CommRing R] [CommRing K] [LE K] [LT K]
    [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]
    (i : K → R) (tr : R → K)
    (imul : ∀ a b, i (a*b) = i a*i b)
    (isub : ∀ a b, i (a-b) = i a-i b)
    (itwo : i 2 = 2)
    (tradd : ∀ a b, tr (a+b) = tr a+tr b)
    (trsub : ∀ a b, tr (a-b) = tr a-tr b)
    (trscale : ∀ (a : K) (r : R), tr (i a*r) = a*tr r)
    (u v p q g h : R) (a b c : K)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hp : u*p=0) (hq : v*q=0)
    (hg : u*v*g=v*p) (hh : u*v*h=u*q)
    (hPu : 0 < tr (p*p)) (hPv : 0 < tr (q*q))
    (hNu : tr (v*p*g) ≤ 0) (hNv : tr (u*q*h) ≤ 0)
    (eligible : R × R → Prop)
    (hep : eligible (p,-i a*g)) (heq : eligible (q,-i b*h))
    (hiso : ∀ z : R × R, eligible z → sqMul (sqMul (u,i a) (v,i b)) z = (0,0) →
       tr (sqMul (u-i c*v,i (a-c*b)) (sqMul z z)).2 = 0) :
    a=c*b := by
  have hu := hiso (p,-i a*g) hep (u_lift u v p g (i a) (i b) hp hg)
  have hv := hiso (q,-i b*h) heq (v_lift u v q h (i a) (i b) hq hh)
  have his : i (a-c*b) = i a-i c*i b := by rw [isub, imul]
  rw [his, u_primitive_identity _ _ _ _ _ _ _ hp] at hu
  rw [his, v_primitive_identity _ _ _ _ _ _ _ hq] at hv
  rw [← his] at hu hv
  have hu' : tr (i (a-c*b)*(p*p) + i (2*c*a)*(v*p*g)) = 0 := by
    rw [imul, imul, itwo]
    have hh : i (a-c*b)*(p*p) + 2*i c*i a*(v*p*g) = i (a-c*b)*p*p + 2*i c*i a*v*p*g := by grind
    rw [hh]; exact hu
  have hv' : tr (i (a-c*b)*(q*q) - i (2*b)*(u*q*h)) = 0 := by
    rw [imul, itwo]
    have hh : i (a-c*b)*(q*q) - 2*i b*(u*q*h) = i (a-c*b)*q*q - 2*i b*u*q*h := by grind
    rw [hh]; exact hv
  rw [tradd, trscale, trscale] at hu'
  rw [trsub, trscale, trscale] at hv'
  exact coordinate_rigidity a b c (tr (p*p)) (tr (q*q)) (tr (v*p*g)) (tr (u*q*h))
    ha hb hc hPu hPv hNu hNv hu' hv'

#print axioms square_coefficient
#print axioms u_primitive_identity
#print axioms v_primitive_identity
#print axioms u_lift
#print axioms v_lift
#print axioms u_lower_primitive
#print axioms v_lower_primitive
#print axioms coordinate_rigidity
#print axioms rigidity_from_primitive_lifts
end YuR72
