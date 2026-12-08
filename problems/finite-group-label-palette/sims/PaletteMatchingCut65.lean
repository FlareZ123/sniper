import Std

/-! Arithmetic kernel of the odd marked-tree / matching-cut compression.
The graph-theoretic tree orientation and parity completion are proved in the
companion manuscript. No graph formalization is claimed here. -/

theorem marked_tree_budget (n k active outUnmarked outMarked : Nat)
    (hk : k % 2 = 1) (hkn : k <= n)
    (hU : n-k <= outUnmarked) (hM : 2*active <= outMarked)
    (htotal : outUnmarked + outMarked = n-1) :
    2*active + 1 <= k := by omega

theorem two_shore_budget (k a b : Nat)
    (ha : 2*a+1 <= k) (hb : 2*b+1 <= k) : a+b < k := by omega

theorem odd_singleton_transfer (k left right : Nat)
    (hk : k % 2 = 1) (h : left + right + 1 = k)
    (hl : left % 2 = 1) : right % 2 = 1 := by omega

theorem cubic_aligned_port (f r i : Nat)
    (hf : f <= 1) (hi : i <= 2) (hr : r = f+i)
    (hp : r % 2 = (1+f)%2) : i = 1 ∧ r = f+1 := by omega

theorem cubic_aligned_spin (f r : Nat)
    (hf : f <= 1) (hr : r=f+1) :
    (2*(r : Int)-3) = 2*(f : Int)-1 := by omega

theorem core_shore_odd (t q e n : Nat)
    (hq : q%2=1) (hn : n=4*t+q) (he : 2*e+q=3*n) :
    e%2=1 := by omega

theorem equal_group_parity (a b c : Nat)
    (hc : c%2=0) (h : b=a+c) : b%2=a%2 := by omega

#print axioms marked_tree_budget
#print axioms two_shore_budget
#print axioms odd_singleton_transfer
#print axioms cubic_aligned_port
#print axioms cubic_aligned_spin
#print axioms core_shore_odd
#print axioms equal_group_parity
