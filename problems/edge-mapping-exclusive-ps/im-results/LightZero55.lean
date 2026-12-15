import Std
set_option autoImplicit false

namespace LightZero55

-- Natural-number form avoids negative cardinality estimates.
theorem deletion (q k z o m h w : Nat)
    (hout : o ≤ 2*z) (hcover : q ≤ h+z+o+m)
    (hweight : 30*z+10*o+12*h ≤ 10*w)
    (hcap : w ≤ q+k) :
    14*z+2*q ≤ 10*k+12*m := by omega

theorem maximalZero (k z m : Nat) (hk : k ≤ 6)
    (h : 14*z+2*(4*k) ≤ 10*k+12*m) : z ≤ m := by omega

theorem lightInternal (r ext inside : Nat)
    (hred : 5 ≤ ext+r) (htags : ext+inside ≤ 4) :
    1 ≤ r ∧ inside+1 ≤ r := by omega

theorem lightSupport (r ext : Nat)
    (hr : r ≤ 3) (hred : 5 ≤ ext+r)
    (htags : ext ≤ 4) (hno : r = 3 → ext = 0) :
    1 ≤ r ∧ r ≤ 2 := by omega

theorem zeroSum (l z0 z1 z2 m0 m1 m2 B : Nat)
    (h0 : z0 ≤ m0) (h1 : z1 ≤ m1) (h2 : z2 ≤ m2)
    (hL : l ≤ z0+z1+z2) (hm : m0+m1+m2=2*B) :
    l ≤ 2*B := by omega

theorem externalCharge (L l0 l1 l2 e z : Nat)
    (h : e+5*L ≤ z+l0+l1+l2) :
    e+2*L ≤ z + (l0+l1+l2) := by omega

theorem q12Equality (n S L H B : Nat)
    (hn : 10 ≤ n) (hs : 4 ≤ S) (hh : 2 ≤ H)
    (hl : L ≤ 2*B) (ht : n+2*S+H+2*B ≤ 20+L) :
    n=10 ∧ S=4 ∧ H=2 := by omega

theorem q12Impossible (n S D L p0 p1 p2 B : Nat)
    (hn : 10 ≤ n) (hs : 4 ≤ S) (hd : D ≤ 3)
    (ho : 7 ≤ S+D) (h0 : 1 ≤ p0) (h1 : 1 ≤ p1)
    (_hodd0 : D=3 → 2 ≤ p0) (hodd1 : D=3 → 2 ≤ p1)
    (hl : L ≤ 2*B)
    (ht : n+2*S+p0+p1+p2+2*B ≤ 20+L) : False := by omega

#print axioms deletion
#print axioms maximalZero
#print axioms lightInternal
#print axioms lightSupport
#print axioms zeroSum
#print axioms externalCharge
#print axioms q12Equality
#print axioms q12Impossible

end LightZero55
