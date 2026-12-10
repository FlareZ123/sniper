import Lean

/- Exact rational inequalities in the harmonic-cut/contraction surgery.
   Graph, probability and asymptotic arguments are analytic. -/
namespace NBUniversalTree82

private theorem frac_le (a b c d : Rat) (hb : 0 < b) (hd : 0 < d)
    (h : a*d <= c*b) : a/b <= c/d := by
  have h1 := Rat.div_mul_cancel (a:=a) (show b ≠ 0 by grind)
  have h2 := Rat.div_mul_cancel (a:=c) (show d ≠ 0 by grind)
  apply Rat.le_of_mul_le_mul_right (c:=b*d) _ (Rat.mul_pos hb hd)
  grind

private theorem frac_lt (a b c d : Rat) (hb : 0 < b) (hd : 0 < d)
    (h : a*d < c*b) : a/b < c/d := by
  have h1 := Rat.div_mul_cancel (a:=a) (show b ≠ 0 by grind)
  have h2 := Rat.div_mul_cancel (a:=c) (show d ≠ 0 by grind)
  apply Rat.lt_of_mul_lt_mul_right (c:=b*d) _ (by grind [Rat.mul_nonneg])
  grind

-- Conductances incident to a common retained vertex have ratio strictly >1/2.
theorem incident_ratio (x y z : Rat) (hx : 1/6 <= x) (hy : 1/6 <= y)
    (hz : z < 1/2) (hpos : 0 < x+z) : (1:Rat)/2 < (x+y)/(x+z) := by
  apply frac_lt _ _ _ _ (by grind) hpos
  grind

-- The leaf improvement uses the sharper endpoint-degree ratio.
theorem leaf_ratio (d y z : Rat) (hd : 3 <= d) (hy : 1/6 <= y)
    (hz : z < 1/2) (hpos : 0 < 1/2-1/d+z) :
    (2*d-3)/(3*(d-1)) < (1/2-1/d+y)/(1/2-1/d+z) := by
  have hd0 : d ≠ 0 := by grind
  have h1 := Rat.div_mul_cancel (a:=(1:Rat)) hd0
  have h2 := Rat.mul_lt_mul_of_pos_left hz (show 0<2*d-3 by grind)
  have h3 := Rat.mul_le_mul_of_nonneg_left hy (show 0<=3*(d-1) by grind)
  apply frac_lt _ _ _ _ (by grind) hpos
  grind

theorem harmonic_fraction (m A : Rat) (hm : 0 < m) (hA : m/2 < A) :
    m/(m+4) < A/(A+2) := by
  apply frac_lt _ _ _ _ (by grind) (by grind)
  grind

theorem harmonic_cross (m c : Rat) (hm : 0 < m) (h : m/(m+4) < c) :
    m*(1-c) < 4*c := by
  have h1 := Rat.div_mul_cancel (a:=m) (show m+4 ≠ 0 by grind)
  have h2 := Rat.mul_lt_mul_of_pos_right h (show 0 < m+4 by grind)
  grind

theorem leaf_paid (d A : Rat) (hd : 3 <= d) (hA : (2*d-3)/3 < A) :
    2/3-1/d < A/(A+2) := by
  have h1 := Rat.div_mul_cancel (a:=(1:Rat)) (show d ≠ 0 by grind)
  have h2 := Rat.div_mul_cancel (a:=A) (show A+2 ≠ 0 by grind)
  have h3 := Rat.mul_lt_mul_of_pos_left hA (show 0 < d+3 by grind)
  have h4 := Rat.mul_nonneg (show 0 <= d-3 by grind) (show 0 <= 2*d-3 by grind)
  have hh : (2*d-3)*(A+2) < 3*d*A := by grind
  apply Rat.lt_of_mul_lt_mul_right (c:=d*(A+2)) _ (by grind [Rat.mul_nonneg])
  calc
    (2/3-1/d)*(d*(A+2)) = (2*d-3)*(A+2)/3 := by grind
    _ < d*A := by grind
    _ = (A/(A+2))*(d*(A+2)) := by grind

