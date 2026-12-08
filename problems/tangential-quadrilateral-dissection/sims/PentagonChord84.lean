import Std

/- Scalar algebra for the angle criterion and monotone chord sweep.
   Rat statements; real trigonometry, strict convexity, and continuity are
   handled analytically in the manuscript. No native_decide or sorry. -/
namespace PentagonChord84

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have H := Rat.mul_nonneg hn hn
    have e : (-x)*(-x)=x*x := by grind
    rwa [e] at H

-- The orthonormal-coordinate squared distance to the far edge.
theorem far_norm (h H c s : Rat) (unit : c*c+s*s=1) :
    (h-H*c)*(h-H*c)+(H*s)*(H*s)=H*H+h*h-2*h*H*c := by
  grind

-- The far-edge projection excludes a stationary point outside the segment.
-- z is |h|, with z≤delta and 0≤|cos p|=u<1.
theorem far_margin (H h z c s u delta ell : Rat)
    (hH : H=ell+delta) (hd : 0<delta) (hl : 0≤ell)
    (hz : 0≤z) (hzd : z≤delta) (hz2 : z*z=h*h)
    (hu : 0≤u) (hu1 : u<1) (hc : h*c≤z*u)
    (unit : c*c+s*s=1) :
    ell*ell < (h-H*c)*(h-H*c)+(H*s)*(H*s) := by
  have Hp : 0<H := by grind
  have Hz : 0≤H-z := by grind
  have Hge : ell≤H-z := by grind
  have q1 : 0≤(H-z-ell)*(H-z+ell) :=
    Rat.mul_nonneg (by grind) (by grind)
  have q2 : ell*ell≤(H-z)*(H-z) := by grind
  have q3 : 0≤2*H*(z*u-h*c) := Rat.mul_nonneg (by grind) (by grind)
  have q4 : 0≤2*H*z*(1-u) := Rat.mul_nonneg (by exact Rat.mul_nonneg (by grind) hz) (by grind)
  have E := far_norm h H c s unit
  by_cases h0 : z=0
  · have m : ell<H := by grind
    have m2 : 0<(H-ell)*(H+ell) := Rat.mul_pos (by grind) (by grind)
    have hzero : h*h=0 := by grind
    have hx : h=0 := by grind
    grind
  · have zp : 0<z := by grind
    have q4p : 0<2*H*z*(1-u) := Rat.mul_pos (Rat.mul_pos (by grind) zp) (by grind)
    grind

-- The lower absolute-value inequality is automatic, leaving one scalar bound.
theorem angle_threshold (a delta cq cp h : Rat)
    (ha : 0<a) (hd : 0<delta) (hp : cp<1) (hgap : cp<cq)
    (hh : h=a*(cq-cp)-delta*cp) :
    (-delta≤h ∧ h≤delta) ↔ a*(cq-cp)≤delta*(1+cp) := by
  have z1 : 0<a*(cq-cp) := Rat.mul_pos ha (by grind)
  have z2 : 0<delta*(1-cp) := Rat.mul_pos hd (by grind)
  grind

-- Chord split imbalances and positive gap consequences.
theorem chord_pitot (sa sb sc sd se x L : Rat)
    (hC : sa+sc < L+x) (hD : sa+sd < L+(sc+sd-x)) :
    let dl := ((sb+sc)+L-(sa+sb)-x)/2
    let dr := (L+(sd+se)-(sc+sd-x)-(se+sa))/2
    0<dl ∧ 0<dr ∧ dl=(L-sa+sc-x)/2 ∧
      dr=(L-sa-sc+x)/2 ∧ dl+dr=L-sa := by
  dsimp
  grind

-- Strict variation of L-x and L+x along a segment (input is the
-- strict reverse triangle inequality, proved over R in the manuscript).
theorem chord_deltas_mono (sa sc x y Lx Ly : Rat)
    (h1 : Ly-Lx < y-x) (h2 : Lx-Ly < y-x) :
    (Ly-sa+sc-y)/2 < (Lx-sa+sc-x)/2 ∧
    (Lx-sa-sc+x)/2 < (Ly-sa-sc+y)/2 := by grind

-- Strict opposite signs for residuals when their length thresholds move.
theorem residual_mono (d1 d2 k1 k2 : Rat)
    (hd : d2<d1) (hk : k1<k2) : d2-k2 < d1-k1 := by grind

#print axioms far_norm
#print axioms far_margin
#print axioms angle_threshold
#print axioms chord_pitot
#print axioms chord_deltas_mono
#print axioms residual_mono
end PentagonChord84
