import Std

set_option maxHeartbeats 0
set_option linter.unusedVariables false

/-- Failed translated zero-source witness: its one-factor predecessor is
ordinary fitting, with retained hit and unchanged gain. -/
theorem zero_source_repair (gamma drop : Int)
    (hdrop : drop >= 1) (hcap : gamma - 1 + drop <= gamma) :
    drop = 1 ∧ gamma - 1 + drop = gamma := by omega

theorem strict_band_decrease (S T S' T' : Int)
    (hS : S' <= S) (hT : T' <= T-1) : S'+T' < S+T := by omega

theorem exact_reduction_slack (r A B I J H L ep eq : Int)
    (h1 : r-(A+J)=H-1-eq) (h2 : r-(B+I)=L-1-ep)
    (hr : r=A+J ∨ r=B+I) : eq=H-1 ∨ ep=L-1 := by omega

/-- Ordinary row: K=d*kappa is a multiple of the modulus. A negative
budget would force either a residue >=d or an illegal predecessor wrap. -/
theorem ordinary_budget (d delta rL rW K a : Int)
    (hd : d>0) (hL : 0<=rL ∧ rL<d) (hW : 0<=rW ∧ rW<d)
    (h : rW=rL+2*delta-K) (hK : K<=-d ∨ K>=0)
    (hsmall : delta<0 → a> -2*delta) (hno : rW+a<d) : K>=0 := by
  by_cases hdel : delta>=0
  · omega
  · have ha := hsmall (by omega); omega

/-- At the source L with Z>0, a signed-slope mismatch is impossible. -/
theorem high_left_budget (d delta rW K a : Int)
    (hd : d>0) (hW : 0<=rW ∧ rW<d)
    (h : rW=2*delta-1-K) (hK : K<=-d ∨ K>=0)
    (hne : delta≠0) (hsmall : delta<0 → a> -2*delta+1)
    (hno : rW+a<d) : delta>0 ∧ K>=0 := by
  by_cases hdel : delta>0
  · omega
  · have ha := hsmall (by omega); omega

/-- At the opposite source with Z>0, a wrong orientation costs a budget
unit. A mismatch has the correct orientation and cannot block the shift. -/
theorem high_right_budget (d delta rL K : Int)
    (hd : d>0) (hL : 0<=rL ∧ rL<d) (h : rL=K-2*delta-1)
    (hK : K<=-d ∨ K=0 ∨ K>=d) (hne : delta≠0)
    (hsmall : delta<0 → -2*delta<d) :
    K>=0 ∧ (delta>0 → K>=d) ∧ (delta<0 → K=0 ∧ rL>= -delta) := by
  by_cases hdel : delta>0
  · omega
  · have hh := hsmall (by omega); omega

theorem ordinary_blocker (delta rL rW K : Int)
    (h : rW=rL+2*delta-K) (hL : rL>=0) (hW : rW>=0) (hK : K>=0) :
    (delta>0 ∧ rW<delta → K>0) ∧ ¬(delta<0 ∧ rL< -delta) := by omega

theorem high_blocker (delta rW K : Int)
    (hd : delta>0) (h : rW=2*delta-1-K) (hb : rW<delta) : K>0 := by omega

/-- Two outward shifts have a common gain; neither can have positive gain
change, since this would drop its own sole overrun with no new overrun. -/
theorem outward_budget (a b BL BW K : Int)
    (ha : 0<=a ∧ a<=1) (hb : 0<=b ∧ b<=1)
    (hBL : BL>=a) (hBW : BW>=b)
    (hK : K>=2-a-b+BL+BW) : K>=2 := by omega

theorem overlap_sum (p q delta t N K : Int)
    (hK : K=6-p-q+2*delta-N) (hmin : K>=2) (ht : delta<=t-1) :
    N<=2*t+2-p-q := by omega

/-- The s=0, b=3 scalar classification after bilateral unit repair.
The three tuples are (t,e,f,p,q)=(1,1,0,1,2),(2,2,0,2,4),(2,1,1,3,3).
All have H=L=2 and both endpoint excesses equal to one. -/
theorem fourth_s0_profiles (t H L e f p q ep eq : Int)
    (ht : t>=1) (hH : H>=2) (hL : L>=2)
    (hep : 1<=ep ∧ ep<=L-1) (heq : 1<=eq ∧ eq<=H-1)
    (hs : e>=f) (hsum : e+f=t+H+L-4)
    (hp : p=t+H+f-3+ep) (hq : q=t+L+e-3+eq)
    (hP : 0<=p ∧ p<=2*t) (hQ : 0<=q ∧ q<=2*t) (hpq : p+q<=2*t+2) :
    H=2 ∧ L=2 ∧ ep=1 ∧ eq=1 ∧
    ((t=1 ∧ e=1 ∧ f=0 ∧ p=1 ∧ q=2) ∨
     (t=2 ∧ e=2 ∧ f=0 ∧ p=2 ∧ q=4) ∨
     (t=2 ∧ e=1 ∧ f=1 ∧ p=3 ∧ q=3)) := by
  have hHL : H=2 ∧ L=2 := by omega
  have heps : ep=1 ∧ eq=1 := by omega
  have ht2 : t=1 ∨ t=2 := by omega
  refine ⟨hHL.1,hHL.2,heps.1,heps.2,?_⟩
  rcases ht2 with h | h
  · left; omega
  · right; omega

/-- The surviving middle tuple would have zero cutoff overlap, but its
integral half-cutoff is excluded by minimality. -/
theorem even_saturated_exclusion (N : Int)
    (hmin : N>=1) (hmax : N<=2*2+2-2-4) : False := by omega

#print axioms zero_source_repair
#print axioms strict_band_decrease
#print axioms exact_reduction_slack
#print axioms ordinary_budget
#print axioms high_left_budget
#print axioms high_right_budget
#print axioms ordinary_blocker
#print axioms high_blocker
#print axioms outward_budget
#print axioms overlap_sum
#print axioms fourth_s0_profiles
#print axioms even_saturated_exclusion
