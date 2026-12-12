import Std.Tactic

namespace OddStarMutual7

theorem mutual_image (d m u : Nat) (he : d <= m+2)
    (hm : m <= 1) (hu : 2 <= u) (hmiss : u+2 <= d) : False := by omega

theorem high_tail (k q h s : Int) (hk : k >= 5) (hq : q <= 4*k)
    (hh : q+7*h <= 5*k) (hs : s = 27*k-12-3*(2*q+h))
    (hn : 0 <= q) : q <= 7*s := by
  by_cases hk6 : k >= 6
  · omega
  · have hk5 : k = 5 := by omega
    subst k
    by_cases hq20 : q = 20
    · omega
    · omega

theorem low_q4 (q h s : Int) (hq : q <= 11) (hh : q+7*h <= 20)
    (hs : s = 96-3*(2*q+h)) (hn : 0 <= h) : h <= 7*s := by omega

theorem mutual_bound (lam r x i ie we a1 ap q dq t t3 v uh se f uq : Int)
    (hx : 0 <= x) (hie : 0 <= ie) (hwe : 0 <= we)
    (ha1 : 0 <= a1) (hap : 0 <= ap) (hq : 0 <= q) (hdq : 0 <= dq)
    (ht : 0 <= t) (ht3 : 0 <= t3) (hv : 0 <= v) (huh : 0 <= uh)
    (hse : 0 <= se) (hf : 0 <= f) (huq : 0 <= uq)
    (hi : i = 2*x+ie)
    (hF : f = 8*a1+6*ap+3*uq+4*uh-18*t-30*t3)
    (hL : 8*lam = 3*f+24*x+6*ap+3*uq+12*dq+192*q+12*uh+30*t+66*t3+192*v+24*ie+24*we+8*se)
    (hR : r <= i+4*x+16*we+7*a1+11*ap+5*q+dq+8*t+12*t3+12*v+18*uh+7*se) : r <= 10*lam := by omega

theorem y_bound (lam r y we : Int) (hr : r <= 10*lam)
    (hw : 3*we <= lam) (hy : y <= 2*r+we) : 3*y <= 61*lam := by omega

theorem zeros_bound (lam h q v se : Int)
    (hq : 0 <= q) (hv : 0 <= v) (hs : 0 <= se)
    (hcert : 192*q+192*v+8*se <= 8*lam)
    (hh : h <= q+2*v+7*se) : h <= 7*lam := by omega

theorem odd_inbound_bound (lam r h odd : Int) (hr : r <= 10*lam)
    (hh : h <= 7*lam) (ho : odd <= 4*r+h) : odd <= 47*lam := by omega

theorem parity_low (m d u : Nat) (he : d=m+2) (hm : 2*m <= d)
    (hu : d=2*u) : m=0 ∨ m=2 := by omega

theorem parity_high (m d u : Nat) (he : d=m+1) (hm : 2*m <= d)
    (hu : d=2*u) : m=1 ∧ d=2 := by omega

end OddStarMutual7
#print axioms OddStarMutual7.mutual_image
#print axioms OddStarMutual7.high_tail
#print axioms OddStarMutual7.low_q4
#print axioms OddStarMutual7.mutual_bound
#print axioms OddStarMutual7.y_bound
#print axioms OddStarMutual7.zeros_bound
#print axioms OddStarMutual7.odd_inbound_bound
#print axioms OddStarMutual7.parity_low
#print axioms OddStarMutual7.parity_high
