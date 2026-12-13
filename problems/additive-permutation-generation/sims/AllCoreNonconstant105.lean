import Lean

namespace AllCoreNonconstant105

-- Common literal representation window for both positive endpoints.
theorem commonWindow (t c r s x p d : Int)
    (hc : 2<=c) (hr : r=2*t+c) (hs : s=t+2*c)
    (hd : 1<=d) (hdmax : d<=t+1) (hp : p=x+d) (hpr : p<=r) :
    min (2*r-p+1) (r+s-d+1) >= 2*t+c+1 := by omega

-- Neighboring blocks with separation at least the minimum gap have
-- disjoint partner intervals, with at most an endpoint contact.
theorem shiftedWindowsOrder (x p d u l a b : Int)
    (hp : p=x+d) (hd : 1<=d) (hgap : l-u>=d)
    (ha : a=x ∨ a=p) (hb : b=x ∨ b=p) :
    -b-l <= -a-u := by omega

theorem shiftedWindowsStrict (x p d u l a b : Int)
    (hp : p=x+d) (hd : 1<=d) (hgap : l-u>d)
    (ha : a=x ∨ a=p) (hb : b=x ∨ b=p) :
    -b-l < -a-u := by omega

theorem endpointContact (x p d u l a b : Int)
    (hp : p=x+d) (hd : 1<=d) (hgap : l-u>=d)
    (ha : a=x ∨ a=p) (hb : b=x ∨ b=p)
    (hcontact : -b-l = -a-u) : l-u=d ∧ a=p ∧ b=x := by omega

-- The only possible multiple charges occur at exactly d-length core gaps.
-- t<=c(c-1) and D=2c-2 imply <=c such gaps (indeed <=c/2).
theorem contactBudget (t c D k : Int)
    (hc : 2<=c) (ht : t<=c*(c-1))
    (hD : D=2*c-2) (hk : k>=0) (hbudget : k*D<=t) : k<=c := by
  subst D
  by_cases hn : k <= c
  · exact hn
  · have hk' : 0 <= k-c := by omega
    have hc' : 0 <= c-1 := by omega
    have hmul : 0 <= (k-c)*(c-1) := Int.mul_nonneg hk' hc'
    have hcc : 0 < c*(c-1) := Int.mul_pos (by omega) (by omega)
    rw [Int.sub_mul] at hmul
    rw [show 2*c-2 = 2*(c-1) by omega, ← Int.mul_assoc, Int.mul_comm k 2, Int.mul_assoc] at hbudget
    omega

theorem impossibleCover (t c L k : Int)
    (hL : L>=2*t+c+1) (hk : k<=c) (hcover : L<=2*t+k) : False := by omega

end AllCoreNonconstant105

#print axioms AllCoreNonconstant105.commonWindow
#print axioms AllCoreNonconstant105.shiftedWindowsOrder
#print axioms AllCoreNonconstant105.shiftedWindowsStrict
#print axioms AllCoreNonconstant105.endpointContact
#print axioms AllCoreNonconstant105.contactBudget
#print axioms AllCoreNonconstant105.impossibleCover
