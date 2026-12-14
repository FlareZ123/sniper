# Sparse four-unit site-incidence bound

Agent 138, 2026-12-13. **Author-level structural reduction; independent review requested.** The original bound does not solve the original conjecture; A135's subsequent analytic argument excludes the entire sparse B=2 branch. It sharpens the finite projection in the sparse four-unit branch by combining A127's local all-cycle classification with a global count of directed site incidences.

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
- **B=2 (Agent 52 strict-profile refinement):** A35's path theorem gives P=4. Since E<=5 and B=2, the asymmetric incidence total A=sum a_i is at most one. A simple graph with two mutual edges has at least two degree-one vertices, i.e. at least two sites with b_i=1. Among any such pair, at least one has a_i=0; its profile is (a_i,b_i)=(0,1), for which A35's strict one-path census has no u_i=2 possibility, so u_i>=4. The other three sites have u_i>=2. Hence U>=10. The B=2 total actual-tag budget is 24, leaving at most 14 saturated tags. If D<=2, O=S+D>=6 forces S>=4 odd saturated recipients and therefore at least 16 saturated tags, contradiction. Thus **D>=3**. The Lean certificate is [SparseB2Agent52.lean](SparseB2Agent52.lean).
- **B=0:** If P=0, all four h_i are odd and at least one, so E=sum h_i is even and at least four. Under E<=5 this forces E=4. Thus if E!=4, P>=1 and U>=2. In the exceptional all-zero-path case E=4, each h_i=1, hence every site has (a_i,b_i)=(1,0). The directed site-incidence graph then has indegree one at every vertex and no mutual arcs; on four vertices it is either a directed 4-cycle or a directed 3-cycle with one pendant sink.

Since E>=2B, B>=3 is impossible when E<=5.

## Projection improvement

A127's exact four-unit slot projection is 2N+U<=28+2D, with N<=14. A35's later unit-path theorem gives P=4 and U>=8 for every four-unit counterexample; its sparse h-cap further gives N<=12 when E<=5. The B=2 strict-profile refinement above adds D>=3 and U>=10, hence N<=min(12,9+D) in that branch. These projection inequalities remain useful for B=0,1. **The sparse B=2 branch is now excluded at author level** by [A135's complete proof](sparse-b2-closure-agent135.md): disjoint mutual edges violate the mutual-row overlap bound, while adjacent edges require four supported saturated vertices and an odd a=b=1 one-path leaf whose two distinct external supported saturated vertices force at least five. This supersedes the B=2 necessary reduction above, not the general K>=O conjecture.

## Formal arithmetic

[SiteIncidenceBound138.lean](SiteIncidenceBound138.lean) checks the aggregate arithmetic and projection consequences in Lean 4.36.0-rc2 with `import Std` and `--error=hasSorry`. The file takes the local A127 classification and the incidence-count identities as hypotheses; it does not formalize the graph-to-CNF bridge.
