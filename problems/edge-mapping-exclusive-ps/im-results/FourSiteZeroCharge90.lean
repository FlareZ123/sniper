import Std
namespace Agent90

-- Graph bridges and sign assignments are in four-site-zero-charge-agent90.md.
theorem noShortLowOdd (p : Nat) (hp : p <= 2) (hcap : 5 <= 2 + p) : False := by omega

theorem noLabelLost (r m : Nat) (hr : r <= 4) (hm : m + r <= 4) : m < 5-r := by omega

theorem connectedCentralUndamaged (r m c : Int)
    (hr : 0 <= r) (hr4 : r <= 4) (hm : 0 <= m) (hm2 : m <= 2)
    (havail : r+m <= 4) (hc : 0 <= c)
    (himbalance : 5-r+2*c <= 2+m) : c = 0 ∧ 1 <= r := by omega

theorem noNegativeDeletion (r m : Int) (havail : r+m <= 4)
    (himbalance : 5-r <= m) : False := by omega

theorem signedExternalCharge (r m d1 d2 external internal : Int)
    (havail : r+m <= 4) (hd1 : d1 <= 1) (hd2 : d2 <= 1)
    (himbalance : d1+d2 = 5-r-m)
    (hext : m+d1+d2 <= external) (htags : internal+external = 4) :
    0 <= d1 ∧ 0 <= d2 ∧ internal <= r-1 := by omega

theorem zeroDiscount (n S H B Q P L1 L2 Z : Nat)
    (hmin : n + 2*S <= P+2*L1+L2)
    (hzero : 2*L1+L2 <= Z) (hcons : H+P+2*B = Q) :
    n+2*S+H+2*B <= Q+Z := by omega

theorem smallTwoQ3 (n S D Du Dn H B Zsite Zsat p2 p3 eps2 eps3 I : Nat)
    (hD : D <= 4) (hO : S+D >= 8) (hs : S <= n)
    (hDn : Dn <= 2) (hpart : D = Du+Dn)
    (hsite : 2+Du+p2+p3 <= H+Zsite)
    (h2 : eps2 <= p2) (h3 : eps3 <= p3) (hI : I <= 2)
    (hzero : Zsite+Zsat <= 2*B+eps2+eps3+I)
    (hbudget : n+2*S+H+2*B <= 14+Zsat) : I = 2 := by omega

theorem twoUniversalUnitsContradict (S H B P : Nat)
    (hS : 4 <= S) (hH : 2 <= H) (hB : 5 <= B) (hP : S <= P)
    (hcons : H+P+2*B = 14) : False := by omega

#print axioms noShortLowOdd
#print axioms noLabelLost
#print axioms connectedCentralUndamaged
#print axioms noNegativeDeletion
#print axioms signedExternalCharge
#print axioms zeroDiscount
#print axioms smallTwoQ3
#print axioms twoUniversalUnitsContradict
end Agent90
