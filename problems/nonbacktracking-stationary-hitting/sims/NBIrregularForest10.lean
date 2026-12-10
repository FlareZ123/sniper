import Std

namespace NBIrregularForest10

-- Two-star shorting: exact loss from the sum of endpoint shares.
theorem two_star_loss (s t ell : Rat)
    (h : (1-s*t)*ell=s+t-2*s*t) :
    (1-s*t)*(s+t-ell)=s*t*(2-s-t) := by grind

-- The endpoint share comparison used for the resistance lower bound.
theorem share_harmonic (s t sigma : Rat)
    (hs : 0<=s) (ht : 0<=t) (hS : s<=sigma) (hT : t<=sigma) :
    2*s*t<=sigma*(s+t) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hT hs
  have h2 := Rat.mul_le_mul_of_nonneg_left hS ht
  grind

theorem resistance_floor (s t sigma ell : Rat)
    (hs : 0<=s) (ht : 0<=t) (hS : s<=sigma) (hT : t<=sigma)
    (hSigma : sigma<=1) (h2 : (1-s*t)*ell=s+t-2*s*t) :
    (1-s*t)*((1-sigma)*(s+t)) <= (1-s*t)*ell := by
  have hh := share_harmonic s t sigma hs ht hS hT
  have ha : 0<=s*t := Rat.mul_nonneg hs ht
  have hb : 0<=s+t := by grind
  have hc : 0<=1-sigma := by grind
  have h3 := Rat.mul_nonneg (Rat.mul_nonneg ha hc) hb
  grind

-- Chord bound on the squared leverage relative to the shorted value.
theorem chord (w ell sigma : Rat)
    (h0 : ell<=w) (h1 : w<=1) (h2 : ell<=2*sigma) :
    w*w-ell*ell<=(1+2*sigma)*(w-ell) := by
  have h := Rat.mul_nonneg (show 0<=1+2*sigma-w-ell by grind)
    (show 0<=w-ell by grind)
  grind

-- Summed over edges, gives 2B<=A with conductance weights.
theorem weighted_amgm (c x y : Rat) (hc : 0<=c) :
    2*c*x*y<=c*(x*x+y*y) := by
  have h0 : 0<=(x-y)*(x-y) := by
    by_cases hxy : y<=x
    · exact Rat.mul_nonneg (by grind) (by grind)
    · have h : 0<=(y-x)*(y-x) := Rat.mul_nonneg (by grind) (by grind)
      grind
  have h := Rat.mul_nonneg hc h0
  grind

-- Simple graph cut boundary for a side of order s<=D.
theorem cut_small (D s : Rat) (hs : 1<=s) (hd : s<=D) :
    D<=s*(D+1-s) := by
  have h := Rat.mul_nonneg (show 0<=s-1 by grind) (show 0<=D-s by grind)
  grind

-- Moderate cut packing: for a chain segment of order <=D/2,
-- at most 2LD boundary edges force its order <=4L.
theorem chain_segment (D L s : Rat) (hD : 0<D) (hs : 0<=s)
    (hsmall : 2*s<=D) (hcut : s*(D+1-s)<=2*L*D) : s<=4*L := by
  have h := Rat.mul_nonneg hs (show 0<=D+2-2*s by grind)
  have h1 : D*s<=D*(4*L) := by grind
  exact Rat.le_of_mul_le_mul_left h1 hD

-- The first prefix crossing 4L has order below D/2.
theorem prefix_bound (D L p a : Rat) (hD : 16*L<D)
    (hp : p<=4*L) (ha : 4*a<=D) : 2*(p+a)<D := by grind

-- Branching process derivative identity for one undirected edge;
-- integration uses product rule and boundary values f(0)=1,f(infty)=0.
theorem symmetric_product (c x y dx dy : Rat) :
    c*x*dy+c*y*dx=c*(dx*y+x*dy) := by grind

-- Final combination of forest and leverage upper bounds.
theorem assemble (A B X F R J gap K E : Rat)
    (hX : X<=A+4*B+E) (hF : F<=A-B+K+E)
    (hJ : 3*J=X+2*F-3*R) (hR : 0<=R) (hg : gap<=J-A+E) :
    3*gap<=2*B+2*K+6*E := by grind

theorem final_coefficient (A B X : Rat) (hA : A<=X) (hB : 2*B<=A) :
    2*B/3<=X/3 := by grind

#print axioms two_star_loss
#print axioms share_harmonic
#print axioms resistance_floor
#print axioms chord
#print axioms weighted_amgm
#print axioms cut_small
#print axioms chain_segment
#print axioms prefix_bound
#print axioms symmetric_product
#print axioms assemble
#print axioms final_coefficient
end NBIrregularForest10
