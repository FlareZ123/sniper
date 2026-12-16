import Std

set_option autoImplicit false
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

namespace RankTwoAssembly39

-- The visibility thresholds expressed without truncated subtraction.
def Visible (k m a b c : Nat) : Prop :=
  m+1≥k ∧ (b=0 ∨ m+2*a+2≥2*k) ∧ (c=0 ∨ m+2*a+3*b+3≥3*k)

-- Sharp lower-stock slice capacity: retain positive or >=2 residual
-- status at every bin and move one heavy packet between bins.
theorem one_two_slice_budget (k ell T w : Nat)
    (hk : k≥6) (he : ell≤k) (hw : w≤4) (hT : T+2≥2*k) :
    T≥ell+w := by omega

theorem two_three_slice_budget (k s r L : Nat)
    (hk : k≥7) (h : s+r≤k) (hr : r≥1) (hL : L+3≥3*k) :
    L≥s+2*(r-1)+6 := by omega

theorem two_three_active_exists (k L : Nat) (hk : k≥3) (hL : L+3≥3*k) : L>k := by omega

-- Adjacent reserve deficits: the third-label relay follows from the
-- sharp sum-of-residues lower bound.
theorem relay_three (k n0 n1 n2 : Nat) (h : n0+n1+n2=k)
    (hT : n1+2*n2+2≥2*k) : n2+2≥k := by omega

theorem relay_four (k n0 n1 n2 n3 : Nat) (h : n0+n1+n2+n3=k)
    (hL : n1+2*n2+3*n3+3≥3*k) : n3+3≥k := by omega

theorem floor3_sub_two (x : Nat) (h : x≥2) :
    (x-2)/3 + (if x%3<2 then 1 else 0) = x/3 := by split <;> omega

theorem floor4_sub_three (x : Nat) (h : x≥3) :
    (x-3)/4 + (if x%4<3 then 1 else 0) = x/4 := by split <;> omega

theorem floor3_increment (x : Nat) :
    (x+1)/3=x/3+(if x%3=2 then 1 else 0) := by split <;> omega

theorem floor4_increment (x : Nat) :
    (x+1)/4=x/4+(if x%4=3 then 1 else 0) := by split <;> omega

-- Concentrated singleton/low-count promotion budgets. In every case k>=8,
-- write d=k-1. The other small bins have total <= r*(d-1).
-- For r=2 reserve one 1 and up to one 2 in the sparse triangle case.
theorem TS12_promote (d s t : Nat) (hd : d≥7) (hs : s≥1) (ht : t≥1)
    (hm : s+t≥d) (hT : 3*s+t≥2*d) :
    3*s+t ≥ 2*(d-1)+2+2*(if t≥2 then 0 else 1) := by split <;> omega

theorem TT14_promote (d m a : Nat) (hd : d≥7) (hT : m+2*a≥2*d) :
    m+2*a≥2*(d-1)+2 := by omega

-- r=3 TS13: promote a 1 by two source-one slots, a 2 by four.
-- Put as many of those slots as possible into target weight four.
theorem TS13_promote_one (d s t : Nat) (hd : d≥7) (hs : s≥1) (ht : t≥1)
    (hm : s+t≥d) (hT : s+3*t≥2*d) :
    4*s+3*t ≥ 3*(d-1)+3+3*(2-t) := by omega

theorem TS13_promote_two (d s t : Nat) (hd : d≥7) (hs : s≥1) (ht : t≥1)
    (hm : s+t≥d) (hT : s+3*t≥2*d) :
    4*s+3*t ≥ 3*(d-1)+3+3*(4-t) := by omega

-- r=3 TS14: the corresponding packets have size two and three.
theorem TS14_promote_one (d s t : Nat) (hd : d≥7) (hs : s≥1) (ht : t≥1)
    (hm : s+t≥d) (hL : s+6*t≥3*d) :
    s+6*t ≥ 3*(d-1)+3+3*(2-s) := by omega

