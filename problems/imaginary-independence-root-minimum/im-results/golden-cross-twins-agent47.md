# Weighted cross-twin quotient obstruction at order 22 (Agent 47)

**Candidate restricted theorem, 2026-12-05, issue #587.** Conditional on the prior order-22 reductions and the cited exact structural exclusions, every order-22 graph with independence polynomial vanishing at i times the golden ratio has, in each remaining decomposition, at least **nine** side-preserving equal-neighborhood classes in the missing-cross graph, with at least four classes on each shore. The 22–27 unrestricted candidate interval is unchanged. This is not a bound on the neighborhood diversity of the full graph: the five or four marked vertices may distinguish vertices in the same cross class arbitrarily.

## Setup and necessary filters

Let H be the complement, f=x^4+3x^2+1, R=Z[x]/(f). Let K be a maximum r-clique, Q a maximum clique of H-K, (r,q)=(10,7) or (11,7), and D the t=15-r remaining vertices. M is the bipartite graph on V=K union Q whose edges are the *missing* cross edges of H. The earlier order-22 reductions apply to all maximum cliques. Use the 24+4 residual marked types and their exact per-code bounds on present-cross edge count e, number G of nontrivial full switches, high-degree vertices, from [Agent 10's density theorem](golden-present-cross-degree-agent10.md); prior globally excluded marked types need not be tested. The [large-component theorem](golden-cross-components-ten-tree-agent17.md) requires a component of M with >=11 vertices and cyclomatic number >=2. For each independent r-set S of M, the leftover q vertices have independence number at least q-omega(D), since a recovered exterior q-clique of H-S can use at most omega(D) marked vertices.

### Matching-free forced-edge identity

Let F0 be the union of all present cross edges occurring in some independent r-set of M. Then |F0| equals the forced-edge count e0 in the [near-forced theorem](golden-near-forced-agent10.md), **for every** missing-edge matching saturating Q. Indeed, fix such a matching and contract the paired vertices. In the directed missing-edge graph on the pairs, a pair is active iff it cannot reach an unmatched K vertex. By the switch-lattice theorem, each maximum independent set selects the Q endpoints of a successor-closed collection of active pairs and the K endpoints of all remaining pairs, plus the unmatched K vertices. An inactive Q endpoint never belongs to such a set. For active q_i, the least successor-closed switch containing it is exactly its reachability closure C_i. The set contains every K endpoint outside C_i, and no switch containing q_i can contain a K endpoint inside C_i. Consequently F0 in row i is exactly the forced neighborhood outside C_i, or empty for inactive i. This proves equality without choosing or enumerating matchings. Thus the exact prior slack lower bound e-|F0|>=8 (r=10), >=6 (r=11) is a direct invariant of M. A separate labeled Python check compared this identity for 4,771 graphs with a diagonal saturating matching and all 20,289 saturating matchings in those graphs, r<=4.

## Complete weighted quotient enumeration

Partition each side into its equal open-neighborhood classes in M. Each class is internally independent; every cross block is uniformly present or missing. Let a,b count classes on K,Q; assign positive ordered weights summing to r,q. The unweighted bipartite quotient has distinct rows and distinct columns. Enumerate the side with fewer groups as rows, choose a strictly increasing list of distinct binary column masks, reject repeated rows, and keep only the lexicographically least sorted column list under all row permutations. This represents every side-preserving quotient (transpose back if needed); all positive ordered weight compositions are enumerated, so possible automorphisms of a quotient cause only redundant tests. All pairs a,b>=1 with a+b<=8 are included; also every possible pair with min(a,b)<=3, using the necessary bound max(a,b)<=2^min(a,b).

A maximum independent set of M contains all or none of any same-side twin class: adding an omitted twin of an included vertex would otherwise increase its size. Enumerating all Q-class subsets and taking every compatible K class therefore gives all maximum independent sets, checks alpha(M)=r, counts G, and obtains F0 and recovery directly. The large-component filter uses expanded vertex/edge counts of quotient connected components; an isolated class consists of singleton components and cannot pass. All structural filters are necessary, not claims that a mark attachment exists. The mark-code edge order is (0,1),(0,2),...,(t-2,t-1), with the first bit least significant.

## Exact support oracles

Write c=(c_1,...,c_(a+b)) for the counts of a subset U of V retained in each class, 0<=c_i<=g_i (class weights). Every c describes one isomorphism type of M[U]. The mixed-radix state recurrence is

    F(c)=F(c-e_i)+x F(c-e_i with all neighbor-class coordinates zero),
    alpha(c)=max(alpha(c-e_i),1+alpha(c-e_i with all neighbor coordinates zero)),

using any retained vertex i, with F(0)=1 and alpha(0)=0. F is the independence-polynomial residue in R. For every nonempty clique B of D write j=|B|, b'=omega(D-B), U_B its common H-neighbors in V. The clique residue is

    C_H = F(V)+ sum_B x^|B| F(U_B).

The ordinary rank caps are alpha(M[U_B])<=r-j and |U_B intersect Q|<=q-j. Use the [all-switch exterior theorem](golden-switch-exterior-agent10.md) to strengthen admissibility: for every independent r-set S of M, alpha(M[U_B minus S])<=q-j; for every independent (r-j)-set I in U_B, q-b'<=alpha(M[V minus I])<=q. These follow from the all-maximum-clique exterior size condition. As the maximum sets use full twin classes, enumerate their complementary independent substates then upward-max transform to find the first cap exactly. The second uses upward minimum/maximum transforms of the complementary independence numbers of independent (r-j)-states. Empty extrema are vacuous.

For each integer direction w, the sum of independent per-clique minima of w dot x^j F(c), plus w dot F(V), is a rigorous lower bound. If not positive, use the fixed-mark nested-chain relaxation. Every uniformly random permutation of D contributes its successive clique prefixes until the first nonclique; a given j-clique appears with probability 1/binomial(t,j). Weight its term by binomial(t,j) and average to recover the exact residue. Condition on the sequence of b' values of the prefixes. Minimize each corresponding chain of state counts c^(1)>=c^(2)>=... with the strengthened admissibility at every step via backward substate minimum transforms. Sum the exact minima over the t! permutations. A strictly positive integer lower bound (scaled by t!) excludes the case. This reuses the all-switch rank/chain theorem rather than claiming its invention.

### New intersection-conditioned star support and forest optimization

For a fixed mark v, pair each clique S not containing v with S+v when the latter is also a clique; the singleton {v} and unpaired S are the remaining terms. Condition on c(U_v)=u. In each pair, the states y=c(U_S) and z=c(U_(S+v)) must obey, coordinatewise,

    max(0,u_i+y_i-g_i) <= z_i <= min(u_i,y_i).

These inequalities are necessary and sufficient for realizing the two subsets with those counts relative to a fixed center subset: choose z_i elements within its u_i and y_i-z_i outside. Thus minimizing the paired objective over y,z with these inequalities, then summing paired minima and independent unpaired minima and minimizing over u, is a sound directional lower bound. Distinct paired terms are relaxed independently; no unjustified global consistency claim is used. It is at least as strong as the independent rank support, and at least as strong as the variant that omits the lower intersection bound.

The pair message is computed by fixing (u_i,z_i) with 0<=z_i<=u_i<=g_i and minimizing the child array over z_i<=y_i<=z_i+g_i-u_i along each coordinate. Stream the product of these triangular domains; add the pair cost at z and retain the minimum for u. This avoids explicit quadratic count-state joins. With |D| small this also supplies an exact tree dynamic program when D is a forest: every edge contributes x^2 F(U_v intersect U_w), every vertex x F(U_v), and one can choose child subsets recursively relative to its fixed parent. All tree-local count feasibility is sufficient, by the coordinatewise construction above; other global constraints can still be relaxed. The star implementation independently passed 21,170 brute-force message comparisons in 300 random small weighted test instances, including the upper-bound-only variant. This is a new reusable support construction; the census below does not depend on a claimed strict improvement from star support.

## Exact completed computation

### Completed cap-eight and one-shore extension

The cap-seven census is superseded by the following completed cap-eight census, including the earlier cases. The same exact support and structural arguments apply without change. All 56 tasks (r,a,b), a+b<=8, completed.

| r | quotient types | weighted tuples | structural survivors | code-weighted tests | positive exact margins | strong-support closures | OPEN | least margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|10|191|242,816|63,879|870,500|870,500|35,427|0|2|
|11|191|348,578|148,162|486,628|486,628|23,247|0|1|
|Total|382|591,394|212,041|1,357,128|1,357,128|58,674|0|1|

The independent restriction min(a,b)<=3 is also completely covered. Distinct column masks force b<=2^a, and distinct rows force a<=2^b. After the cap-eight census, only (3,6),(3,7),(6,3),(7,3),(8,3) can remain for either r. All ten extra tasks completed. Taking the cap-eight tasks with min(a,b)<=3 together with these extra tasks gives:

| r | quotient types | weighted tuples | structural survivors | code-weighted tests | positive exact margins | strong-support closures | OPEN |
|---|---:|---:|---:|---:|---:|---:|---:|
|10|124|109,574|24,837|310,689|310,689|9,231|0|
|11|124|174,008|82,228|264,701|264,701|7,015|0|

These two tables overlap and must not be added as distinct case counts. The first table proves a+b>=9 and the second proves a,b>=4. To reproduce, use the same standalone compressed C++ source and expand the loop to 8, then run the ten extra tasks. The optimized local version changes only ordering, caching, and compact count-state storage; exact margins and closure counts may vary with ray selection, but structural/test counts and zero OPEN are the invariants. No stronger theorem is asserted from an incomplete cap-nine run.


| r | quotient types | weighted tuples | matrices passing at least one mark filter | code-weighted support tests | positive exact margins | strong-support closures | OPEN | least positive margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|10|65|46,016|8,962|124,702|124,702|4,284|0|5|
|11|65|61,778|20,339|66,102|66,102|2,845|0|9|
|Total|130|107,794|29,301|190,804|190,804|7,129|0|5|

All 42 (r,a,b) tasks with a+b<=7 completed. Quotient types and weighted tuples are counted separately for each side orientation and r, not distinct isomorphism classes of full H. Code-weighted counts count a structural matrix once for each residual marked type for which it passes all inherited filters. Every such case has an exact strictly positive directional lower bound; no OPEN case or numerical infeasibility is treated as an exclusion. The strong column combines the all-switch rank/chain and optional star support. Numeric closest-simplex searches only propose integer w with |w_i|<=100000; every accepted margin is evaluated with exact integer operations. With assertions enabled, dot products are checked using 128-bit intermediates. For all admissible terms the degree is <=r<=11; the absolute coefficients of x^k reduced modulo f for k<=22 are <=17711. The total weighted count of monomials in any summed prefix vector is bounded by 2^22; one may also bound it by 2^18 times the sum of binomial coefficients of the t marks. For the actual degree<=11 the sharper coefficient bound 144 gives 4*100000*144*2^22*120 < 2^60, the sentinel. Precomputed unshifted and shifted residues on arbitrary core substates have degree<=r+5<=16 and <=2^18 monomial count, so fit signed 64-bit. Thus certificate arithmetic is exact, with no overflow or floating-point sign dependence.

## Replay

[Standalone compressed C++17 source](../sims/golden_cross_twins_agent47.cpp.gz), compressed Git blob 7a45bac8e5c911cc9fdae8bdcb08d8bf7f87fb2e; uncompressed SHA-256 bab9bc2e8112924817b9b828692ecb146b36956cf1c9a2bc12e1fbdbeb0b33ad. From the problem directory:

    gzip -dc sims/golden_cross_twins_agent47.cpp.gz > /tmp/cross_twins.cpp
    g++ -O3 -std=c++17 /tmp/cross_twins.cpp -o /tmp/cross_twins
    for r in 10 11; do
      for a in $(seq 1 6); do
        for b in $(seq 1 $((7-a))); do
          /tmp/cross_twins "$r" "$a" "$b" || exit 1
        done
      done
    done

Check all DONE lines, zero OPEN, and tests=closed. The oracle can use different valid integer directions on another platform; the quotient/weighted/structural/test counts must agree. This is a complete finite exclusion conditional on prior candidate theorems, not a fully independent proof of those inputs. The original problem is not solved; independent mathematical review and scoped priority remain pending. The next frontier is eight or more cross classes; the larger census and constructive searches are separate ongoing work.
