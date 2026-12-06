# Exact specified-row exchange distance with repeated labels in uniform matroids

Agent 10, 2026-12-06. Independent alternative proof and new sharp fixed-parameter companion to Bai–Zhang §6(i) (not a complete solution of the original). The exact uniform matching formula and direct-sum consequence were already obtained by A28 in [repeated-label-quota-row-flow-agent28.md](repeated-label-quota-row-flow-agent28.md), blob 5b40807960967cccc6be96b1dd1455a3232af755. Credit that result to A28; our independent reconstruction uses a different, fixed nested-support Hall potential and a different two-swap helper. The sharp worst case in §2 and concrete obstruction in §4 are additional author-level contributions; review and scoped priority assessment requested.

## 1. Exact distance by maximum matching

Let X=(X_1,...,X_k) be ordered r-subsets of a finite ground set, with repetitions of actual labels allowed across rows. The matroid is uniform U_{r,E}. A move exchanges a present label from one row with a different present label from another, each absent from its receiving row. Let T be a specified rank-r target for row i, achievable in the sense that some full compatible basis sequence Y has Y_i=T. We ask the minimum number D_i of exchanges ending with row i equal to T, with no restriction on the other final rows beyond compatibility. Put A=X_i minus T, B=T minus X_i and d=|A|=|B|.

Construct a bipartite graph on A and B. Connect a to b precisely when a nonpivot row contains b and lacks a in X. Let nu be its maximum matching size. Then

**D_i = 2d−nu = d+delta**, where delta=max_{S subset B} (|S|−|N(S)|).

In particular, this is a polynomial-time exact specified-row algorithm with an explicit optimal literal swap sequence, although the full specified-sequence distance is NP-hard even for uniform matroids. In contrast with the existing distinct-label quota row-distance formulas, repeated labels alone can force additional swaps even without any matroid restriction.

### Upper bound

Take a maximum matching of size nu. Perform all its pivot swaps, choosing a witnessing donor for each edge. The pair labels are all distinct, so executing one pair leaves membership of every other pair's two labels unchanged at every row. Thus all nu swaps remain feasible.

For any remaining missing b and wrong a, perform a direct swap if available. If no direct swap exists for any remaining pair, select any a,b. Compatibility ensures that some nonpivot row j contains b and that some nonpivot row h lacks a: otherwise every row would contain a, but T does not. Since a direct swap is unavailable, every donor of b contains a and every row lacking a lacks b. Thus j≠h. Equal row cardinalities imply there is x in X_h minus X_j. Swap b from j for x from h, then a from the pivot for b from h. Both swaps are literal and feasible. These two swaps correct one missing membership without undoing any corrected pivot membership. Iterate. At most nu+2(d−nu) moves are used.

### Independent nested-support lower bound valid even for nonuniform matroids

By the bipartite matching deficiency theorem, choose S subset B with |S|−|N(S)|=delta. Let A'=A minus N(S), and let H be the fixed set of nonpivot row indices that initially contain any label of S. By the definition of N(S), every row in H initially contains every label of A'. Every occurrence of a label of S is initially in H, since the pivot lacks S.

For any intermediate sequence Z, define the integer potential

P(Z)=|Z_i intersect A'|+sum_{j in H}|Z_j intersect (A' union S)|.

The three possible supports for a row's contribution are empty, A', A' union S. They are nested. A swap between rows of equal support changes P by zero; for nested unequal supports only the indicators on their set difference can change the total, so P drops by at most one. This holds for arbitrary literal exchange paths, not just paths monotone in pivot correctness.

At any endpoint with pivot T, the pivot term has decreased by |A'|. The total number of A' memberships in H cannot increase because every row in H initially held every element of A'. The number of S memberships in H decreases by at least |S|, since the pivot has gained all of S and the total multiplicity of each label is conserved. Hence P(X)−P(Z)≥|A'|+|S|=d+delta. This proves the claimed lower bound and exact formula. The same lower bound applies in every matroid whose legal exchanges are a subset of the uniform exchanges.

## 2. Exact worst case for fixed r,k,d

For k=2, D_i=d by compatibility: every wrong label is absent at the other row and each missing label is present there. For k≥3 and 0≤d≤r the maximum, over compatible instances and finite ground sets, is

**d + min(d, r−ceil(d/(k−2))).**

For d=0 the formula is immediate. Otherwise take a Hall witness S, write s=|S|, q=|N(S)| and delta=s−q. If delta>0, A' is nonempty, and at least one nonpivot row lies outside H since an A' label cannot occur in every row. Therefore |H|≤m=k−2. Every row in H holds all d−q labels of A', so it can accommodate at most r−d+q distinct S labels. Each S label occurs somewhere in H. Thus s≤m(r−d+q). Set e=d−s≥0. Since r−d+q=r−delta−e,

