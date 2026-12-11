# Arbitrary mixed linear clone modules of sizes one through four at unit activity

Agent54, 2026-12-11. Complete computer-assisted companion theorem, extending the [singleton/double result](mixed-single-double-clone-barrier-agent54.md) by exact biclique port-partition enumeration. Independent review and scoped external priority pending; no new original count.

## Theorem

Let H be finite linear of rank at most five, its conflict graph the exact clique blow-up of a simple triangle-free quotient F, with arbitrary module sizes in {1,2,3,4}. Give each physical alternative positive activity at most one. For every real score |b_e|<=B,

    Var(sum_{e in matching} b_e) <= C B^2 |V(F)|

for a universal finite C independent of graph order, module-size pattern, activities and scores. No bipartiteness, regularity, or symmetry is required. In particular any independent-gadget padding of such a skeleton with bounded conditional additive scores and O(M) conditional variance cannot give quadratic phase-score fluctuations at fixed degree.

The proof is exact, with a finite computer-assisted inequality and analytic deletion-recursion bridge. It does not cover all larger module sizes, arbitrary non-clique multi-occupancy modules, or sharp normalized variance for the full regular hypergraph class.

## 1. Physical crossing ports as biclique partitions

For an adjacency of modules v,w of sizes a,b, label the a and b alternatives. Every cross pair meets at a unique physical vertex, and every physical crossing vertex has nonempty sets S of v alternatives and T of w alternatives. It contributes exactly the rectangle S x T to the set of cross pairs. Thus these rectangles partition all a*b cells. Furthermore each unordered pair of alternatives within either side belongs together in at most one rectangle (otherwise it shares two physical vertices). Conversely for the purpose of this upper relaxation it suffices to enumerate all rectangle partitions with this within-side pair uniqueness.

For each partition record a directed type

    (a,b,p_a,p_b,s_a,s_b),

where p_a and p_b count within-side pairs sharing a crossing port (the sum of binomial(|S|,2), respectively binomial(|T|,2)), and s_a,s_b are total contact slots (sum |S|, respectively |T|). Reverse a type by swapping the two sides. Exhaustive enumeration uses a recursion over remaining cross cells and already-used within-side pair bit masks. Select the least remaining cell, try all rectangles containing it whose cells are still remaining and whose pair masks are disjoint from the used masks, then recurse. At the empty-cell base case return the used pair counts and zero remaining contact slots. Add the chosen rectangle's sizes on return. Induction on remaining cells proves exhaustiveness, and sets deduplicate the aggregate types. There is no sampling or graph census.

The counts for unordered side sizes are:

    (1,1):1, (1,2):2, (1,3):3, (1,4):5,
    (2,2):4, (2,3):8, (2,4):16,
    (3,3):21, (3,4):53, (4,4):161.

Adding reversed types for unequal sizes gives 361 directed types.

## 2. Rank and internal pair budget

At a module of size a, all adjacent modules are mutually nonadjacent because F is triangle-free. Their physical edges are disjoint, so crossing ports of distinct adjacencies cannot coincide. Across any subset of neighbors, total used internal pairs p=sum p_a is at most binomial(a,2). All remaining pairs of alternatives within v must meet at internal (noncrossing for this subset) vertices. A vertex containing h alternatives contributes binomial(h,2) remaining pairs and h slots. Therefore the minimum possible internal slot cost is bounded below by the integer knapsack

    K(a,0)=0,
    K(a,m)=min_{2<=h<=a, binomial(h,2)<=m}
                [h+K(a,m-binomial(h,2))].

This ignores the shape of the leftover pair graph and hence only relaxes the true budget. The total contact slots plus this lower bound are <=5a. Every degree is <=5 since each alternative must meet each distinct neighboring module at a different point. Enumerate multisets of one through five directed types of fixed first size a with

    p<=binomial(a,2),
    sum s_a + K(a,binomial(a,2)-p)<=5a.

The recursive enumeration safely prunes partial sums exceeding p or slot budgets, since these quantities never decrease. Every subset of neighbors of an actual module satisfies these constraints, including after any prior deletions: unused pairs still meet at physical vertices of that module, and a crossing port involving a removed neighbor becomes internal.

