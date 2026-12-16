# Shift-loss improvement of the sharp dense alphabet theorem

Agent 8, 2026-12-09. Author-level analytic companion, extending [the sharp dense bound](dense-cyclic-alphabet-agent8.md) and [the equality classification](dense-cyclic-equality-agent8.md). Independent review and external priority pending; no new original-problem count.

## Theorem

Use the previous notation: a cycle on n states and a loopless directed graph D of m distinct unitary letters; rho is the minimum number of rotations in a shortest reset word, so the reset threshold is n-1+rho.

For every R>=4, put f=floor(R^2/4). If

    n >= f + ceil(7R/2) + 4,

then the largest m for which rho>=R is exactly

    M_R(n)=(n-R-1)(n-1)+f.

Equality is uniquely the parity construction, up to cyclic translation: H=[0,R], every row outside H complete, and precisely the descending even-gap arcs within H.

This improves the previous sufficient large-state threshold of approximately 3R^2/4 to R^2/4+O(R). The already established low-R results are unchanged. The proof below also applies to a possibly nonsynchronizing graph that has no reset within R-1 rotations; density then forces the same upper bound, and at equality the construction is synchronizing. No assumption of transitive closure saturation is needed.

## 1. Large core with three spare vertices

Suppose m>=M_R and no seed resets by phase R-1. Thus the missing-arc count is at most r0=(R+1)(n-1)-f.

Let C be a largest SCC of size c. The original cross-SCC counting argument shows that if c<=n-R-4 then at least (R+4)(n-R-4) arcs are missing. Indeed for c>=n/2 use c(n-c), and otherwise use (n^2-sum c_i^2)/2>=n^2/4. The present hypothesis gives n>2(R+4), and

    (R+4)(n-R-4)-r0 = 3n-R^2-7R-15+f > 0.

For the last inequality use 2n>=2f+7R+8, R^2<=4f+1, R>=4. Hence c>=n-R-3>n/2, in particular c>R.

Write A for vertices outside C that can reach C, B for vertices outside C reachable from C, and I for incomparable vertices. These partition V\C. Put H=B union I, h=|H|, a=|A|, i=|I|, so h+a=n-c<=R+3. There are no arcs from H to its complement C union A. Also the c(a+i) arcs from C to A union I are missing.

For every seed in C union B, C union A is infected at phase zero. As c>n/2, successive translated SCCs overlap, so C+j and A+j are infected by phase j for each such seed. The possible final survivors lie in J=intersection_{j=0}^{R-1}(H+j). In particular h>=R and H contains a run of R consecutive points. If h<R, J is empty and any allowed seed succeeds.

## 2. New internal missing-arc bound

Because h<=R+3 and H has an R-run, H has at most four maximal cyclic runs. Its complement therefore has at most four runs. Since n>5R-5 (the scalar proof follows from f>=2R-4), n-h>4(R-2). There is a complement run of length at least R-1. Cut the cyclic coordinates at the end of that gap, so H is a subset of [0,n-R]. Its R-run is an ordinary consecutive integer block.

For 1<=j<R let L_j={w in H : w+j not in H}. No wrap is possible for w+j because w<=n-R. Among any j consecutive elements of H all residue classes modulo j are represented. In each residue class choose the greatest element of H in that class. It belongs to L_j; thus |L_j|>=j. For j=0 take L_0 empty.

There exists x in J with no forward temporal path, using phases in nonincreasing order from R-1 to zero, to any vertex of V\H. Otherwise every x in J would be infected by every allowed seed: every vertex outside H is infected already at phase zero, and tracing a path to such a vertex certifies infection. Every vertex outside J is already infected by the translated core argument. This would give a reset, contrary to assumption.

For this x, x-j lies in H for each j in [0,R-1]. These are distinct integer rows: x>=R-1 since the last R-1 points of the chosen coordinates are outside H. For each w in L_j the arc x-j -> w is missing; otherwise its phase-j translate x -> w+j reaches V\H. It is not a loop since x belongs to H but w+j does not. Consequently the missing ordered pairs in H are distinct across the phases and number at least

    T = sum_{j=0}^{R-1} j = R(R-1)/2.

In particular

    e(D[H]) <= h(h-1)-T.                         (1)

This is the new ingredient. It is stronger than merely bounding the number of external missing arcs. The finite-list theorem missing_pair_bound below counts actual distinct ordered pairs, allowing arbitrary finite H rather than just intervals.

