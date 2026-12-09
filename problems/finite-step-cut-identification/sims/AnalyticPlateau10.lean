import Std
namespace AnalyticPlateau10

-- Algebra for a nonnegative curvature-controlled degree penalty.
theorem square_diff (a b c : Rat) :
    (a-c)^2-(b-c)^2=(a-b)*(a+b-2*c) := by grind

theorem square_diff_bound (a b c : Rat)
    (ha : 0<=a) (ha1 : a<=1) (hb : 0<=b) (hb1 : b<=1)
    (hc : 0<=c) (hc1 : c<=1) (hab : b<=a) :
    -2*(a-b)<=(a-c)^2-(b-c)^2 ∧
    (a-c)^2-(b-c)^2<=2*(a-b) := by
  rw [square_diff]
  constructor
  · have h := Rat.mul_nonneg (show 0<=a-b by grind) (show 0<=a+b-2*c+2 by grind)
    grind
  · have h := Rat.mul_nonneg (show 0<=a-b by grind) (show 0<=2-(a+b-2*c) by grind)
    grind

theorem score_difference (d d' p p' q q' : Rat) :
    (d+p*q)-(d'+p'*q') = (d-d')+p*(q-q')+(p-p')*q' := by grind

theorem score_lower_bound (d d' p p' q q' L : Rat)
    (hd : d'<=d) (hp : -L*(d-d')<=p-p')
    (hq0 : 0<=q') (hq1 : q'<=1) (hL : 0<=L) :
    (1-L)*(d-d')+p*(q-q') <= (d+p*q)-(d'+p'*q') := by
  rw [score_difference]
  have h1 := Rat.mul_nonneg (show 0<=p-p'+L*(d-d') by grind) hq0
  have h2 := Rat.mul_nonneg hL (show 0<=d-d' by grind)
  have h3 := Rat.mul_nonneg h2 (show 0<=1-q' by grind)
  grind

theorem score_strict_degree (d d' p p' q q' L : Rat)
    (hd : d'<d) (hp : -L*(d-d')<=p-p')
    (hq0 : 0<=q') (hq1 : q'<=1) (hL : 0<=L) (hL1 : L<1)
    (hpp : 0<=p) (hqq : q'<=q) : d'+p'*q'<d+p*q := by
  have h := score_lower_bound d d' p p' q q' L (by grind) hp hq0 hq1 hL
  have h1 := Rat.mul_pos (show 0<1-L by grind) (show 0<d-d' by grind)
  have h2 := Rat.mul_nonneg hpp (show 0<=q-q' by grind)
  grind

theorem score_strict_cycle (d p q q' : Rat) (hp : 0<p) (hq : q'<q) :
    d+p*q'<d+p*q := by
  have h := Rat.mul_pos hp (show 0<q-q' by grind)
  grind

-- Exact constants for the explicit rank-one/rank-two pair.
theorem pair_constants :
    (1:Rat)/4-1/8=1/8 ∧ (3:Rat)/4*(3/4)+1/8=11/16 ∧
    (5:Rat)/8*(1/2)=5/16 ∧ (5:Rat)/8*(3/4)=15/32 ∧
    (15:Rat)/32-5/16=5/32 ∧ ((5:Rat)/32)^2/12=25/12288 ∧
    (1:Rat)/8/4=1/32 := by decide +kernel

theorem conditional_variance (m x y : Rat) (hm : m=(x+y)/2) :
    (x*x+y*y)/2-m*m=((x-m)^2+(y-m)^2)/2 := by grind

#print axioms square_diff
#print axioms square_diff_bound
#print axioms score_difference
#print axioms score_lower_bound
#print axioms score_strict_degree
#print axioms score_strict_cycle
#print axioms pair_constants
#print axioms conditional_variance
end AnalyticPlateau10
