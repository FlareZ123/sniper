import Lean

namespace MixedEndpoint88

theorem reversal_sum (p q a b c d u v w : Nat)
    (hp : a+b+c+d=p) (hq : u+v+w=q) :
    (5*a+b+8*u+2*v)+(5*d+c+8*w+2*v) =
      p+4*q+4*(a+d+u+w) := by omega

theorem below26_forces_three (m h : Nat)
    (hm : m <= 25) (ht : 34 <= m + 4*h) : 3 <= h := by omega

theorem endpoint_bound (d f : Nat) (hd : d <= 28)
    (h : 27 <= 28-d+4*f) : d <= 4*f+1 := by omega

theorem endpoint_low (d f : Nat) (hd : 10 <= d)
    (h : d <= 4*f+1) : 3 <= f := by omega

theorem endpoint_degree_three (d : Nat) (hd : d <= 13)
    (h : Not (d = 13)) : d <= 12 := by omega

theorem profile_high (h deficit : Nat)
    (hh : h <= 17) (hs : 112 + deficit = 8*12+h) :
    (h=16 /\ deficit=0) \/ (h=17 /\ deficit=1) := by omega

theorem shared_twelve (a b : Nat) (ha : 5 <= a) (hb : 5 <= b)
    (h : a+b=12) (h7a : Not (a = 7)) (h7b : Not (b = 7)) : a=6 /\ b=6 := by omega

theorem shared_eleven (a b : Nat) (ha : 5 <= a) (hb : 5 <= b)
    (h : a+b=11) : (a=5 /\ b=6) \/ (a=6 /\ b=5) := by omega

theorem profile16_balance (a b h : Nat) (hlo : 5 <= h)
    (hhi : h <= 11) (he : h+6*a=8+6*b) : a=b /\ h=8 := by omega

theorem profile17_balance (a b h ell : Nat) (hlo : 5 <= h)
    (hhi : h <= 12) (hell : ell=5 \/ ell=6)
    (he : h+ell+6*a=14+6*b) : a=b := by omega

theorem pair_complete (c : Nat) (h : 24 <= 14+c) (hc : c <= 10) : c=10 := by omega

#print axioms reversal_sum
#print axioms below26_forces_three
#print axioms endpoint_bound
#print axioms endpoint_low
#print axioms endpoint_degree_three
#print axioms profile_high
#print axioms shared_twelve
#print axioms shared_eleven
#print axioms profile16_balance
#print axioms profile17_balance
#print axioms pair_complete
end MixedEndpoint88