-- The generic normalized incidence charge; d >= delta+a.
theorem charge_bound (a delta d k : Rat) (ha : 0 <= a) (hk : 0 < k)
    (hdelta : k <= delta) (hd : delta+a <= d) :
    a/(delta*d) <= a/(k*(k+a)) := by
  have h0 := Rat.mul_nonneg (show 0<=delta-k by grind) (show 0<=d by grind)
  have h1 := Rat.mul_nonneg (show 0<=d-k-a by grind) (show 0<=k by grind)
  have hh : k*(k+a) <= delta*d := by grind
  apply frac_le _ _ _ _ (Rat.mul_pos (by grind) (by grind)) (Rat.mul_pos hk (by grind))
  exact Rat.mul_le_mul_of_nonneg_left hh ha

-- A charge on the other endpoint of a portless leaf is <= b/6 if b>=1.
theorem parallel_charge (b : Rat) (hb : 1 <= b) : b/(2*(b+2)) <= b/6 := by
  apply frac_le _ _ _ _ (by grind) (by grind)
  have h1 := Rat.mul_nonneg (show 0 <= b by grind) (show 0 <= b-1 by grind)
  grind

theorem parallel_paid (b : Rat) (hb : 0 < b) : b/6 < (7/32)*b := by grind

-- Concavity of a/(a+k): the exact arithmetic, not a sampled inequality.
theorem pair_concavity (a b k : Rat) (ha : 0 <= a) (hb : 0 <= b) (hk : 0 < k) :
    a/(a+k)+b/(b+k) <= 2*(a+b)/(a+b+2*k) := by
  have hA := Rat.div_mul_cancel (a:=a) (show a+k ≠ 0 by grind)
  have hB := Rat.div_mul_cancel (a:=b) (show b+k ≠ 0 by grind)
  have hC := Rat.div_mul_cancel (a:=2*(a+b)) (show a+b+2*k ≠ 0 by grind)
  have hp := Rat.mul_pos (Rat.mul_pos (show 0<a+k by grind) (show 0<b+k by grind)) (show 0<a+b+2*k by grind)
  have hs : 0 <= (a-b)*(a-b) := by
    by_cases h : 0 <= a-b
    · exact Rat.mul_nonneg h h
    · have h' := Rat.mul_nonneg (show 0<=b-a by grind) (show 0<=b-a by grind)
      grind
  have hsq := Rat.mul_nonneg (show 0<=k by grind) hs
  have L : (a/(a+k)+b/(b+k))*((a+k)*(b+k)) = a*(b+k)+b*(a+k) := by grind
  have I : 2*(a+b)*((a+k)*(b+k))-(a*(b+k)+b*(a+k))*(a+b+2*k) = k*((a-b)*(a-b)) := by grind
  apply Rat.le_of_mul_le_mul_right (c:=(a+k)*(b+k)*(a+b+2*k)) _ hp
  calc
    (a/(a+k)+b/(b+k))*((a+k)*(b+k)*(a+b+2*k)) = (a*(b+k)+b*(a+k))*(a+b+2*k) := by grind
    _ <= 2*(a+b)*((a+k)*(b+k)) := by grind
    _ = (2*(a+b)/(a+b+2*k))*((a+k)*(b+k)*(a+b+2*k)) := by grind

theorem two_pair_bound (a b : Rat) (ha : 0 <= a) (hb : 0 <= b) :
    a/(2*(a+2))+b/(2*(b+2)) <= (a+b)/(a+b+4) := by
  have h := pair_concavity a b 2 ha hb (by grind)
  have hA := Rat.div_mul_cancel (a:=a) (show a+2 ≠ 0 by grind)
  have hB := Rat.div_mul_cancel (a:=b) (show b+2 ≠ 0 by grind)
  have hC := Rat.div_mul_cancel (a:=a) (show 2*(a+2) ≠ 0 by grind)
  have hD := Rat.div_mul_cancel (a:=b) (show 2*(b+2) ≠ 0 by grind)
  have hE := Rat.div_mul_cancel (a:=2*(a+b)) (show a+b+4 ≠ 0 by grind)
  have hF := Rat.div_mul_cancel (a:=a+b) (show a+b+4 ≠ 0 by grind)
  have h1 : a/(a+2)=2*(a/(2*(a+2))) := by grind
  have h2 : b/(b+2)=2*(b/(2*(b+2))) := by grind
  have h3 : 2*(a+b)/(a+b+4)=2*((a+b)/(a+b+4)) := by grind
  grind

