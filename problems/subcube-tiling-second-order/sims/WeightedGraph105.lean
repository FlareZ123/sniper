import Std

set_option autoImplicit false
namespace WeightedGraph105

-- Algebra for the exact two-level log derivative: lambda = p*(p+2),
-- b >= a^2/lambda is the weighted Cauchy-Schwarz step.
theorem contraction_square (a p l : Rat) (hl : l=p*(p+2)) :
    p*p*(1+a)-l*a+a*a=(a-p)^2 := by grind

theorem contraction_cleared (a b p l : Rat)
    (hl : l=p*(p+2)) (hc : a*a <= l*b) :
    l*(a-b) <= p*p*(1+a) := by
  have h := contraction_square a p l hl
  have hs : 0 <= (a-p)^2 := by
    by_cases hpos : 0 <= a-p
    · have hmul := Rat.mul_nonneg hpos hpos
      grind
    · have hneg : 0 <= p-a := by grind
      have hmul := Rat.mul_nonneg hneg hneg
      grind
  have he : p*p*(1+a)-l*(a-b)=(a-p)^2+(l*b-a*a) := by grind
  grind

-- The one-step derivative of the mean field density wrt log activity
-- has x*r/(1+x); log derivatives can be controlled on the full domain.
theorem reciprocal_remainder (r z q : Rat)
    (h : z*(1+r*q)=r) : z-r = -r*r*q+r*r*z*q*q := by grind

-- Two convenient equivalent expressions for the canonical pressure
-- derivative factor, after clearing denominators.
theorem meanfield_scaling (x r l : Rat) (hr : x+r=1) (hl : l*r*r=x) :
    (1+2*l*r)*r=1+x := by grind

-- For an odd cut with t original vertices on its smaller-original side,
-- this is the entire small-t algebra. beta=y*tau, alpha=1-y.
theorem cut_small (t beta : Rat) (ht : 1 <= t) (h : beta*t <= 1) :
    1 <= t*(1-beta*(t-1)) := by
  have h1 : 0 <= t-1 := by grind
  have h2 : 0 <= 1-beta*t := by grind
  have h3 := Rat.mul_nonneg h1 h2
  grind

theorem cut_large (t beta alpha : Rat) (ht : 0 <= t)
    (h : 1 <= beta*t) (ha : beta <= alpha) : 1 <= alpha*t := by
  have h1 : 0 <= alpha-beta := by grind
  have h2 := Rat.mul_nonneg h1 ht
  grind

-- Dummy contribution: N times its weight, where s=dummy count,
-- d=selected dummies. The cut is minimized by d=0 when t<=N/2.
theorem dummy_cut (N t s d : Rat) (hd : 0 <= d) (ht : 2*t <= N) :
    t*s <= t*(s-d)+(N-t)*d := by
  have h := Rat.mul_nonneg hd (show 0 <= N-2*t by grind)
  grind

-- The original capacity and dummy contribution add to the exact
-- expression used for the small-side inequality (all denominators cleared).
theorem odd_cut_capacity (N t s y tau : Rat)
    (hs : s=N*(1-y)) :
    N*y*(t-t*(t-1)*tau)+t*s=N*t*(1-y*tau*(t-1)) := by grind

-- Degree and counting arithmetic for weighted permanent completion.
theorem weighted_completion (N k s : Rat) (hk : k+s=N) :
    k+s=N ∧ (N+s)-k=2*s := by grind

-- Exact cancellation in the sharp lower bound for entropy from a
-- random fixed-size matching on an augmented graph (scale N=1).
theorem entropy_gap (y a : Rat) (ha : y+a=1) :
    2*a-2*(2-y)+y=-(2-y) := by grind

-- A feasible law with integer mean m can be made fixed-size by
-- swapping an augmenting component between a smaller and larger atom.
theorem variance_drop (a b m : Rat) (ha : a+1 <= m) (hb : m+1 <= b) :
    (a+1-m)^2+(b-1-m)^2 <= (a-m)^2+(b-m)^2-2 := by
  have h : (a-m)^2+(b-m)^2-((a+1-m)^2+(b-1-m)^2)=2*(b-a-1) := by grind
  grind

-- Odd-set constraint under the exact parity-sensitive threshold.
theorem odd_internal_degree_bound (t y w : Rat) (hw : 2*w <= t)
    (hy : 0 <= y) (h : y*t <= t-1) : 2*y*w <= t-1 := by
  have hh := Rat.mul_nonneg hy (show 0 <= t-2*w by grind)
  grind

theorem odd_internal_entry_bound (t y w tau : Rat) (hw : 2*w <= t*(t-1)*tau)
    (hy : 0 <= y) (ht : 1 <= t) (h : y*t*tau <= 1) : 2*y*w <= t-1 := by
  have hh := Rat.mul_nonneg hy (show 0 <= t*(t-1)*tau-2*w by grind)
  have hh2 := Rat.mul_nonneg (show 0 <= t-1 by grind) (show 0 <= 1-y*t*tau by grind)
  have hh3 : y*(t*(t-1)*tau-2*w)+(t-1)*(1-y*t*tau)=t-1-2*y*w := by grind
  grind

#print axioms contraction_square
#print axioms contraction_cleared
#print axioms reciprocal_remainder
#print axioms meanfield_scaling
#print axioms cut_small
#print axioms cut_large
#print axioms dummy_cut
#print axioms odd_cut_capacity
#print axioms weighted_completion
#print axioms entropy_gap
#print axioms variance_drop
#print axioms odd_internal_degree_bound
#print axioms odd_internal_entry_bound
end WeightedGraph105
