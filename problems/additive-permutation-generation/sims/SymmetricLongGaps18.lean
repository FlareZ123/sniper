import Lean
namespace SymmetricLongGaps18

-- c = r - 2*t; r >= ceil(19*t/9)+4.  The integer bound on L is
-- L <= t/2 - d + 2.  All graph counting is proved in the manuscript.

theorem initial_ranges (t r c D d h k : Int)
    (ht : 64<=t) (hc : 9*c>=t+36) (hr : r=2*t+c)
    (hD : 0<=D ∧ 8*D<=t) (hd : 1<=d ∧ d<=t+1)
    (hh : 2*h<=D) (hk : 0<=k ∧ k<=9) :
    r-h-t>=t+2 ∧ 2*r+1-D>3*t ∧
    2*r+1-d>3*t+k ∧ 3*r-6*t+1>2*k ∧ 2*r-4*t>k := by omega

theorem long_budget (t c d : Int) (ht : 64<=t) (hc : 9*c>=t+36)
    (hd : d>=2*c) : 5*(d-1)>t := by omega

theorem medium_ranges (t r c d e K M S : Int)
    (ht : 64<=t) (hc : 9*c>=t+36) (hr : r=2*t+c)
    (hd : d>=2*c) (he : d<=e ∧ 2*(e+d-2)<=t)
    (hK : K=4*(e-d+1)) (hS : S=2*(e-d+1)+2)
    (hM : M=3*c+1-2*S) :
    2*r+1-e>3*t+K ∧ M>0 ∧ 3*c+1>K+S ∧
    2*c-K-(e-d)+M>0 ∧ 2*c-K-(e-d)+e-1>0 := by omega

theorem outer_position_sum (t r c p q K S M : Int)
    (hr : r=2*t+c) (hK : K<=2*S) (hM : M=3*c+1-2*S)
    (hpq : (p>=2*r-3*t+1-K ∧ q>=2*r-3*t+1) ∨
           (p>=2*r-3*t+1-S ∧ q>=2*r-3*t+1-S)) :
    p+q-r-1>=M := by omega

theorem outside_forbidden (r p h e j : Int)
    (hj : 1<=j ∧ j<e) (hout : j>r-p-h+e) :
    p+h-2*e+j>r-e := by omega

theorem central_sparse_bad (t r c d e : Int)
    (hc : 9*c>=t+36) (hr : r=2*t+c) (hd : d>=2*c)
    (he : e<=t-2*d+3) :
    2*r+1-e-2*t-(2*(e-d+1)+1)>t := by omega

theorem central_four_gaps (t r c d e L X v : Int)
    (ht : 64<=t) (hc : 9*c>=t+36) (hr : r=2*t+c) (hd : d>=2*c)
    (he : e<=t-2*d+3) (hL : 2*(L+d-2)<=t)
    (hX : X=2*r-3*t+1-L) (hv : v=t-4*(d-1)) :
    2*X+1-e-2*v>t := by omega

theorem slack_width (t r c e x R H P Q v : Int)
    (ht : 64<=t) (hc : 9*c>=t+36) (hr : r=2*t+c)
    (hp : x+e>=2*r-3*t+1) (hR : R=r-x-e)
    (hP : 2*P<=t ∧ 2*Q<=t) (hv : v=t-2*(e-1))
    (hH : 2*H<=e-2*c)
    (hcase : x<=R ∨ R<=2*H+Q) : x>P+v := by omega

theorem merge_bound (t r c e x v L R' : Int)
    (hc : 9*c>=t+36) (hr : r=2*t+c)
    (he : 2*e<=t+2) (hx : x>=2*r-3*t+1-e)
    (hv : v=t-2*(e-1)) (hL : L<=t ∧ L<=2*t-2*R')
    (hR : R'=r-x-e ∨ R'=x-1) : 2*x>2*L+v+2 := by
  rcases hR with hR|hR
  · by_cases h : 2*x > 2*t+v+2
    · omega
    · omega
  · omega

#print axioms initial_ranges
#print axioms long_budget
#print axioms medium_ranges
#print axioms outer_position_sum
#print axioms outside_forbidden
#print axioms central_sparse_bad
#print axioms central_four_gaps
#print axioms slack_width
#print axioms merge_bound
end SymmetricLongGaps18