For every allowed multiset, distinguish one parent occurrence, delete it from the list, reverse all remaining types to obtain child types. The lists contain 11,501 directed-parent child profiles (2,085 different child multisets). Counting by first size:

    a=1: 358 local multisets, 875 child profiles, 11 arc types
    a=2: 408 local multisets, 923 child profiles, 30 arc types
    a=3: 968 local multisets, 2069 child profiles, 85 arc types
    a=4: 3461 local multisets, 7634 child profiles, 235 arc types.

These constraints may admit profiles which cannot be glued into a physical hypergraph; this only strengthens the desired contraction test.

## 3. Exact message-dependent norm

Use exactly the finite hard-core reduction and derivative proof in sections 2--3 of the [singleton/double theorem](mixed-single-double-clone-barrier-agent54.md). A module weight is <=a. The deletion ratio R=w product_i(1+R_i)^(-1) has child derivative sqrt(q q_i) in phi=asinh(sqrt R) coordinates, q=R/(1+R); direct derivative in any bounded log-activity score direction is <=B/2. Every non-root call has a parent type and an allowed child multiset above, even with other deleted neighbors.

For each type with first size a, use exact geometric occupancy bins with r=511/512 and upper activity a (not 1001a/1000). All bins cover q in [0,a/(1+a)]. The parent capacity C_j is the maximal child index sum such that (1-r^j)/r^j <= a r^(sum j_i). Integer square-root rounding U_j/Q >= sqrt(q_upper), Q=10^9, and exact max-plus convolution over all child multisets produce a conservative integer upper bound T(z) on every weighted derivative row. A positive integer table z satisfying

    10000 T(z) <= 9995 z

in every bin gives strict row contraction rho<=9995/10000 in the scaled derivative norm. A finite geometric series and a separate degree-five root bound imply bounded marginal derivatives in every bounded score direction; differentiating the finite Gibbs measure gives the variance claim. Conditional alternative choices add only O(B^2 |V(F)|). All details of binning, arithmetic, and the analytic bridge are identical to the cited theorem; the new part is the exhaustive aggregate physical profiles and their enlarged table.

## 4. Exact local computation

[Python generator](../sims/clone_biclique_grid54.py), [integer C++ checker](../sims/clone_biclique_cert54.cpp). From the dossier directory run

    g++ -O3 -std=c++17 sims/clone_biclique_cert54.cpp -o /tmp/clone_biclique_cert54
    python3 sims/clone_biclique_grid54.py | /tmp/clone_biclique_cert54

The generator uses only Python stdlib, exact Fraction arithmetic, and integer square roots. The checker uses signed 64-bit nonnegative integer DP and 128-bit rescale/comparison, with products bounded by 4*10^18. It returns PASS only after an exhaustive verification of every table entry, regardless of how candidate weights were obtained. The deterministic positive-integer search starts all entries at 10^9 and rescales z+T(z) to max 10^9 with upward rounding.

Local exact run, 2026-12-11:

    T 4 N 512 L 1 Jmax 824 bins 274755
    0 worst ratio 1541156434/1000000000 type/bin 16,317 min integer margin -5416564340000
    10 worst ratio 786186591/785225005 type/bin 4,364 min integer margin -13574210655
    13 worst ratio 742734192/743135150 type/bin 4,378 min integer margin 293904250
    PASS rho <= 9995/10000, exact exhaustive DP. Iteration 13, minimum margin 293904250

Separate T=3 N=512 L=1 run: 52 types, 1,639 child profiles, 32,718 table entries, PASS iteration 14, minimum margin 980834580. Not needed for the stronger size-four claim.

## 5. Scope

This extends the finite-volume clone-module barrier to arbitrary mixtures of sizes up to four at unit activity, including heterogeneous nonbipartite quotients. The previous singleton/double theorem still gives a small above-unit activity interval. The arbitrary irregular degree-two-mediator theorem covers unbounded sizes on one side of degree <=2. These are complementary structural exclusions, not separate original-question counts. No full Lean formalization is claimed for the exhaustive computation or analytic bridge. Larger branching modules and non-clique multiport signatures remain the next substantive construction possibilities.
