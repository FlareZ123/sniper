import Std

/-! Finite integer core of the near-extremal residue-lattice argument.
The compactness, monomial-capacity, lattice, and transfer lemmas are analytic
in eventual-additive-rigidity-agent75.md; they are not formalized here. -/

namespace EventualAdditive75

theorem residueIndex (R m s : Int) (hr : R + 2 = 3*m+s)
    (hs0 : 0 ≤ s) (hs2 : s ≤ 2) :
    (4*R-1)/3 = 4*m+s-3 ∧ (4*R-7)/3 = 4*m+s-5 := by omega

theorem descentOffsets (e f t H L s b p q : Int)
    (hSum : e+f=t+H+L-s-1-b)
    (hqLo : t+L+e-b ≤ q) (hqHi : q ≤ s+2*e+f)
    (hpLo : t+H+f-b ≤ p) (hpHi : p ≤ s+e+2*f)
    (hSaving : p+q ≤ 2*t+2) :
    1 ≤ H ∧ 1 ≤ L ∧
    q-(t+L+e-b) ≤ H-1 ∧ p-(t+H+f-b) ≤ L-1 ∧
    t+2*(H+L) ≤ s+3+3*b := by omega

theorem twoTopDescentsImpossible (e f t H L s p q : Int)
    (hs0 : 0 ≤ s) (hs2 : s ≤ 2) (ht : 1 ≤ t)
    (hp0 : 0 ≤ p) (hq0 : 0 ≤ q) (hSigned : 0 < p+q)
    (hSum : e+f=t+H+L-s-2)
    (hqLo : t+L+e-1 ≤ q) (hqHi : q ≤ s+2*e+f)
    (hpLo : t+H+f-1 ≤ p) (hpHi : p ≤ s+e+2*f)
    (hpSave : p ≤ 2*t) (hqSave : q ≤ 2*t)
    (hSaving : p+q ≤ 2*t+2)
    (hTransferU : 0 < p → t+L+e ≤ q)
    (hTransferV : 0 < q → t+H+f ≤ p) : False := by omega

theorem blockerOffsets (e f t H L s b p q : Int)
    (hSum : e+f=t+H+L-s-1-b)
    (hqLo : t+L+e-1-b ≤ q) (hqHi : q ≤ s+2*e+f)
    (hpLo : t+H+f-1-b ≤ p) (hpHi : p ≤ s+e+2*f)
    (hSaving : p+q ≤ 2*t+2) :
    q-(t+L+e-1-b) ≤ H ∧ p-(t+H+f-1-b) ≤ L ∧
    t+2*(H+L) ≤ s+5+3*b := by omega

theorem blockerPacking (n t H L s b : Int)
    (hCount : n-1 ≤ t) (hWidth : 2*(n-2) ≤ H+L)
    (hBudget : t+2*(H+L) ≤ s+5+3*b) :
    5*n-9 ≤ s+5+3*b := by omega

theorem topBlockerImpossible (n t H L s : Int)
    (hn : 3 ≤ n) (hs : s ≤ 2)
    (hCount : n-1 ≤ t) (hWidth : 2*(n-2) ≤ H+L)
    (hBudget : t+2*(H+L) ≤ s+2) : False := by omega

theorem nextBlockerProfile (n t H L s : Int)
    (hn : 3 ≤ n) (hs : s ≤ 2) (hH : 0 ≤ H) (hL : 0 ≤ L)
    (hCount : n-1 ≤ t) (hWidth : n-2 ≤ H/2+L/2)
    (hBudget : t+2*(H+L) ≤ s+5) :
    n = 3 ∧ ((H=2 ∧ L=0) ∨ (H=0 ∧ L=2)) := by omega

theorem purePeriodThreshold (R Q k : Int)
    (hR : 7 ≤ R) (hQ : 3*Q ≤ R+2)
    (hk : k ≤ R ∨ k ≤ R+Q-3) : k ≤ (4*R-7)/3 := by omega

theorem blockerThreshold (R k n : Int)
    (hk : (4*R-7)/3 ≤ k) (hn : 3 ≤ n) :
    (4*R+2)/3 ≤ k+n := by omega

end EventualAdditive75

#print axioms EventualAdditive75.residueIndex
#print axioms EventualAdditive75.descentOffsets
#print axioms EventualAdditive75.twoTopDescentsImpossible
#print axioms EventualAdditive75.blockerOffsets
#print axioms EventualAdditive75.blockerPacking
#print axioms EventualAdditive75.topBlockerImpossible
#print axioms EventualAdditive75.nextBlockerProfile
#print axioms EventualAdditive75.purePeriodThreshold
#print axioms EventualAdditive75.blockerThreshold
