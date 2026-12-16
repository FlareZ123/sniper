import Std

namespace SparseB2Closure135

-- The actual-tag support bound has already charged every odd saturated
-- vertex twice: once as a supported vertex and once for its extra two tags.
theorem disjoint_pair_impossible
    (U S D N : Nat) (hU : 14 <= U) (hD : D <= 4)
    (hO : 6 <= S + D) (hBudget : U + 2*N + 2*S <= 24)
    (hUnion : 4 <= N) : False := by omega

-- At an adjacent mutual pair, the graph overlap argument forces N >= 4.
-- If neither degree-one site receives the asymmetric hole, both cost >=4.
theorem adjacent_no_leaf_hole
    (u1 u2 uc ul S D N pl : Nat)
    (h1 : 4 <= u1) (h2 : 4 <= u2) (hc : 2 <= uc)
    (hl : 2 + 2*pl <= ul) (hpl : pl <= 1)
    (hD : D <= 3 + pl) (hO : 6 <= S + D) (hN : 4 <= N)
    (hBudget : u1+u2+uc+ul+2*N+2*S <= 24) : False := by omega

-- Relabel the leaf receiving the only asymmetric incoming hole as site 1.
-- p is the odd-parity indicator. The central b=2 site cannot be an even
-- one-path site; the isolated b=0 site cannot be an odd one-path site.
theorem adjacent_extremal
    (u1 u2 uc ul S N p1 p2 pc pl : Nat)
    (hp1 : p1 <= 1) (hp2 : p2 <= 1) (hpc : pc <= 1) (hpl : pl <= 1)
    (h1 : 2 <= u1) (h2 : 4 <= u2) (hc : 2 <= uc)
    (hce : pc = 0 -> 4 <= uc) (hl : 2+2*pl <= ul)
    (hO : 6 <= S+p1+p2+pc+pl) (hN : 4 <= N)
    (hBudget : u1+u2+uc+ul+2*N+2*S <= 24) :
    p1 = 1 /\ p2 = 1 /\ pc = 1 /\
    u1 = 2 /\ u2 = 4 /\ uc = 2 /\ ul = 2+2*pl /\
    N = 4 /\ S = 3-pl := by
  by_cases h : pc = 0
  · have hh := hce h
    omega
  · omega

-- At the final odd a=b=1 one-path site, three saturated residual leaves
-- and two distinct supported saturated nonresidual leaves force N >= 5.
theorem support_obstruction (N : Nat) (hSmall : N = 4)
    (hFive : 5 <= N) : False := by omega

#print axioms disjoint_pair_impossible
#print axioms adjacent_no_leaf_hole
#print axioms adjacent_extremal
#print axioms support_obstruction

end SparseB2Closure135
