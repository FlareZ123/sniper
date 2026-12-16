import Std
open Lean.Grind

namespace SectionMultiplicity18
variable {K : Type} [Field K] [LE K] [LT K]
  [Std.LawfulOrderLT K] [Std.IsLinearOrder K] [OrderedRing K]

-- beta,gamma are the two positive eigenvalues; alpha is the offset
-- after the top eigenvector has zero linear term.  u=R^2-1/4.
theorem top_ray_offset (beta gamma rho alpha h2 u : K)
    (ha : alpha = rho*(gamma-1))
    (hh : h2 = rho*rho*(beta-1)*(1-gamma))
    (hu : u = 2*alpha*rho - (beta+gamma-2)*rho*rho) :
    u = -rho*rho*(beta-gamma) ∧
    alpha*alpha+h2 = rho*rho*(1-gamma)*(beta-gamma) := by
  constructor <;> grind

-- Multiplying the minimum formula by four avoids all denominators.
theorem reflected_minimum (beta gamma rho u v min4 : K)
    (hu : u = -rho*rho*(beta-gamma))
    (hv : v = rho*rho*(1-gamma))
    (hm : min4 = 1-beta-4*beta*u-4*beta*v) :
    min4 = -(beta-1)*(1-4*beta*rho*rho) := by grind

-- If the reflected rank-two quadratic has negative minimum and beta>1,
-- its smaller positive eigenvalue is greater than one: impossible for
-- aa^T+ee^T with |e|=1.
theorem reflected_eigen_obstruction (beta gamma rho denom scale : K)
    (hb : 1<beta) (_hg : 0<gamma) (hg1 : gamma≤1)
    (hr : 0<rho) (hd : denom=(beta-1)*(1-4*beta*rho*rho))
    (hdpos : 0<denom) (hscale : scale*denom=1) :
    1<scale*(beta-gamma) := by
  have hb0 : 0<beta := by grind
  have hb1 : 0<beta-1 := by grind
  have hrr := OrderedRing.mul_pos hr hr
  have hbr := OrderedRing.mul_pos hb0 hrr
  have h4 : 0 < (4:K) := by grind
  have h4br := OrderedRing.mul_pos h4 hbr
  have hprod := OrderedRing.mul_pos hb1 h4br
  have hden : denom<beta-1 := by grind
  have hgap : denom<beta-gamma := by grind
  have hs : 0<scale := by
    by_cases hp : 0<scale
    · exact hp
    · have hn0 : 0≤-scale := by grind
      have hm := OrderedRing.mul_nonneg hn0 (show 0≤denom by grind)
      grind
  have hpos := OrderedRing.mul_pos hs (show 0<beta-gamma-denom by grind)
  grind

-- For the only possible two-ray case, the signed rho parameters in each
-- ray are roots of (s*t + A)^2 = 1/4 where 0<s<1. They cannot both
-- fit in the open interval (-1/2,1/2).
theorem signed_root_unique (s A t u : K)
    (hs : 0<s) (hs1 : s<1)
    (ht1 : -1<2*t) (ht2 : 2*t<1)
    (hu1 : -1<2*u) (hu2 : 2*u<1)
    (ht : (2*(s*t+A))*(2*(s*t+A))=1)
    (hu : (2*(s*u+A))*(2*(s*u+A))=1) : t=u := by
  have htCases : 2*(s*t+A)=1 ∨ 2*(s*t+A) = -1 := by grind
  have huCases : 2*(s*u+A)=1 ∨ 2*(s*u+A) = -1 := by grind
  have htu : -1<t-u ∧ t-u<1 := by grind
  have hl := OrderedRing.mul_pos hs (show 0<1+(t-u) by grind)
  have hh := OrderedRing.mul_pos hs (show 0<1-(t-u) by grind)
  have hprod : -1<s*(t-u) ∧ s*(t-u)<1 := by grind
  rcases htCases with ht'|ht' <;> rcases huCases with hu'|hu'
  · have he : s*(t-u)=0 := by grind
    grind
  · grind
  · grind
  · have he : s*(t-u)=0 := by grind
    grind

-- In the same-cylinder reconstruction with perpendicular a,e, signed
-- t satisfies the single quadratic in the proof. Two distinct roots
-- exhaust all roots (included to certify the sign consolidation).
theorem signed_quadratic_difference (b A t u : K)
    (h : (b-1)*t*t-2*A*t = (b-1)*u*u-2*A*u) :
    (t-u)*((b-1)*(t+u)-2*A)=0 := by grind

#print axioms top_ray_offset
#print axioms reflected_minimum
#print axioms reflected_eigen_obstruction
#print axioms signed_root_unique
#print axioms signed_quadratic_difference
end SectionMultiplicity18