theorem TS14_promote_two (d s t : Nat) (hd : d≥7) (hs : s≥1) (ht : t≥1)
    (hm : s+t≥d) (hL : s+6*t≥3*d) :
    s+6*t ≥ 3*(d-1)+3+3*(3-s) := by omega

-- TT12 r=3, promote singleton using source 1+2 (right 2+4).
theorem TT12_promote_one (d s t : Nat) (hd : d≥7) (hm : s+t≥d) (ht : t≥1) :
    3*(s+t)+3*t ≥ 3*(d-1)+5 ∧ 3*(s+t)≥2*(d-1)+3 := by omega

-- Promote a count two using two source threes (if t>=2), or one
-- source three and one source four (if t=1). Replace by three
-- source twos, plus one source one in the latter case. e counts
-- the one extra target-two, and b0 counts target-threes reserved.
theorem TT12_promote_two (d s t : Nat) (hd : d≥7) (hs : s≥1) (ht : t≥1)
    (hm : s+t≥d) :
    let e := if t≥2 then 0 else 1
    let b0 := 3-s
    3*(s+t)+3*t ≥ 3*(d-1)+3+2*e+3*b0 ∧
      3*(s+t)≥2*(d-1)+2+2*e ∧ t>b0 := by
  dsimp
  split <;> omega

-- Check the exact paired stocks and modularly excluded structural cases.
-- TS shares h between one triangle of multiplicity t and one swap s.
def tsStock (h j w s t : Nat) : Nat := if w=h then s+t else if w=j then s else t

def ttStock (h j p w s t : Nat) : Nat :=
  if w=h ∨ w=j then s+t else if w=p then t else s

def modular (m a b c : Nat) : Prop := a=m+c ∨ b=m ∨ (c=m ∧ a=b)

theorem TS21_excluded (s t : Nat) : modular (tsStock 2 1 1 s t) (tsStock 2 1 2 s t)
    (tsStock 2 1 3 s t) (tsStock 2 1 4 s t) := by simp [tsStock,modular]

theorem TS24_excluded (s t : Nat) : modular (tsStock 2 4 1 s t) (tsStock 2 4 2 s t)
    (tsStock 2 4 3 s t) (tsStock 2 4 4 s t) := by simp [tsStock,modular,Nat.add_comm]

theorem TS42_excluded (s t : Nat) : modular (tsStock 4 2 1 s t) (tsStock 4 2 2 s t)
    (tsStock 4 2 3 s t) (tsStock 4 2 4 s t) := by simp [tsStock,modular]

theorem TT13_excluded (s t : Nat) : modular (ttStock 1 3 2 1 s t) (ttStock 1 3 2 2 s t)
    (ttStock 1 3 2 3 s t) (ttStock 1 3 2 4 s t) := by simp [ttStock,modular]

theorem TT23_excluded (s t : Nat) : modular (ttStock 2 3 1 1 s t) (ttStock 2 3 1 2 s t)
    (ttStock 2 3 1 3 s t) (ttStock 2 3 1 4 s t) := by simp [ttStock,modular,Nat.add_comm]

#print axioms one_two_slice_budget
#print axioms two_three_slice_budget
#print axioms two_three_active_exists
#print axioms relay_three
#print axioms relay_four
#print axioms floor3_sub_two
#print axioms floor4_sub_three
#print axioms floor3_increment
#print axioms floor4_increment
#print axioms TS12_promote
#print axioms TT14_promote
#print axioms TS13_promote_one
#print axioms TS13_promote_two
#print axioms TS14_promote_one
#print axioms TS14_promote_two
#print axioms TT12_promote_one
#print axioms TT12_promote_two
#print axioms TS21_excluded
#print axioms TS24_excluded
#print axioms TS42_excluded
#print axioms TT13_excluded
#print axioms TT23_excluded
end RankTwoAssembly39
