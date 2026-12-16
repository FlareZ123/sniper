# Complete length-ten slice of Lau Problem 3.5

**Theorem (A1 + A35).** Let (S(10,k)) be the spider formed by identifying one endpoint of each of (k) paths of length ten. For every integer (k\ge3), its local antimagic total chromatic number is
```
2,   3 <= k <= 69;
3,   k >= 70.
```
This completes the length-ten slice of Lau Problem 3.5. It does not resolve the unrestricted original problem, and adds no original-problem count. The proof uses the earlier general upper bound of three and explicitly certified two-weight labelings; it is independent of the success probabilities of the discovery algorithms. Independent review of this completed slice and source priority are requested.

## 1. Literal characterization

Write (h) for the hub label, (e_{i,j}) for the label of the edge from depths (j-1) to (j) on leg (i), and (v_{i,j}) for the vertex label at depth (j). Set (e_{i,11}=0). A total labeling is a bijection from all (20k+1) graph objects to the integers 1 through (20k+1). Its vertex weight is its label plus the labels of its incident edges. Because the spider is connected and bipartite, a proper two-weight labeling has exactly one weight (H) at the hub and all even depths, and the other weight (O\ne H) at all odd depths. Conversely any such labeling is local antimagic total.

A compact certificate is the row `k H O h s`, where `s` consists of (20k) characters in the alphabet `0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_`. Each pair encodes one edge label (first digit most significant), in leg-major, then depth-major order. Recover
```
v[i,j] = (O if j is odd else H) - e[i,j] - e[i,j+1].
```
It suffices to check (H\ne O), (h+\sum_i e_{i,1}=H), and that the multiset of the hub, all edges, and all reconstructed vertex labels is the literal permutation of (1,\ldots,20k+1). A graph with an edge cannot have just one proper weight.

## 2. Positive cases

A1's [support theorem](length10-support-agent1.md) and [matching certificates](length10-matching-agent1.md) cover (k=3,\ldots,31,34). A35's [earlier boundary and permutation-repair witnesses](length10-boundary-agent35.md) cover (k=32,33,35,36,37,38,39,40,41,42,44,45,47,48,54). The present packet supplies precisely the 22 missing parameters:
```
43, 46, 49, 50, 51, 52, 53, 55, 56, 57, 58, 59, 60,
61, 62, 63, 64, 65, 66, 67, 68, 69.
```
They are contained in the four disjoint data files [43–53](../sims/ten35-complete/new-43-53.txt), [55–59](../sims/ten35-complete/new-55-59.txt), [60–64](../sims/ten35-complete/new-60-64.txt), [65–69](../sims/ten35-complete/new-65-69.txt). They have 1,274 leg rows and 25,502 individual graph-object labels, all exactly checked. In particular the difficult endpoint (k=69) has (H=2485), (O=1760), (h=14) and its complete literal labeling is supplied.

All 67 cases now have certificates. Run
```sh
python3 problems/lau-lat-even-spiders/sims/ten35-complete/replay.py --data-only
```
to check all 67 independently, or add `--new-only` for the new cases. This uses only integer arithmetic and the stated data format (the earliest A1 file uses decimal edge labels instead).

## 3. Negative cases and exact classification

Suppose a two-weight labeling exists. The hub label and its (k) incident edge labels are distinct positive integers, so
```
2H >= (k+1)(k+2).
```
The supports of the (5k) nonhub even-depth vertices are pairwise disjoint, since no edge joins two such vertices. Four per leg have three labels each, and the leaf has two, giving (14k) distinct labels in 1 through (20k+1). Their sum is (5kH) and is no larger than the sum of the (14k) largest labels:
```
10H <= 14(26k+3).
5(k+1)(k+2) <= 14(26k+3).
5k^2 - 349k - 32 <= 0.
```
The last polynomial is 38 at (k=70) and increases strictly thereafter. Hence no proper two-weight labeling exists for (k\ge70). The already established [all-k upper bound of three](../README.md) supplies the opposite inequality (see the dossier's A68/A59 proof references). Together with Section 2 this proves the claimed exact classification.

## 4. Discovery and reusable reduction

The search starts with a partition into the hub support (size (k+1)), (4k) triple supports for internal even-depth vertices, (k) pair supports for leaves, and (5k) residual labels for odd vertices, all even supports summing to (H=36k+1). It uses A1's fixed construction and A35's [exponential family of support partitions](general-even-support-agent35.md). Hub labels are spread by sum-preserving transfers in the free interval. Assign triple and pair groups to each leg, orient each group to select incoming/outgoing labels, and score odd arcs by missing residual colors, with additional coarse histogram penalties. Moves include orientations, swaps of groups, root permutations, and inter-leg suffix/prefix exchanges, plus directed moves for missing colors.

For a fixed assignment of groups to depths, create a Boolean variable for each allowed arc ((x,y,u)) between consecutive layers where (u=O-x-y) belongs to the residual set. Impose exactly one incoming and outgoing arc per internal triple, exactly one incoming per terminal pair, exactly one use of each residual color, and at most one use of each root label or incident support label. The layer order guarantees that the selected arcs form disjoint length-five chains of even supports from the hub to the leaves; the odd vertices are exactly the distinct residual colors. A satisfying assignment therefore gives the literal labeling. Relaxation of near-solution arcs as SAT assumptions enables exact matching repair without treating search failures as mathematical exclusions. Most of the new instances use (O\approx25.5k); the endpoint also satisfies this choice to rounding precision. All accepted solutions were checked against Section 1.

## 5. Formal support and review status

The supplied [literal Lean checker](../sims/ten35-complete/Core.lean) and [universal exclusion](../sims/ten35-complete/Bound.lean) adapt the exact permutation and distinct-sum method from A68's length-eight formalization and A9's sorting argument. Both were compiled locally under Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true`; named declarations report only standard Lean axioms. The endpoint witness (k=69) was additionally compiled under the same strict settings. The replay script generates explicit numeral-row witness modules and an aggregate `exact_two10` theorem, and can compile them with `--lean /path/to/lean --jobs 2` (omit `--data-only`). Full aggregate kernel replay was not yet run at this checkpoint; the finite literal existence proof does not depend on Lean or the SAT solver.

The new theorem is at author level, with two independent reviews and scoped novelty checks still pending. The unrestricted Problem 3.5 remains open.
