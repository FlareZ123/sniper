import Lean
namespace AsymmetricTwoBlock18
-- The range t >= 1000 and r >= ceil(9*t/4)+20 is encoded by
-- c = r-2*t, 4*c >= t+80.  q=t-c and s=t+2*c.
theorem setup (t r c q s : Int) (ht : 1000<=t) (hc : 4*c>=t+80)
    (hr : r=2*t+c) (hq : q=t-c) (hs : s=t+2*c) (hq0 : 1<=q) :
    s<r ∧ q<s ∧ 2*s>3*t ∧ 2*s-r=3*c ∧ r+s=3*t+3*c ∧
    32<2*c ∧ 2*(2*c-2)>t := by omega

theorem short_outer (t c d h q : Int) (ht : 1000<=t) (hc : 4*c>=t+80)
    (hd : 1<=d ∧ d<=32) (hh : 2*h<=d) (hq : q=t-c) :
    3*c>d+h ∧ 3*c-d-h>q ∧ 4*c+1-t>d := by omega

theorem minimal_gap_isolation (t c d k : Int) (ht : 1000<=t)
    (hc : 4*c>=t+80) (hd : d<=t+1) (hk : 0<=k ∧ 32*k<=t) :
    4*t+2*c+1-d>3*t+k ∧ 3*c+1>2*k ∧ 2*c>k := by omega

theorem giant_core_count (t c q d h k : Int) (ht : 1000<=t)
    (hc : 4*c>=t+80) (hq : q=t-c) (hd : 1<=d ∧ d<=2*c-2)
    (hh : 2*h<=d) (hk : 32*k<=t) :
    2*t+2*c+1-d>2*t+2 ∧ q+h+1<=t ∧
    (2*t+2*c+1-d)-(q+h+1)-q>=c+3 ∧ c+3>k := by omega

theorem central_prune (t c d k : Int) (ht : 1000<=t)
    (hc : 4*c>=t+80) (hd : d<=2*c-2) (hk : 32*k<=t) :
    3*t+3*c+1-d>3*t+k := by omega

theorem upper_block_holes (t c d0 h p : Int) (hc : 4*c>=t+80)
    (hh : 2*h<=d0) (hp : 2*p<=t-c+h) :
    (d0<=2*c-2 -> p+1<=2*c-2) ∧
    (d0>=2*c-1 -> p+1<d0) := by omega

theorem unique_gap (t c e f : Int) (hc : 4*c>=t+80)
    (he : e>=2*c-1) (hf : f>=2*c-1) : (e-1)+(f-1)>t := by omega

theorem far_negative (t c h e : Int) (hc : 4*c>=t+80)
    (hh : h>4*c) (he : e<=t+1) : h-e>0 := by omega

theorem disjoint_windows (t r c s p h e L : Int) (hc : 4*c>=t+80)
    (hr : r=2*t+c) (hs : s=t+2*c) (hp : s<p ∧ p<=r)
    (hh : h<=r) (he : e>=1) (hL : L=h-e ∧ 0<L) :
    L-p<h-s ∧ 2*s-h+1>0 ∧ r+L-p+1>0 ∧
    (2*s-h+1)+(r+L-p+1)>3*t-e+1 := by omega

theorem minimum_common_window (t r c s q x d e : Int)
    (ht : 1000<=t) (hc : 4*c>=t+80) (hr : r=2*t+c) (hs : s=t+2*c) (hq : q=t-c)
    (hd : 1<=d ∧ d<=t+1) (he : d<=e) (hx : x+d<=s) :
    (x>=q -> 2*r-(x+d)+1>2*t+1) ∧
    (x<q ∧ x+d>q -> r+s-d+1>2*t+1) ∧
    (x<q ∧ x+d<=q ∧ x> -4*c -> 2*s+x+1>2*t+1) := by omega

#print axioms setup
#print axioms short_outer
#print axioms minimal_gap_isolation
#print axioms giant_core_count
#print axioms central_prune
#print axioms upper_block_holes
#print axioms unique_gap
#print axioms far_negative
#print axioms disjoint_windows
#print axioms minimum_common_window
end AsymmetricTwoBlock18
