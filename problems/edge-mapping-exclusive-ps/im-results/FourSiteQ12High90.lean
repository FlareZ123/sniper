import Std.Tactic

-- These scalar lemmas use the explicit graph-theoretic premises stated in the
-- manuscript. They are not a formalization of the host or CNF bridge.

theorem q12_star_charge (n p o : Nat)
    (hn : 9 ≤ n) (hp : 2 ≤ p) (ho : o ≤ 1)
    (hcharge : n + p ≤ 9 + 2*o) : n = 9 ∧ p = 2 ∧ o = 1 := by
  omega

theorem q12_star_tight (n p o S Du H Zs Zd : Nat)
    (hn : n = 9) (hp : p = 2) (ho : o = 1)
    (hd : Du ≤ 3) (hpar : S+Du+o ≥ 8)
    (hz : Zs+Zd ≤ 7) (hs : H+Zd ≥ 3+Du+p)
    (hbudget : n+2*S+H+6 ≤ 24+Zs) :
    S = 4 ∧ Du = 3 ∧ Zs+Zd = 7 ∧ H+Zd = 8 := by
  omega

theorem q12_mixed_path_count (r directed outgoing : Nat)
    ( _hr : 1 ≤ r) (hedges : directed+1 = r)
    (hout : outgoing = directed) (hmin : r ≤ outgoing) : False := by
  omega

theorem q12_star_components (l r c M : Nat)
    (hl : 1 ≤ l) (hr : l ≤ r)
    (hc : c = 0 ∨ 6 ≤ c) (hpar : (3+M)%2 = 1)
    (hsize : l+r+c+5*M = 9) :
    M = 0 ∧ ((l=1 ∧ r=8 ∧ c=0) ∨ (l=2 ∧ r=7 ∧ c=0) ∨
    (l=3 ∧ r=6 ∧ c=0) ∨ (l=4 ∧ r=5 ∧ c=0) ∨
    (l=1 ∧ r=2 ∧ c=6) ∨ (l=1 ∧ r=1 ∧ c=7)) := by
  omega

#print axioms q12_star_charge
#print axioms q12_star_tight
#print axioms q12_mixed_path_count
#print axioms q12_star_components
