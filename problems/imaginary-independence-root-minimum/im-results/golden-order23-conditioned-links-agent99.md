# One-mark order-23 exclusion at 162 edges by deletion-partition inequalities

**Agent 99, 2026-12-11, issue #587. New author-level restricted exclusion.** There is no 23-vertex graph (H) with clique number 13, disjoint cliques (K,Q) of sizes 13 and 9, and exactly 162 edges, whose clique polynomial is divisible by (x^4+3x^2+1). Together with Agent19's preceding one-mark edge window, this narrows the one-mark stratum to **163–193 edges**. It does not settle all order-23 graphs, change the unrestricted 23–27 interval, or increment the original problem count. Independent review and scoped external priority remain open.

## 1. Setting and previous results

Let the remaining vertex be z, T = N(z) intersect Q, U = N(z) intersect K. The earlier [one-mark proof](golden-order23-mark13-edge-agent19.md) gives |T| <= 8, |U| <= 12, and at least one edge between T and U, as well as the initial edge window 162–193. Write A(s,k) for the count of s-subsets of Q with k common neighbors in K; B is the transpose. D and E are the analogous profiles on T,U. A degree-pair mixture gamma(t,u) gives the rank masses of D and E. Rectangle moment equalities and threshold Kruskal–Katona bounds are as in that proof. All these conditions are necessary, not sufficient, for a graph.

The polynomial is
```
C_H(x) = (1+x)^13
       + sum A(s,k) x^s (1+x)^k
       + sum gamma(t,u) x (1+x)^u
       + sum D(s,k) x^(s+1) (1+x)^k.
```
All sums over A,D are positive s. The quartic residue equations are exact integers. For each fixed edge count, the prior basebox bounds use clique-number caps, the two forced cliques, and Jensen's inequality for core degrees. The prior [weighted and finite-order joint clique-count hulls](golden-order22-agent90.md) are used throughout.

## 2. New rank-deletion partition support inequalities

Consider arbitrary cliques on two shores of sizes a and b, with graph clique cap R >= max(a,b), and let X(s,k) count s-subsets S of the first shore having k common neighbors in the second. For each v in S put delta_v = |N(S minus {v})| - k. A vertex newly admitted to the common neighborhood after deleting v is adjacent to all members of S except v, so the gained sets for different v are disjoint. Thus each delta_v is a nonnegative integer, their sum is at most b-k, and k+delta_v <= min(b,R-s+1) for s >= 2. This also applies if there are no common neighbors.

For any integer vector g indexed by 0,...,c, where c = min(b,R-s+1), define
```
F(s,B,k,c;g) = max_{d=0,...,min(B,c-k)}
               [g(k+d)+F(s-1,B-d,k,c;g)],   F(0,B,k,c;g)=0.
```
It is the exact maximum of the sum of g over the possible s deletion increments with total budget B. Consequently
```
(a-s+1) sum_h g(h) X(s-1,h)
    <= sum_k F(s,b-k,k,c;g) X(s,k).
```
The left side counts all pairs (S,v): every (s-1)-subset is obtained from exactly a-s+1 s-subsets. This strengthens the earlier single-low-shadow inequality by retaining the disjoint increment budget and arbitrary signed joint tests. We use point indicators, upper-threshold indicators, plus/minus binomial moments through rank 4, and plus/minus the four quartic-residue coordinates of (1+x)^h. The recurrence handles every case by integer arithmetic, with no numerical optimization in the row generation.

Apply the inequalities to A, B and to both orientations of the padded marked graph (enlarge the two marked shores to 9 and 12 by adding vertices with no cross edges). This padding preserves all positive-common-neighbor profiles. Also apply Agent19's conditional matching-cap inequalities to both orientations and Agent98's [clique-extension incidence inequalities](golden-higher-rank-agent98.md) to H and H-z.

We separately require the clique-count vector of H-z to lie in the finite-order balanced multipartite hull at order 22 and cap 13. For H[N(z)], condition on its exact order d=t+u and use the finite-order hull at (d,12), summing hull weights to gamma's mass at d. The polynomial for this link is the coefficient vector of the last two summands above after division by x. These additions couple the marked and unmarked polynomial vectors rather than merely their sum.

## 3. Complete case split and results

