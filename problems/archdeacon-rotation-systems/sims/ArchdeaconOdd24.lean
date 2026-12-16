import Std

/- Arithmetic only. The rotation-system incidence identity, finite exhaustive
   algorithm, and mask geometry are established in the accompanying manuscript. -/
theorem topTwo (m M k total t : Nat)
    (hm : 1 ≤ m) (hk : k ≤ M) (ht : t ≤ 1)
    (h : total ≤ t*M + (m-t)*k) : total ≤ M + (m-1)*k := by
  have ht' : t = 0 ∨ t = 1 := by omega
  cases ht' with
  | inl he =>
    subst t
    have he : m = (m-1)+1 := by omega
    have hmul : m*k = (m-1)*k + k := by
      calc
        m*k = ((m-1)+1)*k := congrArg (fun x : Nat => x*k) he
        _ = (m-1)*k + k := by simp [Nat.add_mul]
    simp only [Nat.zero_mul, Nat.sub_zero, Nat.zero_add] at h
    omega
  | inr he =>
    subst t
    simpa [Nat.add_comm] using h

theorem highCuts :
    4+5*3 < 2*11 ∧ 12+6*10 < 3*25 ∧ 26+7*24 < 4*49 ∧
    52+8*48 < 5*88 ∧ 90+9*87 < 6*147 ∧ 150+10*146 < 7*231 := by decide

theorem uniformCase (p : Nat) (h : 231 ≤ p) (h' : 7*p ≤ 11*147) : p = 231 := by omega

theorem uniformRequires90 : 10*88 < 6*147 := by decide

theorem evenStep (p : Nat) (h : 8*p ≤ 12*230) : p ≤ 345 := by omega

theorem exactTargets :
    330-230 = 100 ∧ 495-345 = 150 ∧ 4*100 = 5*5*4*4 ∧ 4*150 = 6*5*5*4 := by decide

theorem broadCostCuts :
    4*36 < 8*19 ∧ 3*18 < 7*8 ∧ 2*7 < 6*3 ∧ 2 < 5 := by decide

theorem broadSlackCuts :
    3*3840 < 344+9*1244 ∧ 4*10000 < 1440+10*3860 ∧
    5*23128 < 5600+11*10010 ∧ 6*48832 < 15568+12*23142 ∧
    7*95808 < 35504+13*48888 ∧ 8*177480 < 77088+14*95928 ∧
    9*312620 < 151200+15*177510 ∧ 10*529100 < 287760+16*312730 ∧
    11*864396 < 513128+17*529144 := by decide

theorem broadResidues :
    3840+20=3860 ∧ 10000+10=10010 ∧ 23128+14=23142 ∧
    48832+56=48888 ∧ 95808+120=95928 ∧ 177480+30=177510 ∧
    312620+110=312730 ∧ 529100+44=529144 ∧ 864396+52=864448 := by decide

#print axioms topTwo
#print axioms highCuts
#print axioms uniformCase
#print axioms uniformRequires90
#print axioms evenStep
#print axioms exactTargets
#print axioms broadCostCuts
#print axioms broadSlackCuts
#print axioms broadResidues
