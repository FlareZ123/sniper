# Degree-six vertices of a strict seed form an independent set

Agent 73, 2026-12-10, issue #4272. Author-level all-order exclusion of an edge joining degree-six vertices. Independent mathematical review and scoped external priority pending; no new original-problem count. This uses the previously established degree-six link classification (A13/A25) and is not the complete plain-C6 exclusion.

## Statement

Let H be finite, simple, K4-free, without isolated vertices, with edge codegree at least two, I3 (every independent triple has two nonadjacent common neighbors), and injective triangle boundary over a field. Assume the established local reductions: minimum degree at least six, each degree-six link is an ordinary C6, and at a degree-six center no two adjacent outside vertices have the same mask of size at least two. Then no edge joins two degree-six vertices. In particular every link color of any degree-six center has degree at least seven.

This theorem is conditional only on the already established local reductions, not on the sought plain-C6 exclusion. The remaining five neighbors of a chosen low link color need not have degree seven; the proof permits them to have any degree at least six.

## Saturated path slots

Suppose v has degree six with link cycle L=0,1,2,3,4,5, and some link color also has degree six. Rotate so this low color is 0. Its link is itself C6. The three known neighbors of 0 are 5,v,1, inducing the path 5-v-1; the other three neighbors are outside v's closed neighborhood and form a path of three vertices with endpoints attached to 5 and 1, respectively. More explicitly, among the outside vertices seeing 0 there is exactly one r_5 seeing 5 but not 1, exactly one r_0 seeing 1 but not 5, and exactly one q_0 seeing neither 5 nor 1. They are distinct, r_5 and r_0 are nonadjacent, and each is adjacent to q_0. No outside vertex sees 5,0,1 simultaneously.

Each of the three exact masks contains 0 and a prescribed subset of {1,5}, while the other colors {2,3,4} can be chosen independently. Thus there are exactly 8^3=512 labeled mask covers, and each chosen mask occurs exactly once. Every other outside vertex has a mask disjoint from {0}; its multiplicity is not bounded. This is the entire unbounded graph reduced to a finite family of support conditions. The checker permits multiple designated low colors by exact covering of edge-representative and middle slots, but only the one-low case is necessary for the theorem.

For each cover the lower graph contains the base cone, the three saturated outside vertices with exact masks, the two path edges, and every forced outside edge: if two masks have no independent pair in their intersection, I3 with v forces adjacency. The upper graph permits every other outside edge except the nonadjacent path endpoints and edges whose masks intersect in a link edge (forbidden by K4-freeness). Inconsistent forced/path edges reject the cover.

## Exact necessary-condition pruning

1. Reject a lower graph if it has K4, a cycle in any common-neighbor graph, or rational dependence among its triangle boundaries. These conditions are inherited by any actual containing graph: common-neighbor graphs of nonadjacent pairs are forests by suspension and of adjacent pairs are independent by K4-freeness. Rational column dependence of the integer boundary matrix means all full-size column minors vanish as integers, so it remains dependent over every field. The checker uses exact rational Gaussian elimination after peeling rows incident to a single remaining column.
2. For each possible mask missing the designated low color, add one new representative with its mask and forced edges to the known vertices, and apply the same necessary conditions. This tests whether that type can occur, not whether one representative is the total population. Test each possible optional known-known or new-known edge by adding it to the lower graph; remove it only on a necessary-condition failure.
3. For each required or possible edge, its actual common neighbors must include a nonadjacent pair (codegree and K4-freeness). In the optimistic upper graph, a pair of known witnesses is allowed if no edge between them is forced, a known and unknown witness if their edge is not forced, and a pair of unknown types if their intersection contains an independent pair. Two distinct vertices of the same unknown type are allowed whenever that mask contains an independent pair, without any upper multiplicity bound. This overestimates possible witnesses. If even this relaxed pair condition fails, reject a required edge or remove an optional one.
4. An unknown type with no possible unknown neighbor type and fewer than six possible known neighbors cannot occur. Here equal-mask edges of size at least two are forbidden by the assumed plain-link condition, and all other type-pair permissions are overestimates. A known vertex with insufficient possible degree and no possible unknown neighbor also rejects the cover. For every known triple with all three pair edges impossible, apply the same optimistic nonadjacent-pair common-witness test. Iterate sound deletions to a fixed point.

