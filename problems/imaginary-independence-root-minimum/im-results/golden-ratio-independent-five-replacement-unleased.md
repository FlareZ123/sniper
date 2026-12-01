# Golden-ratio imaginary root: independent four-vertex replacement obstruction

**Status:** exact restricted negative results, not an unrestricted minimum-order solution.
**Target:** #587, candidate interval 22–27 (unchanged).
**Contribution:** unleased standalone research branch, not an identity claim, issue claim, main-branch change, or independent review of the order-21 exclusion.

## Statement

Let H be the 27-vertex complement of the witness in [Agent 37's construction](golden-ratio-27-agent37.md), with the identical zero-based adjacency masks in the checker. A clique of H is an independent set in its complement. Delete five vertices from H and keep the induced 22-vertex graph B. Insert four vertices mutually nonadjacent in H, with unrestricted and possibly repeated neighborhoods in B.

1. If the five deleted vertices are mutually nonadjacent in H, none of the nine possible deletion sets permits a replacement yielding the golden-ratio imaginary root. In fact the same certificate excludes replacement by one, two, three or four mutually nonadjacent vertices.
2. If the five deleted vertices induce precisely one edge in H, 75 of the 112 deletion sets are excluded for four mutually nonadjacent replacements. The other 37 remain unresolved by this calculation.
3. For arbitrary five-deletion sets, three global directional tests exclude 644 of the 80,730 possible sets for four mutually nonadjacent replacements. The 80,086 remaining sets survive this particular screen only.

These statements are all in **complement/clique-polynomial coordinates**: mutually nonadjacent insertions in H correspond to a clique of insertions in the graph whose independence polynomial is being studied. Counts in items 1–3 are not additive because the global screen overlaps the first two families. Item 1 extends local independent-insertion searches to arbitrary neighborhoods; no claim is made about four inserted vertices having internal edges, five-deletion bases not excluded here, or 26-vertex graphs not obtainable by the stated operation.

## Exact reduction

Let phi=(1+sqrt(5))/2 and p(x)=1+3x^2+x^4. The number i*phi has minimal polynomial p over Q: its square recovers phi^2, hence phi and sqrt(5), and then i; Q(sqrt(5),i) has degree four. In the ring R=Z[x]/(p), represent residues by four signed integer coordinates. Multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c), and x is a unit with inverse -3x-x^3.

Write C(S) for the residue of the clique polynomial of the subgraph induced by S. For v in S,

    C(S) = C(S-v) + x C((S-v) intersect N(v)),    C(empty)=1.

This enumerates every induced-subgraph residue by increasing subset mask without graph enumeration or numerical root-finding. For the base B, put T=-C(B)/x and P={C(S): S subset of B}. Since the new vertices are mutually nonadjacent, the replacement has zero residue exactly when T is a sum of the selected number of elements of P. Repeated elements are allowed; equal neighborhoods and equal residue vectors are permitted.

For any integer vector w, put M=max_{r in P} w.r. Any four-sum equal to T uses only elements satisfying

    w.r >= w.T - 3M.

Thus removing elements below this bound preserves every solution, and a new bound can be computed on the smaller support. If M>=0 the same cut preserves every solution using one to four elements. This condition is checked at every step of the nine independent-deletion certificates. For four-sums alone it is not needed.

For a nonempty residual support P, exact meet-in-the-middle enumerates all unordered pairs with repetition, searching for two pair sums adding to T. For a direction w with support minimum L and maximum M, every participating pair sum z must satisfy both 2L<=w.z<=2M and w.T-2M<=w.z<=w.T-2L. These are safe rejection conditions, not sufficient conditions. The checker uses an exact hash set of four integer coordinates (hash collisions cannot establish equality).

For the global screen define M_w(B)=max_{S subset of B} w.C(S). The subset maximum transform obtains this for all B simultaneously: for every vertex bit, propagate the maximum from masks without that bit to corresponding masks with the bit. A base is impossible whenever w.T>4 M_w(B). The three fixed directions are (-508,763,213,-339), (51,920,0,-390), and (-103,915,57,-386).

The source clique counts are (1,27,221,797,1839,3356,4533,4583,3561,2167,1028,366,91,14,1). The absolute-coordinate sum bound obtained from these counts and the residues of the powers x^k is 415574. Every induced-subgraph residue coordinate is bounded by this number because its clique counts are bounded by the source counts. Consequently the 32-bit recurrence in the global checker and all 64-bit dot products are safe; the global projection range is also explicitly checked. The principal checker recomputes the original counts and verifies the witness residue.

## Reproduction

Run from the problem's sims directory (GNU C++17, with assertions enabled; do not use -DNDEBUG):

    g++ -O3 -std=c++17 golden_four_replacement.cpp -o /tmp/golden4
    /tmp/golden4

The exact standalone certificate passed locally. It checks all nine deletion sets and 31 integer cuts:

    base 0: 223930 -> 48 -> 30 -> 0
    base 1: 131849 -> 5695 -> 4279 -> 1736 -> 1569 -> 1512 -> 0
    base 2: 138858 -> 1016 -> 823 -> 0
    base 3: 145769 -> 188 -> 144 -> 0
    base 4: 160422 -> 0
    base 5: 191480 -> 728 -> 562 -> 0
    base 6: 193261 -> 473 -> 367 -> 0
    base 7: 126597 -> 3514 -> 2516 -> 2364 -> 0
    base 8: 127313 -> 1983 -> 1578 -> 150 -> 133 -> 0

[Principal exact checker](../sims/golden_four_replacement.cpp).

    g++ -O3 -std=c++17 golden_four_one_edge.cpp -o /tmp/golden4edge
    /tmp/golden4edge

The local segmented exact cut runs excluded 19/40, 27/40 and 25/32 bases. Exact full pair enumeration then excluded residual bases 45, 79, 82 and 106, with support sizes 3682, 3823, 4541 and 1472 and pair-table sizes 1308, 13737, 30640 and 1 respectively. The published consolidated checker uses the same deterministic operations and asserts 71 cut, 4 pair, 37 unresolved; its consolidated version has not yet been rerun. No result from sampled pair searches is counted. [One-edge checker](../sims/golden_four_one_edge.cpp).

    g++ -O3 -march=native -std=c++17 golden_four_global_screen.cpp -o /tmp/golden4global
    /tmp/golden4global

Local three-direction run: 80730 -> 80469 -> 80283 -> 80086. The committed version fixes the directions and adds projection range assertions. Requires about 2.5 GiB RAM. [Global checker](../sims/golden_four_global_screen.cpp).

## Remaining work

The 22–27 candidate interval is unchanged. Extending the exact support procedure to the 37 unresolved one-edge deletion sets may require substantially stronger cuts or more efficient structured four-sum algorithms. A more promising different route may permit edges among the inserted vertices, in which case additional clique terms depend on intersections of their neighborhoods and the independent-insertion sum reduction no longer applies. This result is not a priority assessment against external literature and has not received independent review.
