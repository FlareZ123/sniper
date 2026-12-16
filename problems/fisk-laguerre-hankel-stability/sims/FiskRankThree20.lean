import Std

namespace FiskRankThree20

set_option maxHeartbeats 1000000

private theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have := Rat.mul_nonneg hn hn
    grind

private theorem cancel_nonneg (a b : Rat) (ha : 0 < a) (h : 0 ≤ a*b) : 0 ≤ b := by
  by_cases hb : 0 ≤ b
  · exact hb
  · have hlt : b < 0 := by grind
    have := Rat.mul_lt_mul_of_pos_left hlt ha
    grind

private theorem cancel_pos (a b : Rat) (ha : 0 < a) (h : 0 < a*b) : 0 < b := by
  by_cases hb : 0 < b
  · exact hb
  · have hle : b ≤ 0 := by grind
    have := Rat.mul_le_mul_of_nonneg_left hle (Rat.le_of_lt ha)
    grind

def G (v u : Rat) : Rat := (1+v)*u-v*u*u-v*v

/-- Exact chord identity and nonnegativity on the interval. -/
theorem chord (v a b u : Rat) (hv : 0 ≤ v) (ha : a ≤ u) (hb : u ≤ b)
    (hGa : 0 ≤ G v a) (hGb : 0 ≤ G v b) : 0 ≤ G v u := by
  by_cases h : a = b
  · have : a = u := by grind
    grind
  · have hba : 0 < b-a := by grind
    have h1 := Rat.mul_nonneg (show 0 ≤ b-u by grind) hGa
    have h2 := Rat.mul_nonneg (show 0 ≤ u-a by grind) hGb
    have h3 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hv (Rat.le_of_lt hba))
      (show 0 ≤ u-a by grind)) (show 0 ≤ b-u by grind)
    have he : (b-a)*G v u = (b-u)*G v a+(u-a)*G v b+v*(b-a)*(u-a)*(b-u) := by
      unfold G
      grind
    exact cancel_nonneg (b-a) (G v u) hba (by grind)

/-- The lower endpoint is positive after clearing its positive square denominator. -/
theorem lower_endpoint (v a : Rat) (hv : 0 ≤ v) (hv1 : v ≤ 1)
    (ha : a*(1+v*v) = 2*v) : 0 ≤ G v a := by
  have hvv := sq_nonneg v
  have hd : 0 < 1+v*v := by grind
  have hd2 := Rat.mul_pos hd hd
  have h0 := Rat.mul_nonneg hv (show 0 ≤ 1-v by grind)
  have h1 := Rat.mul_nonneg h0 (sq_nonneg (v+1))
  have h2 := Rat.mul_nonneg h1 (show 0 ≤ v*v-v+2 by grind)
  have hsq : a*a*((1+v*v)*(1+v*v)) = 4*v*v := by
    have hh := congrArg (fun x : Rat => x*x) ha
    grind
  have hlin : a*((1+v*v)*(1+v*v)) = 2*v*(1+v*v) := by
    have hh := congrArg (fun x : Rat => x*(1+v*v)) ha
    grind
  have he : ((1+v*v)*(1+v*v))*G v a = v*(1-v)*(v+1)*(v+1)*(v*v-v+2) := by
    unfold G
    have hlin2 := congrArg (fun x : Rat => (1+v)*x) hlin
    have hsq2 := congrArg (fun x : Rat => v*x) hsq
    grind
  exact cancel_nonneg _ _ hd2 (by grind)

/-- The upper endpoint of the covariance interval. -/
theorem upper_endpoint (v b : Rat) (hv : 0 ≤ v) (hv1 : v ≤ 1)
    (hb : b*(1+v) = 3-v) : 0 ≤ G v b := by
  have hvv := sq_nonneg v
  have hvvv := Rat.mul_nonneg hvv hv
  have hd : 0 < 1+v := by grind
  have hd2 := Rat.mul_pos hd hd
  have hp := Rat.mul_nonneg (show 0 ≤ 1-v by grind)
    (show 0 ≤ v*v*v+5*v*v-v+3 by grind)
  have hsq : b*b*((1+v)*(1+v)) = (3-v)*(3-v) := by
    have hh := congrArg (fun x : Rat => x*x) hb
    grind
  have hlin : b*((1+v)*(1+v)) = (3-v)*(1+v) := by
    have hh := congrArg (fun x : Rat => x*(1+v)) hb
    grind
  have he : ((1+v)*(1+v))*G v b = (1-v)*(v*v*v+5*v*v-v+3) := by
    unfold G
    have hlin2 := congrArg (fun x : Rat => (1+v)*x) hlin
    have hsq2 := congrArg (fun x : Rat => v*x) hsq
    grind
  exact cancel_nonneg _ _ hd2 (by grind)

