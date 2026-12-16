import Std
set_option maxHeartbeats 0
namespace BalancedDomination
theorem subcubic_count_identity
    (a b d1 d2 e1 e2 z n W : Int)
    (hw : a - b + d1 + d2 - e1 - e2 = W)
    (hd : 3*(a-b) + 4*(d1+d2-e1-e2) = 0)
    (hc : a+d1+2*d2 = b+e1+2*e2)
    (hn : n = a+b+d1+d2+e1+e2+z) :
    a-b = 4*W ∧ e2-d2 = W ∧ e1-d1 = 2*W ∧
    n-11*W = 3*b+4*d1+2*d2+(z-(a+2*d1)) := by
  omega

theorem subcubic_extremal_bound
    (a b d1 d2 e1 e2 z n W : Int)
    (hw : a-b+d1+d2-e1-e2 = W)
    (hd : 3*(a-b)+4*(d1+d2-e1-e2) = 0)
    (hc : a+d1+2*d2 = b+e1+2*e2)
    (hn : n = a+b+d1+d2+e1+e2+z)
    (hb : 0 ≤ b) (h1 : 0 ≤ d1) (h2 : 0 ≤ d2)
    (hz : a+2*d1 ≤ z) :
    11*W ≤ n := by
  omega

theorem subcubic_even_weight
    (d2 e2 p q W : Int)
    (hp : d2 = 2*p) (hq : e2 = 2*q)
    (hw : e2-d2 = W) :
    W = 2*(q-p) := by
  omega

theorem subcubic_rounded_bound
    (n W t : Int) (h : 11*W ≤ n) (he : W = 2*t) :
    W ≤ 2*(n/22) := by
  omega

#print axioms subcubic_count_identity
#print axioms subcubic_extremal_bound
#print axioms subcubic_even_weight
#print axioms subcubic_rounded_bound
end BalancedDomination
