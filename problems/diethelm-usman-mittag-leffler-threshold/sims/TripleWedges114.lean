import Std
set_option warningAsError true
set_option linter.unusedSectionVars false
open Lean.Grind
namespace Agent114TripleWedges
variable {K : Type} [Field K]

-- Gamma recurrence cancellations in the first two cut moments.
theorem first_gamma_cancellation (s a G Ga G1 Ga1 R : K)
    (hR : R*G=Ga) (h1 : G1=s*G) (ha1 : Ga1=(s+a)*Ga) :
    Ga1-R*G1=a*Ga := by grind

theorem second_gamma_cancellation (s a G Ga G2 Ga2 R : K)
    (hR : R*G=Ga) (h2 : G2=(s+1)*s*G)
    (ha2 : Ga2=(s+a+1)*(s+a)*Ga) :
    Ga2-R*G2=a*(2*s+a+1)*Ga := by grind

theorem moment_vector (c S0 S1 S2 : K) (h : S0+2*c*S1+S2=0) :
    S0= -2*c*S1-S2 ∧ -c*S0-S1= -(1-2*c^2)*S1+c*S2 := by grind

theorem phase_offset (p r sign : K) :
    sign*(p/2)-(r-1)*(p/2)=(1-r+sign)*p/2 := by grind

-- Exact WPT parameter change at vanishing cubic coefficients:
-- u = p1 - p2^2/3; v = p0 - p1*p2/3 + 2*p2^3/27.
theorem depressed_cubic (y a b c : K) (h3 : (3:K) ≠ 0) :
    (y+a/3)^3+(b-a^2/3)*(y+a/3)+(c-b*a/3+2*a^3/27)
      = y^3+a*y^2+b*y+c := by grind

theorem cusp_rotation_det (c s : K) (h : c^2+s^2=1) :
    (-c)*(-c)-(-s)*s=1 := by grind

section Ordered
variable [LE K] [LT K] [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

-- In the small-root exclusion, derivative vanishing yields
-- delta <= Kc*x^(ell-1), x^(ell-2) <= Dc*delta.
-- The two inequalities are incompatible once Kc*Dc*x < 1.
theorem incompatible_root_scales (delta x q v Kc Dc : K)
    (hδ : 0 < delta) (hx : 0 ≤ x) (hK : 0 ≤ Kc)
    (hscale : q=x*v) (h1 : delta ≤ Kc*q)
    (h2 : v ≤ Dc*delta) (hsmall : Kc*Dc*x < 1) : False := by
  have hh : 0 ≤ (Kc*x)*(Dc*delta-v) :=
    OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hK hx) (by grind)
  have he : (Kc*x)*(Dc*delta-v)=(Kc*Dc*x)*delta-Kc*q := by
    rw [hscale]
    grind
  rw [he] at hh
  have ht : 0 < (1-Kc*Dc*x)*delta := OrderedRing.mul_pos (by grind) hδ
  grind

theorem root_scale_lower (delta x q c B C : K)
    (hδ : 0 ≤ delta) (hq : 0 ≤ q)
    (h1 : c*delta ≤ B*q+C*delta*x+C*x*q)
    (hx : C*x ≤ c/2) (hx1 : C*x ≤ 1) :
    c*delta/2 ≤ (B+1)*q := by
  have ha : 0 ≤ (c/2-C*x)*delta := OrderedRing.mul_nonneg (by grind) hδ
  have hb : 0 ≤ (1-C*x)*q := OrderedRing.mul_nonneg (by grind) hq
  grind

theorem root_scale_upper (delta x v d C : K)
    (hv : 0 ≤ v) (h : d*v ≤ C*delta+C*x*v)
    (hx : C*x ≤ d/2) :
    d*v/2 ≤ C*delta := by
  have hh : 0 ≤ (d/2-C*x)*v := OrderedRing.mul_nonneg (by grind) hv
  grind
end Ordered

#print axioms first_gamma_cancellation
#print axioms second_gamma_cancellation
#print axioms moment_vector
#print axioms phase_offset
#print axioms depressed_cubic
#print axioms cusp_rotation_det
#print axioms incompatible_root_scales
#print axioms root_scale_lower
#print axioms root_scale_upper
end Agent114TripleWedges
