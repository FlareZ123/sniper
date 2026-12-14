import Std

set_option warningAsError true

namespace PeripheralPortPeeling39

/-- The arithmetic content of the descending potential induction. -/
theorem peel (n : Nat) (q : Nat → Nat)
    (step : ∀ i, i < n → q i + 1 ≤ q (i+1)) :
    n + q 0 ≤ q n := by
  induction n with
  | zero => omega
  | succ n ih =>
    have h := ih (fun i hi => step i (by omega))
    have hs := step n (by omega)
    omega

/-- An edge deletion in a nonempty group decreases its port-surplus by one. -/
theorem surplus_drop (k k' : Nat) (h : 1 ≤ k') (hd : k' < k) :
    (k' - 1) + 1 ≤ k - 1 := by omega

/-- Sum of local peel inequalities and the global incidence rank identity. -/
theorem rank_allocation (f s p r k beta rm bad rho : Nat)
    (localBound : f + p ≤ s + r + k)
    (globalBound : r + k + beta + rm + bad ≤ rho) :
    f + p + beta + rm + bad ≤ rho + s := by omega

/-- One or two occupied bipartite pieces: all equality slack vanishes at two. -/
theorem two_pieces (f rho ej em s beta rm p : Nat)
    (negative : rho + ej + em ≤ f) (excess : 4 ≤ ej)
    (classes : s ≤ 4) (rankBound : f + beta + rm + p ≤ rho + s) :
    ej = 4 ∧ em = 0 ∧ s = 4 ∧ beta = 0 ∧ rm = 0 ∧ p = 0 ∧ f = rho + 4 := by omega

/-- For marked connected groups, q = 2m-p, p ≤ v, m ≥ v-1. -/
theorem group_budget (v m p q : Nat)
    (conn : v ≤ m + 1) (charge : p ≤ v) (cost : q + p = 2*m) :
    v ≤ q + 2 := by omega

/-- A nontrivial zero-cost marked group is a single fully charged edge. -/
theorem zero_group (v m p : Nat)
    (nontrivial : 2 ≤ v) (conn : v ≤ m + 1)
    (charge : p ≤ v) (cost : p = 2*m) :
    v = 2 ∧ m = 1 ∧ p = 2 := by omega

/-- Rank increment when attaching a node at k old incidence edges. -/
theorem attach_deficit (k w : Nat) (h : w ≤ k) (pos : 1 ≤ w) :
    w ≤ (k - 1) + (if k = w then 1 else 0) := by
  split <;> omega

/-- The one/two-anchor incidence estimate. -/
theorem global_bound (f rho ej em s p beta rm u n w r0 : Nat)
    (negative : rho + ej + em ≤ f)
    (rankBound : f + p + beta + rm ≤ rho + s)
    (paid : s ≤ u + p)
    (attach : u ≤ beta + rm + w + n - r0)
    (nBound : n ≤ em + 3)
    (anchor : w ≤ r0 + 3)
    (nontrunc : r0 ≤ beta + rm + w + n) :
    ej ≤ 6 := by omega

#print axioms peel
#print axioms surplus_drop
#print axioms rank_allocation
#print axioms two_pieces
#print axioms group_budget
#print axioms zero_group
#print axioms attach_deficit
#print axioms global_bound

end PeripheralPortPeeling39
