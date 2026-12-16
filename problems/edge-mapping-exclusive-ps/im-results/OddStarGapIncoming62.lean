import Lean

namespace OddStarGapIncoming62

/-- The saturated-vertex charge can be written as `r + x + extra`,
    where `extra` is the sum of excess above one internal hit per bad
    incidence. It also dominates the total unmatched-slot count u. -/
theorem saturated_charge (r u x c : Nat)
    (hc1 : u ≤ c) (hc2 : r + x ≤ c)
    (hsmall : r ≤ 1 → 4 ≤ u)
    (htwo : r = 2 → u < 4 → 2 ≤ x)
    (hthree : r = 3 → u < 4 → 1 ≤ x) : 4 ≤ c := by
  by_cases h : 4 ≤ c
  · exact h
  · have hu : u < 4 := by omega
    have hr : r < 4 := by omega
    have : r ≤ 1 ∨ r = 2 ∨ r = 3 := by omega
    rcases this with h01 | h2 | h3
    · have := hsmall h01
      omega
    · have := htwo h2 hu
      omega
    · have := hthree h3 hu
      omega

/-- A zero-indegree set is independent; extending it across the K5s
    gives `5h ≤ q+k+Z`. These scalar local inequalities leave strict
    slack for every degree deficit at least two. -/
theorem high_deficit_charge (k q z h : Nat)
    (hk : 2 ≤ k) (hq : q ≤ 4*k) (hz : 2*q+z ≤ 10*k)
    (hh : 5*h ≤ q+k+z) : 2*q+h+4 ≤ 12*k := by omega

theorem high_deficit_slack (k q z h : Nat)
    (hk : 2 ≤ k) (hq : q ≤ 4*k) (hz : 2*q+z ≤ 10*k)
    (hh : 5*h ≤ q+k+z) : 2*q+h+5 ≤ 12*k := by omega

/-- At deficit one the residual conflict graph is K4, and each leaf
    has a nonzero indegree because the outdegree is at most two. -/
theorem deficit_one_no_zero (indeg outdeg : Nat)
    (h : 3 ≤ indeg+outdeg) (hout : outdeg ≤ 2) : 1 ≤ indeg := by omega

theorem deficit_one_charge (q h : Nat) (hq : q ≤ 4) (hh : h = 0) :
    2*q+h+4 ≤ 12 := by omega

/-- The global charge is at most the sum of the local charge budgets;
    K = D*n - 2*m. 3K >= n is equivalent to 6m <= (3D-1)*n. -/
theorem final_bound (n S N Q H K m D : Nat)
    (hn : n = S+N) (hs : 4*S ≤ 2*Q+H)
    (hlocal : 2*Q+H+4*N ≤ 12*K)
    (hk : K+2*m = D*n) : 6*m+n ≤ 3*(D*n) := by omega

#print axioms saturated_charge
#print axioms high_deficit_charge
#print axioms high_deficit_slack
#print axioms deficit_one_no_zero
#print axioms deficit_one_charge
#print axioms final_bound

end OddStarGapIncoming62
