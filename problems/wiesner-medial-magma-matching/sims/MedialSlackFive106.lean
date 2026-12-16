import Std

namespace MedialSlackFive106

-- A star rank with two omissions and only one weight-one slot must spend >=3.
theorem twoOmissions (a b : Nat) (ha : 1≤a) (hb : 1≤b)
    (h : ¬ (a=1 ∧ b=1)) : 3≤a+b := by omega

theorem threeOmissions (a b c : Nat) (ha : 1≤a) (hb : 1≤b) (hc : 1≤c)
    (h : ¬ (a=1 ∧ b=1 ∧ c=1)) : 4≤a+b+c := by omega

theorem diagFive01 (base missed H extra : Nat) (hb : 5≤base)
    (hm : missed≤1) (he : 1≤extra) (hh : base+extra≤H+missed)
    (hc : H≤4) : False := by omega

theorem diagSix01 (base missed H : Nat) (hb : 5≤base)
    (hm : missed≤2) (hh : base+1≤H+missed) (hc : H≤3) : False := by omega

theorem diagSix23 (base missed H r : Nat) (hb : 4≤base) (hr : 2≤r)
    (hm : missed+(r-1)≤2) (hh : base+1≤H+missed) (hc : H≤3) : False := by omega

theorem offheavyFiveRank2 (base missed H moved : Nat) (hb : 4≤base)
    (hm : 1≤moved) (hh : base+1≤H+missed) (hc : H≤4) : 2≤moved+missed := by omega

theorem offheavySixRank2 (base missed H moved : Nat) (hb : 4≤base)
    (hm : 1≤moved) (hh : base+1≤H+missed) (hc : H≤3) : 3≤moved+missed := by omega

theorem multipleOffheavy (base missed H moved count : Nat) (hb : 4≤base)
    (hm : count≤moved) (hh : base+count≤H+missed) (hc : H≤4) :
    2*count≤moved+missed := by omega

-- In a six/four pair with four common positive colors and overlap <=5,
-- at most one common minimum can exceed one. If fewer than two of the
-- six's ones are common, the four's mass is at most twelve.
theorem fourNeedsTwoOnes (ones : Nat) (ho : ones≤1)
    (hm : 15≤5*ones+5+(3-ones)) : False := by omega

theorem sixTwoOnes (a b c d : Nat) (ha : 2≤a) (hab : a≤b) (hbc : b≤c)
    (hcd : c≤d) (hd : d≤3) (hm : a+b+c+d=11) :
    a=2 ∧ b=3 ∧ c=3 ∧ d=3 := by omega

theorem fourThreeLarge (a b c : Nat) (ha : a≤5) (hb : b≤5) (hc : c≤5)
    (hm : a+b+c=14) : 4≤a ∧ 4≤b ∧ 4≤c := by omega

theorem compressionBound (e o c : Nat) (hc : c≤2) (ho : o≤3)
    (he : e≤o+c) : e≤5 := by omega

theorem starOwnerMinimum (e d : Nat) (he : e≤5) (hd : e=5 → d≥2) :
    (12-e)*(11-e)/2+d≥23 := by
  have h : e=0 ∨ e=1 ∨ e=2 ∨ e=3 ∨ e=4 ∨ e=5 := by omega
  rcases h with h|h|h|h|h|h <;> subst e <;> simp_all <;> omega

theorem finalMixedCost (h1 h2 h3 h4 h5 h6 h0 : Nat)
    (a : 45≤h1) (b : 45≤h2) (c : 55≤h3) (d : 55≤h4)
    (e : 55≤h5) (f : 66≤h6) (g : 23≤h0) :
    344≤h1+h2+h3+h4+h5+h6+h0 := by omega

#print axioms twoOmissions
#print axioms threeOmissions
#print axioms diagFive01
#print axioms diagSix01
#print axioms diagSix23
#print axioms offheavyFiveRank2
#print axioms offheavySixRank2
#print axioms multipleOffheavy
#print axioms fourNeedsTwoOnes
#print axioms sixTwoOnes
#print axioms fourThreeLarge
#print axioms compressionBound
#print axioms starOwnerMinimum
#print axioms finalMixedCost
end MedialSlackFive106
