import Std

namespace MedialSlackFour106

-- All-star incidence charging, with at most one saved unit from edge (2,3).
theorem noHighStar (d d2 C0 C1 : Nat)
    (h0 : 3+d ≤ C0) (h1 : 1+d2 ≤ C1)
    (hcost : C0+C1 ≤ 4) : d=0 ∧ d2=0 ∧ C0=3 ∧ C1=1 := by omega

theorem oneFive (d d2 C : Nat) (h : 4+d+d2 ≤ C) (hc : C≤4) :
    d=0 ∧ d2=0 ∧ C=4 := by omega

theorem twoFives (d d2 C : Nat) (h : 3+d ≤ C) (hc : C≤4)
    (hd : d=1 ∧ d2=1 → 5≤C) (hs : d2≤d) : d≤1 ∧ d2=0 := by omega

theorem sixCase (d d2 C : Nat) (h : 3+d+d2 ≤ C) (hc : C≤4) :
    d≤1 ∧ d+d2≤1 := by omega

theorem sixWithSecondLow (d d2 C : Nat) (hd : 1≤d)
    (h : 4+d+d2 ≤ C) (hc : C≤4) : False := by omega

-- For r=0,1 the strict heavy and AA baseline is respectively 7,5;
-- adding an offheavy entry with at most one baseline omission gives >4.
theorem offheavyRanks01 (base missed H : Nat) (hb : 5≤base) (hm : missed≤1)
    (hh : base+1 ≤ H+missed) (hcap : H≤4) : False := by omega

theorem offheavyRank2 (base missed moved H : Nat) (hb : 4≤base)
    (hm : 1≤moved) (ht : missed+moved≤1) (hh : base+1≤H+missed)
    (hcap : H≤4) : False := by omega

theorem offheavyLater (r q missed : Nat) (hr : 3≤r) (hq : q≤2)
    (hm : 1≤missed) : 2≤r-q+missed := by omega

-- A six has 13 nonstar mass and cap three. If all positive, at most two ones;
-- if exactly five positive, at most one one. Encode the maximal possible mass.
theorem sixOnes (n : Nat) (h : n≤6) (hm : 13≤n+3*(6-n)) : n≤2 := by omega

theorem sixOneZeroOnes (n : Nat) (h : n≤5) (hm : 13≤n+3*(5-n)) : n≤1 := by omega

theorem fourMissingBound (n : Nat) (hn : n≤2)
    (hm : 15≤5*n+(5-n)) : False := by omega

theorem sixMissingBound (n : Nat) (hn : n≤1)
    (hm : 15≤5+5*n+(5-n)) : False := by omega

theorem pureHighPair (s nonstar : Nat) (hs : 4≤s) (hn : 6≤nonstar) :
    10≤s+nonstar := by omega

#print axioms noHighStar
#print axioms oneFive
#print axioms twoFives
#print axioms sixCase
#print axioms sixWithSecondLow
#print axioms offheavyRanks01
#print axioms offheavyRank2
#print axioms offheavyLater
#print axioms sixOnes
#print axioms sixOneZeroOnes
#print axioms fourMissingBound
#print axioms sixMissingBound
#print axioms pureHighPair
end MedialSlackFour106
