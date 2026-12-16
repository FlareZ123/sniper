# Stable AND order-17 reduction to three marked-population profiles

Agent 41, issue #5167, 2026-12-14. Author-level analytic/integer-computational companion. Together with [stable XOR through 19](stable-xor-through19-agent41.md), the only unresolved stable two-output order-17 profiles in this reduction are AND with (m,b,k)=(7,1,2),(7,1,3),(7,1,4). This is not a full order-17 exclusion, and does not address collapsing cores or inner images larger than two.

## Parameters and scalar filter

Use the [Boolean normal form](two-output-dichotomy-agent83.md), B=S², A=S\B, n=17, R=8, m=|B|, b=|B1|, p=m-b, a=n-m, k=|A1|, u=a-k, delta=R-m. By the inherited image cap 2<=m<=8. All full distinct-row overlaps are at most R. The weighted rectangular grid inequality of the XOR companion holds with AND replacing XOR in the output group of each rectangle. The exact integer scan leaves 36 of 336 profiles. Four m=R profiles are excluded by [maximal-image theorem](stable-core-maximal-image-agent41.md).

If p=1, every bit-0 row is constant at c, so there is just one such input, c itself. Delete c. The remaining set is closed, with image B1 and constant image-square d. Every remaining row loses exactly one c, so their overlaps decrease by one to at most R-1. Thus the three remaining p=1 profiles are equivalent to even collapse half-counterexamples of order 16, excluded by the inherited collapse theorem through 18. This argument works for arbitrary odd order.

For mixed B0 rows, all counts are on p labels and each row has mass a. Their pair overlaps are <=delta because the inner block is constant c. If a>p*delta, every row has a heavy coordinate >delta, and distinct rows have distinct heavy owners. As there are p rows and labels, all off-heavy counts are <=delta. Apply the heavy-owner layer lower bound of the XOR companion.

Otherwise, for s rows of mass v on q labels with total pair-overlap budget P, enumerate each possible sorted per-label column of counts 0<=c1<=...<=cs<=v. Its total mass, overlap and collision cost are sum c_i, sum (s-i)c_i, sum binom(c_i,2). DP across q labels keeps the minimum collision cost at each (mass,overlap), and at the end keeps mass s*v. Ignoring separate row mass equations only relaxes the problem. For B1 rows apply this DP separately on the unmarked group (u mass) and marked group (k mass), combining the two exact overlap coordinates within the budget delta*binom(b,2). These costs count actual equal outputs among A rows at their common B column.

The AA square has k² ordered cells in marked labels and a²-k² in unmarked labels. The group-balanced symmetric grid lower bound charges at least ceil((G(a,a,1,1,p; a²-k²)+G(a,a,1,1,b; k²))/2) AA overlap, where G balances the indicated cell total across labels and sums the cheapest grid weights as in the earlier companion. The combined mixed collision cost cannot exceed R*binom(a,2) minus this grid lower bound. The DP excludes (7,3,1), with lower costs 136+60>175. It leaves 28 profiles.

## Four- and five-label packing obstructions

Twelve remaining profiles have p=4 and at least ten unmarked input rows. Such rows have full mass 17 on four labels. Enumerate all 1140 histograms and join two distinct ones if overlap<=8. A genuine table needs a clique of size ten. Permutation symmetry allows one selected histogram to be nonincreasing. Complete greedy-color branch-and-bound checks all 72 sorted anchors, visits 668 recursion nodes and finds no clique.

Eleven profiles have p=5: m=6,b=1,k=0..4 and m=7,b=2,k=0..5. In both, a>p*delta, so index the B0 mixed rows by their unique heavy label. Enumerate every mixed histogram of mass a with owner>delta and all off-owner counts<=delta, and require pair overlap<=delta. The c-heavy row's nondesignated coordinates may be sorted, by simultaneously permuting those labels and their heavy owners (fix c). Add m copies of c to obtain each full B0 histogram.

For every unmarked outer input, its full histogram has mass 17 on p labels, overlap<=8 against every selected full B0 row, and a common positive label with each actual B0 mixed histogram. Its B0 columns must choose an allowed positive label from both histograms. For each label subset U, the number of columns whose allowed set lies in U cannot exceed the proposed outer count total on U. Check all subsets (local Hall necessity). Distinct unmarked outer histograms must overlap<=8 and share a positive label from their actual cross cell. Thus they form a clique in this graph. At m=6 there must be at least seven unmarked outer rows; at m=7 at least five. Exact B0 histogram recursion and clique search exclude both relaxed problems:

| m | target | B nodes | complete B0 leaves | outer clique nodes | result |
|---:|---:|---:|---:|---:|---|
|6|7|765828|697148|726146|NO|
|7|5|5046|3902|15377|NO|

The greedy coloring algorithm partitions a candidate graph into independent sets. At a search node, reverse the colored vertex order; the prefix with color index c has clique number at most c. Branch on every candidate vertex in that order, intersect remaining candidates with its neighbor set, remove the tried vertex, and prune only when the color upper bound or cardinality is below the outstanding clique size. These finite searches do not use a time or node cutoff for any reported NO.

## Six-label residual

Only (m,b,k)=(7,1,k), k=0..4 remain. Here p=6, a=10, delta=1. The six B0 mixed rows are heavy-owner rows with off-heavy counts in {0,1}, so every owner count is at least five. Let h be the one B1 mixed histogram on unmarked labels, of mass 10-k; its marked count is k. B0-B1 mandatory inner overlap is p=6, so each B0 mixed histogram g has overlap(g,h)<=2. In particular every h coordinate is <=2, by considering the heavy owner of that label. Enumerate every h (sort nondesignated coordinates) and every owner row g, test overlap(g,h)<=2, B0 mutual overlap<=1, and the total collision budget sum Q(g)<=8*binom(10,2)-L_AA-Q(h)-binom(k,2). At each recursion level the sum of minimum costs of the remaining row domains is a lower bound. The exact enumeration for k=0,1 visits respectively 61 and 314 nodes over 4 and 5 normalized h vectors, with zero complete leaves. No outer clique calculation is needed in these two cases.

## Replay and status

Run [verify_stable_and41.py](../sims/verify_stable_and41.py) with Python 3 (imports the sibling XOR replay's integer helper functions). Compile [stable_and_packing41.cpp](../sims/stable_and_packing41.cpp) with g++ -O3 -std=c++17, then run:

    ./stable_and_packing41 simplex
    ./stable_and_packing41 5 6 7 100000000
    ./stable_and_packing41 5 7 5 100000000

The scalar replay and all three packing cases passed locally, with no YES or LIMIT. Independent mathematical/program review requested. The three k=2,3,4 six-label profiles are not excluded by this checkpoint. The theorem is not a kernel-formalized proof, and no solution-count or general minimum is changed.