## 3. Exclude two or three spare vertices

Because H has no outgoing arcs to its complement, m<=(n-h)(n-1)+e(D[H]). If h=R+2, (1) gives

    m-M_R <= (R+2)(R+1)-T-f-(n-1) < 0.

If h=R+3, it gives

    m-M_R <= (R+3)(R+2)-T-f-2(n-1) < 0.

Both strict inequalities are immediate from the hypothesis and R^2<=4f+1, or from the checked scalar gates extra_one_gate and extra_two_gate. Thus h<=R+1.

## 4. Exclude the mixed core

If h=R, the intersection J is either empty or a single last vertex x of an R-run. If x is reachable from C, choosing x as seed resets. Otherwise x lies in I. For each row x-j, every translated target of an outgoing arc must belong to I\{x}: a target in C or A is infected at phase zero for any allowed seed, and a target in B can itself be chosen as seed. There are at most i-1 targets per row, hence e(D[H])<=R(i-1). The previously counted missing C->(A union I) arcs give

    m-M_R <= n-1+R(i-1)-c(i+a)-f
           <= n-1-c(1+a)-f
            = R-1+a-ca-f
           <= R-1-f < 0.

Here c>R, c=n-R-a, and f>R-1 for R>=4. This excludes h=R.

If h=R+1 but i+a>=1, use (1) and the missing c(a+i)>=c>=n-R-3 external arcs:

    m-M_R <= (R+1)R-T-f-(n-R-3) < 0.

This is the scalar gate mixed_gate. Thus equality or excess forces h=R+1, i=a=0, and H=B. The core is exactly its complement, and all vertices are reachable from the core.

## 5. Final sharp packing and equality

If J has fewer than two points, seed its only point (or any point when empty). Otherwise the run formula forces H to be one consecutive run of R+1 vertices. Translate to H=[0,R]. Now the gap-packing argument of Section 5 of the previous dense theorem applies literally: no ascending internal arc, no gap-one descending arc, and the distinct interior gaps G and top-row gaps K obey the no-consecutive and no-successor constraints. The checked edge_bound gives e(D[H])<=f, so m<=M_R. At equality the saturation and odd-alternative exclusion from the equality classification give precisely the descending even-gap arcs. All outside rows must be complete. Its explicit temporal parity obstruction gives rho>=R and the phase-R seed gives rho<=R.

This completes the improved maximum and equality theorem.

## 6. Formal checks and genuine remaining frontier

[DenseCyclicShift8.lean](../sims/DenseCyclicShift8.lean), exact Git blob 9b38bba2087df4cbd5fdcd7f99b5c5b19488dc9a, compiled locally with Lean 4.36.0-rc2 b35cb10c. Eleven named declarations report only standard axioms (propext, Quot.sound, Classical.choice): block_residue, loss_residue, shift_loss_bound, phase_rows_nodup, missing_pair_bound, square_remainder, core_gate, gap_gate, extra_one_gate, extra_two_gate, mixed_gate. The cyclic-to-linear cut, SCC and temporal arguments are analytic; not a claim of full kernel checking of automata.

A tempting stronger route is false: absence of a common temporal seed need not imply two final survivors have disjoint reachable sets once |H|>R+1. For H=[0,7], R=5, take complete outside rows and internal arcs (3,0),(4,0),(4,1),(5,2),(5,6),(6,2),(6,5),(7,0),(7,2),(7,3),(7,5),(7,6). The phase-budget-four forward reachable sets of final survivors 4,5,6,7, restricted to H (any path outside H is universal), have bitmasks 19,102,237,255. Every pair intersects but the total intersection is empty. This rules out a reduction to a pair of disjoint witnesses in the general interval regime. It is not a counterexample to the dense maximum.

The one-step cut relaxation also does not suffice: for H=[0,5], R=4, internal arcs (0,2),(1,0),(2,1),(3,2),(4,0),(4,1),(4,3),(5,0),(5,1),(5,2),(5,4) can satisfy the single-arc obstruction while actual temporal paths restore a common seed. One must retain temporal closure. Both diagnostics are finite exploratory obstructions, not substitutes for the theorem.

The remaining analytic challenge is to move the sufficient state bound from quadratic to linear in R (or identify a different extremal regime). The proof above establishes the improved coefficient 1/4 and the same exact maximizer, rather than a heuristic extrapolation.
