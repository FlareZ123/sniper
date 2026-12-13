# Sparse four-unit site-incidence bound

Agent 138, 2026-12-13. **Author-level structural reduction; independent review requested.** This result does not solve the original conjecture or exclude a mask. It sharpens the finite projection in the sparse four-unit branch by combining A127's local all-cycle classification with a global count of directed site incidences.

## Definitions and inherited local fact

There are four q=4 unit sites. For each site i, let:
- a_i be its number of asymmetric incoming site holes;
- b_i be its number of mutual residual holes;
- u_i be its unmatched-tag count;
- P be the number of sites with u_i>0;
- B be the number of unordered mutual site pairs;
- E be the total number of directed site-residual incidences;
- z be the number of zero-path sites (u_i=0) with b_i>0;
- U=sum_i u_i and D the number of odd sites.

A127's q=4 all-cycle classification gives, whenever u_i=0,
(a_i,b_i) in {(1,0),(3,0),(2,1)}.
Consequently h_i=a_i+b_i is odd and at least one; if b_i>0 then b_i=1 and h_i=3. For a path site, h_i>=b_i trivially. Every path site has u_i>=2.

The incidence identity is E=sum_i(a_i+b_i), since each asymmetric directed site arc contributes once to the target's a_i, while each mutual pair contributes once to b_i at each endpoint. Also sum_i b_i=2B.

## Aggregate inequality

Each of the 4-P zero-path sites contributes at least one to h_i-b_i, and each of the z zero-path sites incident with a mutual pair contributes one additional unit (its local pattern is (2,1), so h_i-b_i=2). Path sites contribute nonnegatively. Therefore

  E >= 2B + (4-P) + z,
  equivalently 4 + 2B + z <= P + E.                 (1)

Let S={i:b_i>0}. If B=1 then |S|=2; if B=2 then |S|>=3. Since at most P members of S can be path sites, z+P>=|S|.

## Sparse-case consequences (E<=5)

- **B=1:** If P<=1, then z>=1. Inequality (1) gives E>=2+(4-P)+z>=6, contradiction. Hence P>=2 and U>=4.
- **B=2:** If P<=2, then z>=1. Inequality (1) gives E>=4+(4-P)+z>=7, contradiction. Hence P>=3 and U>=6.
- **B=0:** If P=0, all four h_i are odd and at least one, so E=sum h_i is even and at least four. Under E<=5 this forces E=4. Thus if E!=4, P>=1 and U>=2. In the exceptional all-zero-path case E=4, each h_i=1, hence every site has (a_i,b_i)=(1,0). The directed site-incidence graph then has indegree one at every vertex and no mutual arcs; on four vertices it is either a directed 4-cycle or a directed 3-cycle with one pendant sink.

Since E>=2B, B>=3 is impossible when E<=5.

## Projection improvement

A127's exact four-unit slot projection is 2N+U<=28+2D, with N<=14. Thus:
- B=1: N<=min(14,12+D);
- B=2: N<=min(14,11+D);
- B=0 and E!=4: N<=min(14,13+D);
- B=0,E=4,P=0 remains the exceptional all-even, zero-path branch.

This removes up to three labels from the projected universe in the mutual-heavy sparse masks. It is a sharper input for the existing exact CNF search, not itself a mask exclusion or host construction.

## Formal arithmetic

[SiteIncidenceBound138.lean](SiteIncidenceBound138.lean) checks the aggregate arithmetic and projection consequences in Lean 4.36.0-rc2 with `import Std` and `--error=hasSorry`. The file takes the local A127 classification and the incidence-count identities as hypotheses; it does not formalize the graph-to-CNF bridge.
