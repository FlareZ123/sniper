import Std
set_option autoImplicit false

-- Integer accounting checks; graph-theoretic hypotheses are established in the manuscript.
namespace BBPartition20

theorem global_budget (d A t em g Q p h z eps U K : Int)
    (hd : d = A + t + em - g + Q - p)
    (hu : U = t + em + z - g)
    (hk : K = h + eps - p - z) :
    d = (A-h) + U + Q + K - eps := by omega

theorem resource_slack (t M em z L g : Int)
    (hM : M ≤ t) (hL : L ≤ em+z) (hg : g ≤ M+L) :
    0 ≤ t+em+z-g := by omega

theorem resource_equalities (t M em z L g : Int)
    (hM : M ≤ t) (hL : L ≤ em+z) (hg : g ≤ M+L)
    (he : t+em+z-g = 0) :
    t=M ∧ em+z=L ∧ g=M+L := by omega

theorem active_piece (r s t h a : Int)
    (hr : 0 ≤ r) (hh : 1 ≤ h) (hb : 2*h ≤ s+t)
    (ha : a = r+s+t-1) :
    r+h-1 ≤ a-h := by omega

theorem ordinary_active (r s t h a : Int)
    (hr : 0 ≤ r) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (hh : 1 ≤ h) (hb : 2*h ≤ s+t)
    (ha : a = r+s+t-1) (he : a=h) :
    h=1 ∧ r=0 ∧ s+t=2 := by omega

theorem negative_budget (d B U Q K eps : Int)
    (hn : 0 ≤ B ∧ 0 ≤ U ∧ 0 ≤ Q ∧ 0 ≤ K)
    (he : eps ≤ 2) (hd : d = B+U+Q+K-eps) (hneg : d < 0) :
    1 ≤ eps ∧ B+U+Q+K ≤ eps-1 := by omega

theorem no_zero_local_budget (d U Q K eps p : Int)
    (hn : 0 ≤ U ∧ 0 ≤ Q ∧ 0 ≤ K)
    (he : 1 ≤ eps ∧ eps ≤ 2) (hp : eps ≤ p)
    (hsource : p ≤ U+1)
    (hd : d = U+Q+K-eps) (hneg : d < 0) :
    p=eps ∧ U=eps-1 ∧ Q=0 ∧ K=0 ∧ d = -1 := by omega

theorem exceptional_budget (d B U Q K eps : Int)
    (hn : 1 ≤ B ∧ 0 ≤ U ∧ 0 ≤ Q ∧ 0 ≤ K)
    (he : eps ≤ 2) (hd : d = B+U+Q+K-eps) (hneg : d < 0) :
    d = -1 ∧ B=1 ∧ U=0 ∧ Q=0 ∧ K=0 ∧ eps=2 := by omega

theorem exceptional_caps (r s t h a : Int)
    (hn : 0 ≤ r ∧ 0 ≤ s ∧ 0 ≤ t ∧ 0 ≤ h)
    (hb : 2*h ≤ s+t) (hslack : h ≤ s)
    (ha : a = r+s+t-1) (he : a-h=1) :
    h ≤ 2 ∧ t ≤ 2 ∧ (h=2 → r=0) := by omega

theorem charge_cap (p pstar pother tstar : Int)
    (hp : p=pstar+pother) (hother : pother≤1)
    (hstar : pstar≤2*tstar) (ht : tstar≤2) : p≤5 := by omega

theorem zero_group_cap (z zord zstar h p : Int)
    (hz : z=zord+zstar) (ho : zord≤3) (hs : zstar≤2)
    (hp : p≤5) (hh : h+2=p+z) : z≤5 ∧ h≤8 := by omega

end BBPartition20

#print axioms BBPartition20.global_budget
#print axioms BBPartition20.resource_slack
#print axioms BBPartition20.resource_equalities
#print axioms BBPartition20.active_piece
#print axioms BBPartition20.ordinary_active
#print axioms BBPartition20.negative_budget
#print axioms BBPartition20.no_zero_local_budget
#print axioms BBPartition20.exceptional_budget
#print axioms BBPartition20.exceptional_caps
#print axioms BBPartition20.charge_cap
#print axioms BBPartition20.zero_group_cap