/-- Cleared covariance and Cauchy inequalities at a hypothetical crossing.
    v = 4 E[a], u = (E[b]/E[a])^2, x = (A/B)*sqrt(u),
    L = 1 - v(1+u)/2, t = (y+2B)/B.
    These polynomial inequalities are inconsistent when c >= 1. -/
theorem no_crossing (v u x L t a b : Rat)
    (hv : 0 < v) (hu : 0 < u) (hx : v ≤ x)
    (hCov : u*(1+v) ≤ 3-v)
    (hL : 2*L = 2-v*(1+u))
    (hpar : x*x+2*L*x ≤ u)
    (ht : 2 < t) (hEq : u*t*(L+x) = u+x*x)
    (ha : a*(1+v*v) = 2*v) (hb : b*(1+v) = 3-v) : False := by
  have hv0 := Rat.le_of_lt hv
  have hvv := sq_nonneg v
  have hCovV := Rat.mul_le_mul_of_nonneg_left hCov hv0
  have hLmult := congrArg (fun q : Rat => (1+v)*q) hL
  have hLV : 0 < L+v := by
    have h : 0 < (1+v)*(L+v) := by grind
    exact cancel_pos _ _ (by grind) h
  have hmon := Rat.mul_nonneg (show 0 ≤ x-v by grind) (show 0 ≤ x+v+2*L by grind)
  have hp : v*v+2*L*v ≤ u := by grind
  have hLv := congrArg (fun q : Rat => v*q) hL
  have hlo : 2*v ≤ u*(1+v*v) := by grind
  have hm1 := Rat.mul_le_mul_of_nonneg_right hlo (show 0 ≤ 1+v by grind)
  have hm2 := Rat.mul_le_mul_of_nonneg_right hCov (show 0 ≤ 1+v*v by grind)
  have hprod : 0 ≤ (1-v)*(3+v*v) := by grind
  have hv1 : v ≤ 1 := by
    have h : 0 ≤ (3+v*v)*(1-v) := by grind
    have := cancel_nonneg _ _ (show 0 < 3+v*v by grind) h
    grind
  have hL0 : 0 ≤ L := by
    have h : 0 ≤ (1+v)*L := by grind
    exact cancel_nonneg _ _ (by grind) h
  have ha_le : a ≤ u := by
    have h : 0 ≤ (1+v*v)*(u-a) := by grind
    have := cancel_nonneg _ _ (show 0 < 1+v*v by grind) h
    grind
  have hb_ge : u ≤ b := by
    have h : 0 ≤ (1+v)*(b-u) := by grind
    have := cancel_nonneg _ _ (show 0 < 1+v by grind) h
    grind
  have hG := chord v a b u hv0 ha_le hb_ge (lower_endpoint v a hv0 hv1 ha) (upper_endpoint v b hv0 hv1 hb)
  unfold G at hG
  have hLu := congrArg (fun q : Rat => u*q) hL
  have hTwo : u+v*v ≤ 2*u*(L+v) := by grind
  have hX : 0 < L+x := by grind
  have hdiff : L*(x+v)+v*x-u ≤ 0 := by
    have h1 := Rat.mul_nonneg (show 0 ≤ x-v by grind) (Rat.le_of_lt hX)
    grind
  have hcomp := Rat.mul_le_mul_of_nonneg_left hdiff (show 0 ≤ x-v by grind)
  have hle : (u+x*x)*(L+v) ≤ (u+v*v)*(L+x) := by grind
  have hupper := Rat.mul_le_mul_of_nonneg_right hTwo (Rat.le_of_lt hX)
  have hstrict1 := Rat.mul_lt_mul_of_pos_left ht hu
  have hstrict2 := Rat.mul_lt_mul_of_pos_right hstrict1 hX
  have hstrict3 : 2*u*(L+x) < u+x*x := by grind
  have hstrict4 := Rat.mul_lt_mul_of_pos_right hstrict3 hLV
  grind

#print axioms chord
#print axioms lower_endpoint
#print axioms upper_endpoint
#print axioms no_crossing
end FiskRankThree20