theorem three_pair_bound (a b : Rat) (ha : 0 <= a) (hb : 0 <= b) :
    a/(3*(a+3))+b/(3*(b+3)) <= 2*(a+b)/(3*(a+b+6)) := by
  have h := pair_concavity a b 3 ha hb (by grind)
  have hA := Rat.div_mul_cancel (a:=a) (show a+3 ≠ 0 by grind)
  have hB := Rat.div_mul_cancel (a:=b) (show b+3 ≠ 0 by grind)
  have hC := Rat.div_mul_cancel (a:=a) (show 3*(a+3) ≠ 0 by grind)
  have hD := Rat.div_mul_cancel (a:=b) (show 3*(b+3) ≠ 0 by grind)
  have hE := Rat.div_mul_cancel (a:=2*(a+b)) (show a+b+6 ≠ 0 by grind)
  have hF := Rat.div_mul_cancel (a:=2*(a+b)) (show 3*(a+b+6) ≠ 0 by grind)
  have h1 : a/(a+3)=3*(a/(3*(a+3))) := by grind
  have h2 : b/(b+3)=3*(b/(3*(b+3))) := by grind
  have h3 : 2*(a+b)/(a+b+6)=3*(2*(a+b)/(3*(a+b+6))) := by grind
  grind

theorem branch_half_charge (b : Rat) (hb : 0 <= b) :
    2*b/(3*(b+3)) <= b/(b+4) := by
  apply frac_le _ _ _ _ (by grind) (by grind)
  have h1 := Rat.mul_nonneg hb (show 0<=b+1 by grind)
  grind

theorem half_charge (r d : Rat) (hr : 0 <= r) (hd : 2 <= d) :
    2*r*(1/2-1/d) <= r := by
  have h1 := Rat.div_mul_cancel (a:=(1:Rat)) (show d ≠ 0 by grind)
  have h2 : 0 <= 1/d := by
    have h3 := frac_le 0 1 1 d (by grind) (by grind) (by grind)
    grind
  have h3 := Rat.mul_nonneg hr h2
  grind