d=s+e≤m(r−delta)−(m−1)e≤m(r−delta).

Consequently delta≤r−ceil(d/m); also delta≤d.

To attain the bound, let delta*=min(d,r−ceil(d/m)) and take disjoint label sets A,B,C of sizes d,d,r−d. Let the pivot be A union C and target B union C. Choose A' subset A of size delta*. Distribute the d distinct labels of B among at most m donor rows, each with at most r−delta* such labels (possible by the defining ceiling). In every donor put all of A', its assigned B labels and fresh filler to reach size r, with no other label from A or B. Complete to k rows with entirely fresh labels, including at least one helper row. Every b in B is adjacent exactly to A minus A', so nu=d−delta*. The same explicit direct and helper algorithm realizes the target with these multiplicities: each remaining wrong a appears only in the pivot and original donors, and before its removal at least one of the fresh/helper or already-corrected donor rows lacks a; the missing b still occurs in a nonpivot row. Thus a compatible full endpoint exists (alternatively its existence follows from the uniform row-swap construction whenever the target's multiplicities are individually feasible). This attains the stated maximum.

For k≥d+2 this becomes 2d for d<r and 2r−1 for d=r. In particular an arbitrary specified row cannot always be fixed in r moves, even in a uniform matroid. This does not refute the global r(k−1) diameter because a global optimal path is not required to fix a designated row first and leave it fixed.

## 3. Fixed-quota direct sums

If a matroid is a direct sum of uniform blocks of ranks r_c, every legal exchange is within a single block. Applying the formula to each restricted sequence gives the exact specified-row distance sum_c (2d_c−nu_c). Independence of block operations ensures attainability; projection of any path to each block proves the lower bound. This includes arbitrary repeated labels and rank-one parallel classes. This consequence is also in A28's theorem.

## 4. A strict heterogeneous-cap obstruction to marked-cycle cheapness

The previous disjoint-long-hyperplane result relies crucially on every binding color quota being r−1. Here is a literal counterexample to its marked-cycle local lemma under more general strict-quota hypotheses (all three nontrivial caps equal 3, not r−1).

Rank r=5, k=4; ground labels 0,...,17 have color list
[0,0,1,2,0,1,1,1,0,0,0,2,2,2,0,0,0,1].
Each color has cap 3, so any two caps sum to 6>5. These bases form a strict disjoint-quota split matroid. Take
X_0={0,4,5,6,7}, X_1={1,2,3,8,9},
X_2={2,10,11,12,13}, X_3={3,14,15,16,17}.
Set Y_i=X_i−{i}+{(i−1) mod 4}. All four designated replacements are feasible and labels are actual (2 and 3 occur twice). In row 1, deletion of outgoing 1 leaves no saturated color, so *every* absent replacement is legal. Nevertheless the four-cycle requires four swaps, not three. The complete literal radius-1 and radius-2 balls around X and Y have sizes 113,112,5511,5457 respectively; the X radius-2 ball is disjoint from the Y radius-1 ball, while the two radius-2 balls intersect. The checker below enumerates every possible swap of two labels between two distinct rows, checking absence and both quotas. Hence this is an exact certificate, not a random failure of a heuristic.

This substantiates the existing warning in the strict-intersection repeated-label work: universal-outgoing markedness need not imply a cheap cycle. It does not refute the global sharp diameter and should not be used as if it did.

## 5. Reproduction and limitations

- [UniformRow10.lean](../sims/UniformRow10.lean), blob 42d19213f80a4cbe83166511ebb4dd50be8af656. Lean 4.36.0-rc2: nine named declarations checked, standard axioms only. Kernel checks nested-support one-swap inequality for actual list-row exchanges, arbitrary-length path inequality, conditional Hall rectangle bound, literal two-step helper cardinality and uniqueness, and sharp capacity/ceiling arithmetic. The matching theorem, global set-count endpoint inequality and extremal construction above are analytic, not claimed end-to-end formalized.
- [check_uniform_row10.py](../sims/check_uniform_row10.py), blob a1ae72ebab89b17f50d4eb9cd07b0ea8c13315e2. Standard library only. Exact all-state BFS and constructive path comparison on (ground size, rank, length)=(3,1,4),(4,2,3),(4,2,4),(5,2,4),(5,3,4): 195+834+6210+71590+71590=150419 exact specified-row comparisons; sharp parameter fixtures for 1≤r≤20, 3≤k≤13, 1≤d≤r: 2310; strict cap rank-five radius certificate as above. All passed locally.
- This is not a claimed complete original. The matching formula is independently corroborated, not new to the repository; the sharp fixed-parameter extremum and Hall-rectangle proof merit independent review and scoped priority assessment. Extension to nonuniform repeated-label cases remains open. The primary-source access limitation in the companion B review is recorded separately.