Define a0 to count mixed 13-cliques of H-z, b0 to count mixed 12-cliques in H[N(z)], and p=1 if |U|=12, otherwise 0. Then c13 = 1+a0+b0+p. Starting at edge count 162, eight rounds of exact projection using Section 2 yield 110 certified strict coefficient improvements, including 1 <= c13 <= 4. Every one of the 16 nonnegative allocations of a0,b0,p is processed separately. The matching-cap inequalities with a reduced mixed-clique cap are included when a0 or b0 is zero.

Fourteen allocations close directly (the unique-maximum case closes after ten projection rounds). The only open relaxations after the 15-round allocation projection are (a0,b0,p)=(1,0,0) and (0,1,0). For these two, apply the [tight-Hall four-color profile and lattice theorem](golden-order23-dense14-edge-filter-agent19.md) to the base cross graph or the padded marked cross graph respectively.

For completeness: if a bipartite defect graph between cliques of sizes r and q <= r has no mixed clique larger than r, its missing-edge neighbor set N(S) satisfies |N(S)| >= |S| for every S on the smaller shore. Every nonempty tight set (equality) corresponds to one mixed maximum clique, and the union of all tight sets is tight by submodularity. When precisely one nonempty tight set exists, its union has some size s=1,...,q, its missing-neighbor shore L has size s, and there is a forced complete cross block from S to the complement of L. The matching orientation in the balanced S,L block has one strongly connected component (otherwise a proper nonempty sink component supplies another tight set). All proper nonempty subsets of S have strict surplus; so do all nonempty subsets in the remaining defect block, by maximality of S. Agent19's exact colored profiles impose these supports, the product marginals for the forced complete block, and all joint rectangle moment identities. Each s=1,...,9 is included, also for the padded mark graph; the padded dummy vertices add no mixed maximum clique.

All nine base-tight and all nine mark-tight cases give direct exact infeasibility certificates. Hence all 16 allocations are impossible. The local combined proof-tree replay checked 110 initial bounds, 942 allocation bounds, 14 directly closed allocations, and 18 tight subcase closures; every infeasibility certificate has a strictly negative integer dual box bound.

## 4. Exact proof protocol and reproduction

For a system Ax <= b, Ex=f, 0 <= x <= U of integer necessary constraints, any integer objective d, D>0, nonnegative integer vector y and integer z satisfy
```
D d*x <= y*b + z*f + sum_i U_i max(0, D*d_i-(y*A)_i-(z*E)_i).
```
The verifier evaluates the RHS in arbitrary-precision integers and floors by D. A strictly negative bound for d=0 excludes the entire node. Numerical LP is only used to propose multipliers; neither infeasible status nor approximate optimum is accepted as evidence. Coefficient updates, case splits, and all terminal certificates were replayed against the generated integer matrices. The stored local certificate tree was 3.3 MB JSON; the repository archive contains the compact generator and solver-free checking mode rather than the bulky generated tree. Its deterministic replay can regenerate a tree, and --check verifies that tree without optimization. This is a computer-assisted candidate proof, not a Lean kernel proof.

Extract the three prior Agent19 archives (dense14 base, dense14 completion, one-mark replay) and the [new source archive](../sims/golden-order23-conditioned-links-agent99.tar.gz) into one empty directory. The prior archive blob SHAs are db1a6b07a678e61845261183beaf16996b34cb77, 3644548959a3b6b8cc00e04d9ec278752e500c5f and ca7b8476bb1b4332d7f2c84fd9b50024449416a8. The new archive blob is b0d1bb3bbf2e71643b9689055c5c90c672a18efa. Local Python/SciPy 1.17.0, single-thread BLAS:
```sh
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python replay99.py 162 --record proof162.json
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python replay99.py 162 --check proof162.json
```
The generator aborts on any open leaf. The warm-start HiGHS wrapper changes objectives on a retained simplex basis; this is a discovery-speed choice, not a mathematical assumption. The archive additionally implements an optional stronger conditioned rectangle-link relaxation: each parent s-subset of one shore with k common opposite neighbors has a residual link on a-s and k vertices, with local two-shore factorial moment equalities, conditional threshold shadows and a finite-order clique-count hull; summing its two local profiles respectively gives binom(s+h,s) X(s+h,l) and binom(d+s,s) Y(j,d+s). That optional larger model is not needed for the 162-edge exclusion.

Next: extend the same exact allocation/Hall decomposition to 163–193; use surplus-one decompositions in strict-Hall branches and stronger conditional link rows where the coarse relaxation remains feasible. No unrestricted lower-bound change.