-- The linear two-endpoint reserve is checked at w=0 and w=1/2.
theorem linear_endpoints (c r h w : Rat) (hw : 0 <= w) (hw' : w <= 1/2)
    (h0 : h < c) (h1 : 2*h < c+r) : h < c*(1-w)+r*w := by
  have h2 := Rat.mul_nonneg (show 0<=c-h by grind) (show 0<=1-2*w by grind)
  have h3 := Rat.mul_nonneg (show 0<=c+r-2*h by grind) hw
  by_cases hw0 : w = 0
  · grind
  · have h4 := Rat.mul_pos (show 0<c+r-2*h by grind) (show 0<w by grind)
    grind

-- Central inequality: if a cut edge is underpaid, its impurity plus the
-- nonlinear part of contraction supplies a strict reciprocal-degree margin.
theorem contraction_margin (c h m z j : Rat)
    (hm : 0 < m) (hh : 0 < h) (hc : 0 < c) (hc1 : c < 1)
    (hcut : m*(1-c) < 4*c) (hD : c*(1/2+z) <= h)
    (hcharge : 4*h <= m*(1/2-j)) : j < c*(1/2+z)-z := by
  have h1 := Rat.mul_lt_mul_of_pos_right hcut hh
  have h2 := Rat.mul_le_mul_of_nonneg_left hcharge (show 0<=c by grind)
  have h3 : (1-c)*h*m < (c*(1/2-j))*m := by grind
  have h4 := Rat.lt_of_mul_lt_mul_right h3 (show 0<=m by grind)
  have h5 := Rat.mul_le_mul_of_nonneg_left hD (show 0<=1-c by grind)
  have h6 : j*c < (c*(1/2+z)-z)*c := by grind
  exact Rat.lt_of_mul_lt_mul_right h6 (by grind)

-- Larger degrees: per-incidence charge <= 1/12.
theorem charge_per_incidence (a delta d : Rat) (ha : 1 <= a) (hdelta : 3 <= delta)
    (hd : delta+a <= d) : a/(delta*d) <= a/12 := by
  apply frac_le _ _ _ _ (Rat.mul_pos (by grind) (by grind)) (by grind)
  have h1 := Rat.mul_nonneg (show 0<=delta-3 by grind) (show 0<=d by grind)
  have h2 := Rat.mul_nonneg (show 0<=d-4 by grind) (show 0<=3 by grind)
  have h3 : 12 <= delta*d := by grind
  exact Rat.mul_le_mul_of_nonneg_left h3 (by grind)

-- Degree pairs (3,4) and (4,3): use the sharper weighted coefficient 1/15.
theorem pair34_many (a b : Rat) (ha : 2 <= a) (hb : 1 <= b) :
    a/(3*(3+a))+b/(4*(4+b)) <= (a+b)/15 := by
  have h1 : a/(3*(3+a)) <= a/15 := by
    apply frac_le _ _ _ _ (by grind) (by grind)
    have h := Rat.mul_nonneg (show 0<=a by grind) (show 0<=a-2 by grind)
    grind
  have h2 : b/(4*(4+b)) <= b/15 := by
    apply frac_le _ _ _ _ (by grind) (by grind)
    have h := Rat.mul_nonneg (show 0<=b by grind) (show 0<=1+4*b by grind)
    grind
  grind

theorem pair34_one (b : Rat) (hb : 1 <= b) :
    1/12+b/(4*(4+b)) <= (1+b)/15 := by
  have h1 : b/(4*(4+b)) <= b/20 := by
    apply frac_le _ _ _ _ (by grind) (by grind)
    have h := Rat.mul_nonneg (show 0<=b by grind) (show 0<=b-1 by grind)
    grind
  grind

-- For pair (3,3), m>=5, its concavity bound is sufficient.
theorem pair33_large (m h : Rat) (hm : 5 <= m)
    (hh : h <= 2*m/(3*(m+6))) : 4*h <= m/4 := by
  have h1 : 2*m/(3*(m+6)) <= m/16 := by
    apply frac_le _ _ _ _ (by grind) (by grind)
    have h := Rat.mul_nonneg (show 0<=m by grind) (show 0<=3*m-14 by grind)
    grind
  grind

-- The finite residual degree-3 pairs: these are exact rational boundaries.
theorem pair33_small_boundaries :
    (1:Rat)/12+1/12 = 1/6 /\
    (1:Rat)/15+2/15 < 3/14 /\
    (1:Rat)/12+2/18 < 3/14 /\
    (1:Rat)/12+3/18 = 1/4 /\
    (2:Rat)/18+2/15 < 1/4 /\
    (1:Rat)/4+1/5 > 1/4 /\
    (1:Rat)/5+1/5 > 1/4 := by grind

-- Exact scalar contraction-saving identity for one edge; the cluster case
-- is the sum, using total r at each vertex <=1 and degree monotonicity.
def P (d : Rat) := d/6-5/6+1/d

theorem penalty_merge (a b : Rat) :
    P a+P b-P (a+b-2) = -1/2+1/a+1/b-1/(a+b-2) := by
  unfold P
  grind

theorem impurity_merge (s x y : Rat) :
    (1-x-s*s)+(1-y-(1-s)*(1-s))-(1-x-y) = 2*s*(1-s) := by grind

theorem z_nonneg (s : Rat) : 0 <= 1/2-2*s*(1-s) := by
  by_cases h : 0<=s-1/2
  · have h1 := Rat.mul_nonneg h h
    grind
  · have h1 := Rat.mul_nonneg (show 0<=1/2-s by grind) (show 0<=1/2-s by grind)
    grind

#print axioms incident_ratio
#print axioms leaf_ratio
#print axioms harmonic_fraction
#print axioms harmonic_cross
#print axioms leaf_paid
#print axioms charge_bound
#print axioms parallel_charge
#print axioms parallel_paid
#print axioms pair_concavity
#print axioms two_pair_bound
#print axioms three_pair_bound
#print axioms branch_half_charge
#print axioms half_charge
#print axioms linear_endpoints
#print axioms contraction_margin
#print axioms charge_per_incidence
#print axioms pair34_many
#print axioms pair34_one
#print axioms pair33_large
#print axioms pair33_small_boundaries
#print axioms penalty_merge
#print axioms impurity_merge
#print axioms z_nonneg
end NBUniversalTree82
