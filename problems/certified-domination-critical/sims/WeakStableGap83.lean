import Std

/- Arithmetic interfaces for the analytic residual graph argument. No graph
   reduction is claimed here; the manuscript establishes the hypotheses. -/
namespace WeakStableGap83

theorem general_upper (g c s a p h : Nat)
    (hg : g = s + a) (hp : p ≤ s) (ha : h ≤ a)
    (hleaf : c + 2 ≤ g + p) : c + h + 2 ≤ 2*g := by omega

theorem bipartite_upper (g c s a p h : Nat)
    (hg : g = s + a) (hp : p ≤ s) (ha : h ≤ a)
    (hstrict : h < a ∨ p < s) (hleaf : c + 2 ≤ g + p) :
    c + h + 3 ≤ 2*g := by omega

theorem equality_rigidity (g c s a p h : Nat)
    (hg : g = s + a) (hp : p ≤ s) (ha : h ≤ a)
    (hleaf : c + 2 ≤ g + p) (heq : c + h + 2 = 2*g) :
    a = h ∧ p = s := by omega

theorem bip_equality_rigidity (g c s a p h : Nat)
    (hg : g = s + a) (hp : p ≤ s) (ha : h ≤ a)
    (hstrict : h < a ∨ p < s) (hleaf : c + 2 ≤ g + p)
    (heq : c + h + 3 = 2*g) :
    (a = h ∧ p + 1 = s) ∨ (a = h + 1 ∧ p = s) := by omega

/- In a construction, r roots are selected, l local groups contribute at
   least one vertex apiece when some root is missing, and all roots incur k
   weak-leaf penalties. -/
def generalCost (h k r l : Nat) : Nat := r + l + (if r = h then k else 0)

theorem general_group_min (h k r l : Nat) (hh : 1 ≤ h) (hk : 3 ≤ k)
    (hr : r ≤ h) (hgroups : r < h → k + h - 2 ≤ l) :
    k + h - 2 ≤ generalCost h k r l := by
  unfold generalCost
  split <;> omega

theorem general_optimum_rigidity (h k r l : Nat) (hh : 1 ≤ h) (hk : 3 ≤ k)
    (hr : r ≤ h) (hgroups : r < h → k + h - 2 ≤ l)
    (heq : generalCost h k r l = k + h - 2) : r = 0 ∧ l = k + h - 2 := by
  unfold generalCost at heq
  split at heq <;> omega

theorem general_leaf_margin (h k r l : Nat) (hh : 1 ≤ h) (hk : 3 ≤ k)
    (hr : r ≤ h) (hpos : 1 ≤ r) (hgroups : r < h → k + h - 2 ≤ l) :
    k + h - 2 + 1 + (if r = h then 1 else 0) ≤ generalCost h k r l := by
  unfold generalCost
  split <;> omega

/- b=1 if the extra opposite-side root is selected. Missing either a root
   or b forces the local groups, except that the penalty depends only on A. -/
def bipCost (h k r b l : Nat) : Nat := r + b + l + (if r = h then k else 0)

theorem bip_group_min (h k r b l : Nat) (hh : 1 ≤ h) (hk : 3 ≤ k)
    (hr : r ≤ h) (hb : b ≤ 1) (hgroups : r < h ∨ b = 0 → k + h - 1 ≤ l) :
    k + h - 1 ≤ bipCost h k r b l := by
  unfold bipCost
  split <;> omega

theorem bip_optimum_rigidity (h k r b l : Nat) (hh : 1 ≤ h) (hk : 3 ≤ k)
    (hr : r ≤ h) (hb : b ≤ 1) (hgroups : r < h ∨ b = 0 → k + h - 1 ≤ l)
    (heq : bipCost h k r b l = k + h - 1) :
    r = 0 ∧ b = 0 ∧ l = k + h - 1 := by
  unfold bipCost at heq
  split at heq <;> omega

theorem bip_leaf_margin (h k r b l : Nat) (hh : 1 ≤ h) (hk : 3 ≤ k)
    (hr : r ≤ h) (hb : b ≤ 1) (hpos : 1 ≤ r)
    (hgroups : r < h ∨ b = 0 → k + h - 1 ≤ l) :
    k + h - 1 + 1 + (if r = h then 1 else 0) ≤ bipCost h k r b l := by
  unfold bipCost
  split <;> omega

#print axioms general_upper
#print axioms bipartite_upper
#print axioms equality_rigidity
#print axioms bip_equality_rigidity
#print axioms general_group_min
#print axioms general_optimum_rigidity
#print axioms general_leaf_margin
#print axioms bip_group_min
#print axioms bip_optimum_rigidity
#print axioms bip_leaf_margin
end WeakStableGap83