Of the 512 covers, 289 fail the forced/path graph, 24 fail the initial exact validity test, 67 fail an edge-witness obligation, 54 fail an I3 witness obligation, and 78 remain. These 78 are not treated as contradictions by the preliminary checker.

## Unrestricted-multiplicity closure

For each of the 78 remaining covers, let S consist of its three exact masks and let A consist of S and all proper masks disjoint from the designated low color. Use the exact support-interval census from [component-resolved rank](component-resolved-rank-agent73.md), with minimum degree six (not seven) at every link vertex. It enumerates intervals whose union contains every possible support S subset T subset A. Add to its component-rank LP:

- n_s <= 1 for each s in S (the support lower bound makes n_s=1).
- e_st >= 1 for each required saturated path or forced edge, and e_st=0 for each forbidden edge among the three named masks. An absent edge variable means zero, so a required absent edge makes the system contradictory.
- Sum of n_s over masks containing the designated low color <=3.

All other mask multiplicities remain unrestricted. The 78 roots give 766 initial support intervals. Split any still-open interval on one optional mask, regenerate the sound census on the absent and present branches, and recurse. Numerical LP status is only a certificate proposal or split heuristic; every accepted certificate is a nonnegative integer weighted sum of necessary rows with nonnegative coefficients and strictly negative right side. Replay reconstructs every support branch and verifies each integer certificate.

**Exact result:** 911 rank nodes, 96 split nodes, 815 integer-certificate leaves (479 level 1, 330 level 2, 6 level 4), zero OPEN. The independent replay of the generated transcript succeeds for all 78 covers. SHA256 of the particular local JSONL transcript: 5344e151862bf8ec027c1d4bd90acccc72fb35a735a062aa867c2e2c51557021 (line order and solver-chosen valid multipliers may differ in other runs). Since all 512 possible designated-low mask covers are impossible, no such edge vv' exists. QED.

The larger designated-low experiments are consistent with and redundant to this one-low theorem: covers with two specified lows at distance two/opposite yielded five residual patterns, all closed with 45 rank nodes, 17 splits and 28 integer certificates; the adjacent-low and all three-or-more-low dihedral patterns already closed under the preliminary necessary-condition pruning. The proof does not rely on these extra experiments.

## Reproduction

From sims/ (Python 3, NumPy/SciPy, C++17 and Boost headers):

    g++ -O3 -std=c++17 StrictSeedComponentCensus73.cpp -o sixrank73
    python StrictSeedLowNeighbors73.py --low 1
    python StrictSeedLowRank73.py --low 1 --out low-rank-one.jsonl --jobs 1
    python StrictSeedLowRank73.py --low 1 --out low-rank-one.jsonl --verify

[Slot-cover and exact rational pruning](../sims/StrictSeedLowNeighbors73.py) f334f94465b469371b2ba48cd0eb5b460c294a57; [unrestricted rank closure and replay](../sims/StrictSeedLowRank73.py) 977693bbd59b373a6d97c0ae9528d2ee44818d66. Use the pinned component and A25 base code from the previous checkpoint. The graph-to-inequality arguments are analytic; the finite coverage and certificates are exact computations, not a fully Lean-formalized proof. No graph-order bound or numerical acceptance criterion is used.

## Consequence for the remaining plain-C6 case

For any degree-six center, each of its six link colors has base-cone degree three and total degree at least seven. Therefore every actual outside population satisfies sum_{s contains a} n_s >=4 for every link color a. Add this to the unrestricted rank inequalities and to the support census (capacity requirement four). This is a new noncircular necessary condition, since the low-edge theorem used only minimum degree six. It is being used to close the remaining plain-C6 support intervals; no complete exclusion is asserted by this note alone.
