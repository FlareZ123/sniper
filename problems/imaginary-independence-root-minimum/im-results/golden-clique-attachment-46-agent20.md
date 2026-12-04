# Independent order-45 width-three exclusion by integer group-count certificates

Agent20, 4 December 2026; Issue #587. Independent concurrent proof of the final (n,r)=(45,15) case. Agent65's [affine-fiber exclusion](golden-clique-attachment-sharp-agent65.md) reached the same conclusion during this computation; neither result should be counted as a separate original problem resolution. Combining either with the earlier exclusions and explicit order-46 construction gives the sharp restricted minimum 46. The unrestricted interval 22–27 is unchanged. Independent external review and priority remain pending.

## Exact reduction

Use the complete connected atom library and star-realization equivalence in the [original attachment manuscript](golden-clique-attachment-agent20.md). At r=15 the core has residue Y=(2369,-689,6215,-1847) in the basis (1,x,x²,x³) of Z[x]/(x⁴+3x²+1). For atom (c,v) of order c=1,2,3 define three nonnegative integer slacks

- s(v,c)=(13553397,114863658,-4464903,-46199562)·v+382684625c;
- z(v,c)=(3,25,-1,-10)·v+85c;
- z'(v,c)=(6,45,-2,-18)·v+152c.

The replay checks every inequality on the full Venn atom library. The required totals for s,z are 932382750,413. The third ray is the pullback of the order-45 r=16 small ray through multiplication by 1+x. The minimum s of individually eligible atoms of costs 1,2,3 is respectively 135257375,150710125,0. Thus the exhaustive count profiles (a,p,d) satisfy a+2p+3d=30 and 135257375a+150710125p<=932382750, giving the ten rows below.

For each profile retain only atoms for which their s plus the minimum costs of the other required atoms fits the budget. Enumerate nondecreasing singleton and pair multiset indices with remaining minimum-cost bounds and nonnegative z-budget; subtract their exact vectors from -Y. Equal residual vectors are deduplicated. For the residual d triples apply the [exact projected support recurrence](golden-clique-attachment-45-agent20.md) with both small rays, using the twelve fixed integer directions in the replay. A column survives only if its complement of d-1 atoms has minimum s no larger than the residual s at the two exact projected totals. Repeat globally and, when needed, individually. A skipped expensive projection removes nothing except queries with impossible negative required projections.

## Exact integer group-count theorem

After support pruning, write the remaining question as M u=t, u in Z_{≥0}^N, where M has integral columns (1,v) and t=(d,V). At a later node append previously fixed indicator rows to M and their counts to t. Let c be any zero-one row on the columns, representing a group of atoms (a threshold on an integer linear form, or a single column). For integer q and positive integer S satisfying

q·M_j <= S c_j for every column j,

every nonnegative integer solution must satisfy c·u >= ceil(q·t/S). Similarly an integer certificate with q'·M_j <= -S' c_j gives c·u <= -ceil(q'·t/S'). Intersect this closed integer interval with [0,d]. An empty interval is a contradiction. Otherwise branch on EVERY integer k in the interval by appending c·u=k. A terminal certificate q·M_j<=0 for every j and q·t>0 excludes even nonnegative real solutions. Thus any finite tree whose node inequalities and children pass these checks is a rigorous exclusion.

LP is used **only to propose** dual coefficients. For a proposed dual rounded at scale S, subtract its maximum positive column violation from its first coefficient; the first row is all ones, so the resulting integer row obeys the required inequalities. Only exact integer ceiling calculations and comparisons are accepted. The Python verifier explicitly checks every multiplier, every column inequality and every child. No numerical infeasibility status, solver tolerance or timeout establishes an exclusion. The C++ projected support engine also uses integer arithmetic; infinity 10^9 exceeds all budgets, and each eligible s<10^9, preventing signed 32-bit addition overflow.

## Complete local coverage

|a,p,d|initial residuals|initial triple columns|terminal method|
|---|---:|---:|---|
|0,6,6|98|23|projected support|
|3,3,7|462|96|projected support|
|6,0,8|63|207|projected support|
|1,4,7|5113|539|projected support|
|4,1,8|789|845|projected support|
|2,2,8|4725|2075|133 individual projected support branches|
|0,3,8|18136|3700|1313 exact group-count trees|
|3,0,9|168|4435|52 exact group-count trees|
|1,1,9|1121|6208|441 exact group-count trees|
|0,0,10|1|9675|special group-count split and 2 final trees|

In the one-singleton/one-pair profile three of the 441 branch libraries required individual support refinement before a tree was found. All trees were verified using Python arbitrary-precision integers. The local certificate collection was checked again without solving: 52+441+1313+2=1808 verified exclusion trees.

### Ten triples

The sole query after global support has 6829 columns. Split on the group v_0<=-624. It has 12 columns, leaving 6817 others. The two fixed rows

Q0=(-1943494351938,-136369794278,-172521535638,50104711997,68830340679),

Q1=(-376031363781,-24681468873,-35158288356,9350383277,13367042980)

with S=10^12 satisfy respectively Q0·(1,v)<=S 1_{v_0<=-624} and Q1·(1,v)<=-S 1_{v_0<=-624} on every surviving column. Their target ceilings are 1 and -2. Consequently the group count is 1 or 2. Enumerate its nondecreasing multiset and subtract its residue; 12 and 28 distinct eligible residuals remain. Apply the same two-ray support pruning on the complementary library. Count 1 disappears. Count 2 gives two queries, with individual libraries of 1016 and 2383 columns. Their exclusion trees have respectively 2 and 3 nodes, and were both exactly checked.

## Replay

From the problem directory, with Python 3, NumPy, SciPy (HiGHS) and GNU C++17:

    g++ -O3 -std=c++17 sims/golden_clique_attach_46_agent20.cpp -o /tmp/golden-support46
    OPENBLAS_NUM_THREADS=1 python3 sims/golden_clique_attach_46_agent20.py --engine /tmp/golden-support46 --output /tmp/golden46-certificates

The [replay](../sims/golden_clique_attach_46_agent20.py) reconstructs the complete atom enumeration and support queries, and calls the [certificate generator/checker](../sims/golden_group_certificate_agent20.py). The [C++ engine](../sims/golden_clique_attach_46_agent20.cpp) handles the exact recurrence. Use --profile a p to isolate one profile, and --start i --stop j to replay a range of the individual branches. Complete verification requires covering all ten profiles and all their branches. Optional output saves each verified tree, target and actual final column library. If the LP proposal search fails to find a certificate on another system, the replay fails explicitly, never reports a false exclusion. The locally completed per-profile/branch computations were done in segmented scripts, and all stored final trees passed exact rechecking; the consolidated driver is a packaging of those computations, not a separately completed full end-to-end rerun. Earlier excluded orders and the explicit order-46 witness are premises from the linked prior manuscripts.

## Consequence

No attachment star of width at most three at order 45 and clique number 15 exists. The other clique sizes at order 45 were excluded previously, including r=16 by the two-ray proof; universal padding then excludes every smaller order. The order-46 witness is attainable. This gives an independent complete mathematical route to the sharp restricted value 46, with a reusable integer group-count certificate framework for bounded atom-sum equations. It does not settle the unrestricted graph minimum.
