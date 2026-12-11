import Std
set_option maxHeartbeats 0
namespace ShortCylinderBounds81

-- Outward bad-pair scan: eliminate number b of bad pairs.
theorem one_side (b d q t : Int)
    (hd : 0 ≤ d) (hb : 2*b ≤ q) (h : t ≤ 2*b*(d+q-b)) : 2*t ≤ q*q+2*d*q := by
  have hq : 0 ≤ q-2*b := by omega
  have hs := Int.mul_nonneg hq hq
  have hm := Int.mul_nonneg hd hq
  have he : (q-2*b)*(q-2*b) + 2*(2*b*(d+q-b)) + 2*(d*(q-2*b)) = q*q+2*d*q := by grind
  omega

-- Combining the two side budgets, including the possibly deleted base vertex.
theorem two_sides (d p q l r s : Int)
    (hd : 0 ≤ d) (hp : 0 ≤ p) (hq : 0 ≤ q) (hS : d+p+q ≤ s)
    (hl : 2*l ≤ p*p+2*d*p) (hr : 2*r ≤ q*q+2*d*q) :
    2*(l+r) ≤ s*s := by
  have hm := Int.mul_nonneg hp hq
  have hn := Int.mul_nonneg hd hd
  have hs : 0 ≤ s-(d+p+q) := by omega
  have ht : 0 ≤ s+(d+p+q) := by omega
  have hv := Int.mul_nonneg hs ht
  have he : (s-(d+p+q))*(s+(d+p+q)) + d*d + 2*(p*q) + p*p+2*d*p+q*q+2*d*q = s*s := by grind
  omega

-- Integer comparison with the residual half, including odd residual order.
-- n = w*L + 2*w/3, expressed without division as 3*n = 3*w*L+2*w.
theorem balanced_exclusion (w L n q t : Int)
    (hw : 6 ≤ w) (hL : 2 ≤ L) (hq : 0 ≤ q) (hqw : q < w) (hqL : q < L)
    (hn : 3*n = 3*(w*L)+2*w)
    (ht : 6*t ≤ 3*(q*q)+2*q+2) : 2*(n-q-t) ≥ n-q+2 := by
  have h1 : 0 ≤ w-(q+1) := by omega
  have h2 : 0 ≤ L-(q+1) := by omega
  have h3 : 0 ≤ q+1 := by omega
  have h4 := Int.mul_nonneg h1 h2
  have h5 := Int.mul_nonneg h1 h3
  have h6 := Int.mul_nonneg h2 h3
  have he : w*L = (w-(q+1))*(L-(q+1))+(w-(q+1))*(q+1)+(L-(q+1))*(q+1)+q*q+2*q+1 := by grind
  omega

-- Odd height with a good adjacent row pair; one unpaired row costs ≤q extra vertices.
theorem odd_good_pair (w L n q t : Int)
    (hw : 6 ≤ w) (hq : 0 ≤ q)
    (hqw : q < w) (hqL : q < L) (hextra : q+2 ≤ w ∨ q+2 ≤ L)
    (hn : 3*n = 3*(w*L)+2*w)
    (ht : 6*t ≤ 3*(q*q)+8*q+2) : 2*(n-q-t) ≥ n-q+2 := by
  have hw1 : 0 ≤ w-(q+1) := by omega
  have hL1 : 0 ≤ L-(q+1) := by omega
  have hqp : 0 ≤ q+1 := by omega
  have hmul := Int.mul_nonneg hw1 hL1
  have hsum : 0 ≤ w+L-2*(q+1)-1 := by omega
  have hmul2 := Int.mul_nonneg hsum hqp
  have he : w*L = (w-(q+1))*(L-(q+1))+(w+L-2*(q+1)-1)*(q+1)+q*q+3*q+2 := by grind
  omega

-- Alt 0,2,...,0 deletion profile, a double deletion within one even-row pair.
-- W = w/2, L=2m+1. The strip bound is 2*m²+2; all cap vertices may be outside C.
theorem odd_double (W m n t : Int)
    (hW : 3 ≤ W) (hm : 1 ≤ m) (hWM : m+1 ≤ W)
    (hn : 3*n = 3*(2*W*(2*m+1))+4*W)
    (ht : 3*t ≤ 3*(2*(m*m)+2)+4*W) : 2*(n-2*m-t) ≥ n-2*m+2 := by
  have hnon : 0 ≤ W-m-1 := by omega
  have hm0 : 0 ≤ m := by omega
  have hmul := Int.mul_nonneg hm0 hnon
  have he : 2*W*(2*m+1) = 4*(m*m)+4*m+4*(m*(W-m-1))+2*W := by grind
  by_cases h : m=1
  · subst m
    simp at he ht hn
    omega
  · have h2 : 2 ≤ m := by omega
    omega

#print axioms one_side
#print axioms two_sides
#print axioms balanced_exclusion
#print axioms odd_good_pair
#print axioms odd_double
end ShortCylinderBounds81
