# Exact all-order six-path degree-monotone saturation (Agent 90)

**Status:** new author-level complete determination of h(n,6), pending independent graph-theoretic and computational review and scoped external priority. No additional original-problem count; original CLZ 2015 Problems 4 and 8 concern general k.

## Main theorem

Let h(n,6) be the minimum edge count of a simple graph G on n>=6 vertices with no weakly degree-monotone simple path on six vertices, but with such a path after inserting any missing edge (degrees are recomputed). Then
```
h(6,6)=14,
h(7,6)=13,
h(15,6)=20,
h(n,6)=(5n+c[n mod 12])/4 for every other n>=8,
c=(0,11,10,9,4,11,6,13,8,3,10,9).
```

This removes all finite-order uncertainty from the [eventual theorem](six-complete-agent90.md). It uses the latter's analytic lower bounds in the presence of pure triangles, a universal extension of the cubic-block catalogue to graphs without pure triangles, a complete finite template census of 40 remaining low-defect cases, two literal new seeds, and full labeled censuses at n=6,7. No raw graph search at large order is needed.

## 1. Universal cubic-block catalogue

Use the notation and graph lemmas of [exact core budget](six-core-budget-agent90.md), [bowtie/cubic-block classification](six-bowtie-agent90.md), and [integral slack](six-slack-agent90.md). In every saturated graph there are no isolated graph vertices, there is at most one graph leaf L, and degree-two vertices form singleton lows (two distinct high neighbors) or paired lows (one high neighbor each and adjacent to one another). A high has degree>=3; a cubic high has degree 3; an anomaly has degree>=4. A local maximum has no higher-degree neighbor; a strict local maximum has strictly smaller-degree neighbors. Weak high local maxima must be global degree maxima. Any component of the cubic-induced graph has no five-vertex path. When anomalies occur, every all-cubic high component is a pure triangle: the prior classification of nonpure all-cubic high components gives a weak maximum in each, impossible if a higher-degree anomaly exists. If all highs are cubic, only pure triangle matchings with optional single K4 are possible. Thus a saturated graph on n>=6 without a pure triangle must have an anomaly and every high-induced component contains one.

The preceding cubic-block catalogue is in fact valid **without the pure-triangle assumption**, including graphs with a leaf or anomalous paired lows. Here is why the necessary hypotheses of each part persist.

* The restriction on paired endpoints and attachment roots follows directly by prepending the old paired low prefix and appending an attached anomaly; every paired endpoint is within distance one of every root. A cubic block with a pair must be a tree if attached to anomalies. The earlier pendant-tree proof gives a weak cubic center in every possible paired pendant, so such pendants are impossible. Its proof only uses local insertions and weak maxima. The proof that a paired endpoint is itself a root uses a strong five-prefix to a nonroot paired endpoint: if such a prefix exists, another paired endpoint at distance two forces every attachment at the middle cubic, a paired pendant. This also does not use a pure triangle.
* The only isolated-promotion test needed for the paired-block proof was for a paired low u attached to a cubic. In an arbitrary graph containing anomalies, choose a global degree maximum v (an anomaly). It is not adjacent to u, whose sole high neighbor is cubic. Insert uv. The promoted v is terminal. Paths meeting only v are old after restoring its degree. A new path meeting u either avoids uv, giving a new path after isolated promotion of u, or ends with uv, giving a five-prefix ending at u after isolated promotion. Thus exactly the necessary test used in the paired-block proof holds. A singleton paired U still fails; for a nontrivial U the paired endpoint must have one cubic neighbor and one anomalous attachment. If its cubic neighbor has two attachments there is no suitable five-prefix; if it has one attachment and no other cubic neighbor it must have its own distinct paired low. The remaining P3 possibility with a paired low at one root and a nonroot leaf fails the insertion to that leaf (as proved previously). The prior insertion from a paired low at x to its cubic partner y forces the attachment anomaly of y to have degree exactly four; both attachment anomalies are strict local maxima from the old pair+two cubics+anomaly five-prefix. None of these failed insertions relies on the pure part.
* For unpaired cubic blocks, a nonroot cubic is a local maximum and must be strong, so it needs a singleton low followed by a four-cubic path ending there. A leaf of the full graph is attached to an anomaly and cannot lengthen a cubic prefix. Anomalous paired lows cannot precede a cubic path, either. The previous classification of trees of diameter <=3 and small cycles therefore holds verbatim. Finally the P4 with nonroot leaves is excluded by adding the edge joining its leaves: they are promoted local maxima, and every old five-prefix ending at either must contain the other.

Consequently, in a graph without pure triangles, each cubic block U has one of the following necessary types. The vector lists the number of anomaly neighbors at each cubic vertex; a cubic's remaining slots are singleton lows except in the paired edge, whose two stubs are paired. Each attachment vector is realized by distinct anomaly neighbors at that vertex.

| U | attachment vector | lambda=k-1+beta-b/2 |
|---|---|---:|
| singleton | (1),(2),(3) | k-1 |
| unpaired edge | (1,1),(1,2),(2,2) | k-1 |
| paired edge | (1,1), distinct paired lows | 0 |
| P3 | (i,1,j), i,j in {1,2} | i+j |
| P4 | (2,1,1,2) | 5 |
| triangle | (1,1,1) | 3 |
| C4 | (1,1,1,1) | 4 |

For the paired edge, each attached anomaly is a degree-four strict maximum; equivalently among anomalies it is isolated and has degree four. These are necessary templates, not a sufficient saturation classification.

## 2. Generalized slack, including exceptional leaves and anomalous pairs

Write p=4e-5n, H=s+H_c for the number of highs, s anomalies and H_c cubics; D is the sum of high degree excess over 3, C=H+D. Let e_A be the number of anomaly-anomaly edges, K the total cubic-root attachments, c the number of cubic blocks, beta their total cycle rank. Let A be the singleton-low incidence count, B_c paired-low incidences at cubics, B_a paired-low incidences at anomalies, and L graph leaves. There are no pure triangles in this section. From incidence counts,
```
e_F=e_A+K+H_c-c+beta,
A+B_c+B_a+L=3H+D-2e_F,
n=H+A/2+B_c+B_a+L,
p=2(C-L)-n.
```
Set ell=D-s+e_A+sum_U lambda_U (nonnegative integer, since B_c is twice the paired-edge count). Substituting these identities gives the exact equations
```
C=2p-2ell+B_a+5L,
n=3p-4ell+2B_a+8L.
```

If a paired low is attached to anomaly w, that anomaly is the unique high local maximum and at most one low pair has an incidence at any anomaly (as in the earlier core proof). Thus B_a<=2. Since B_c is even and B_a+B_c counts both endpoints of all low pairs, B_a is even, hence either 0 or 2. In the latter case the two endpoints of one low pair both attach to w. A leaf forces its high neighbor to be the unique high local maximum and all its low neighbors to be singleton; the anomalous-pair and leaf cases cannot coexist. The only possible (L,B_a) are (0,0),(0,2),(1,0).

In either special case L+B_a>0, no paired cubic block is possible. Its attachment anomaly would have to be a strict degree-four local maximum. The unique maximum w has degree strictly greater than all other anomalies, and therefore degree>=5 if there is another anomaly. If w has degree four, it is the only anomaly and at least one of its slots is consumed by L or B_a. There can be at most one paired cubic edge, since each consumes two slots at w. Its two paired lows would have to match one another (the anomalous pair, if present, is already matched to itself; there is no pure triangle), forbidden. Hence B_c=0 in either special case.

For any fixed n,p,L,B_a, the exact ell is (3p+2B_a+8L-n)/4 and C=(n+p+2L)/2. A negative or noninteger ell is impossible. Once s and delta=D-s are chosen, H_c=C-2s-delta and sum lambda=ell-delta-e_A. These equalities constrain the enumeration without heuristic bounds.

## 3. Complete finite template enumeration

The [finite core enumerator](../sims/six_finite_core_agent90.py) implements the following exhaustive algorithm. It uses exact degree-recomputed DFS from the previous [six_bowtie90.py](../sims/six_bowtie90.py), frozen blob 8f55bef682a598419e5932bd76604aea90a0969b, for full graph checks.

1. For each of the 40 candidate (n,p,L,B_a,ell) cases described below, enumerate s from 1 to floor(C/2) and delta from 0 to min(ell,C-2s). Enumerate nondecreasing excess tuples over anomaly degree four with sum delta (every anomaly can be relabeled in this order), and every simple anomaly edge subset of size e_A<=ell-delta. In the special cases require a unique largest degree and for each other anomaly a strictly higher anomaly neighbor, as follows from unique high local maximum. Reserve L+B_a slots at this maximum. Retain only nonnegative degree slots.
2. Enumerate multisets of the finite cubic block catalogue with total order H_c, total lambda ell-delta-e_A and no more attachment edges than free anomaly slots. In the special cases exclude paired blocks. For each block choose every allowed set of distinct anomaly neighbors at every root, respecting capacities. For paired blocks restrict roots to isolated degree-four anomalies. Unused anomaly slots and unpaired cubic slots are singleton-low incidences. Require their total to be 2(n-H-B_c-B_a-L). The algorithm may sort identical blocks by their attachment patterns, and identify patterns under edge reversal, equal P3 leaves, P4 reflection, triangle permutations and C4 dihedral symmetries; these are actual automorphisms of the corresponding cubic block and preserve the attachment multiplicity vector. Every possible assignment has a representative.
3. Before matching lows, perform an **exact** old-six-free and high-high-insertion screen. A monotone path in the old graph or after a high-high insertion consists of an initial low prefix followed by a path in the high graph. The maximum prefix length for each starting high is 2 if it has a paired incidence, otherwise 1 if it has a singleton-low or leaf incidence, otherwise 0. Every such prefix is realizable by vertices distinct from the high path. Thus for each high start i, a path of order at least 6-pref(i) in the high graph is necessary and sufficient for a six-path in the full graph. During a high-high insertion only the two high degrees and high adjacency change; the prefix bounds are unchanged. The bitmask DFS explores each allowed unused neighbor, and the screen tests every missing high-high edge. Therefore failure of any screen is a valid exclusion independent of the as-yet-undetermined low matching.
4. Match singleton incidence slots into unordered pairs of distinct highs (a singleton low is a new vertex adjacent to its two matched highs). The algorithm selects the first remaining positive degree, allocates its stubs among all later vertices with remaining slots, and recurses on residual degrees. This generates every loopless multigraph with those degrees, so repeated singleton neighbor pairs are allowed. Match the paired-low stubs in all perfect matchings with no pair inside a paired cubic edge. In the anomalous pair case its two reserved endpoints match each other; in the leaf case insert the reserved leaf. A single paired cubic edge is impossible without any other paired cubic edge. Repeated block normalization in step 2 loses no low matching, because all remaining matchings are enumerated on the chosen labels.
5. Check every resulting full graph: no old increasing six-path, and every nonedge creates one when both endpoint degrees are recomputed. The DFS enumerates exactly all simple increasing paths of six vertices, by induction on remaining length. Graph counts below may include isomorphic duplicates; no claim of unique-isomorphism enumeration is made. For a lower bound it suffices that every permissible graph is represented.

This is complete conditional on the universal catalogue, not a heuristic sample. In particular it makes no unnecessary assumption that all singleton lows touching anomalies must connect to cubics; that restriction was specific to the presence of a pure triangle and is **not** used here.

## 4. Which lower-defect cases need enumeration?

The previous complete eventual theorem gives sufficient onsets by residue
(12,37,38,27,16,41,18,43,32,9,34,35).
For n>=8 outside those onsets (and n<32), seek any defect p strictly below c[n mod12], except at n=15 seek p<5 since the new seed below realizes 5. We know p>=0 and p congruent -n modulo4. The p=0 equality characterization gives only n divisible by 12, already exact. All lower defects in a graph with a pure triangle are excluded by the previous slack theorems (the all-cubic pure plus K4 classification, slack-zero/one/two restrictions, and n_E7,p9 obstruction). Thus only graphs without pure triangles need enumeration. For each positive congruent p below target, use the three (L,B_a) options and retain only integer nonnegative ell. Exactly the following 40 cases occur, grouped by n (tuples are p,L,B_a,ell):

```
8:  (4,0,0,1) (4,0,2,2) (4,1,0,3)
10: (2,0,2,0) (2,1,0,1) (6,0,0,2) (6,0,2,3) (6,1,0,4)
11: (1,1,0,0) (5,0,0,1) (5,0,2,2) (5,1,0,3)
13: (3,0,2,0) (3,1,0,1) (7,0,0,2) (7,0,2,3) (7,1,0,4)
14: (2,1,0,0) (6,0,0,1) (6,0,2,2) (6,1,0,3)
17: (3,1,0,0) (7,0,0,1) (7,0,2,2) (7,1,0,3)
19: (5,0,2,0) (5,1,0,1) (9,0,0,2) (9,0,2,3) (9,1,0,4)
20: (4,1,0,0)
22: (6,0,2,0) (6,1,0,1)
23: (5,1,0,0)
25: (7,0,2,0) (7,1,0,1)
26: (6,1,0,0)
29: (7,1,0,0)
31: (9,0,2,0) (9,1,0,1)
```

At n=15 the only smaller congruent p is 1, for which even the leaf bound n<=3p+8 fails. Other orders below onsets and all candidate defects not in the table are excluded by the exact slack identity, p>=0 or equality rigidity. The independent Lean finite-list computation verifies the count 40.

Actual replay of all 40 cases (Python standard library, no external graph dataset) gives:

| stage | count |
|---|---:|
| anomaly graph / degree / cubic block multiset templates | 1017 |
| complete root attachment patterns | 36814 |
| old-six-free and all high-high insertions pass | 1251 |
| full low-matched graphs tested | 28256 |
| saturated counterexamples | 0 |

For transparency the dominant case (n=19,p=9,L=B_a=0,ell=2) accounts for 649 templates, 33707 attachment patterns, 1120 passing the high-high screen and 27488 full graphs. The script prints all per-case counts and checks zero saturated candidates. Its full run on the local runtime took about 12 seconds.

## 5. Finite upper seeds and all-order assembly

For n=13 the new literal graph Q13 has 19 edges; for n=15 Q15 has 20. Both use labels 0 through n-1.

```
Q13:
(0,2) (0,3) (0,5) (0,7) (1,4) (1,6) (1,8) (1,9)
(2,3) (2,10) (3,4) (4,11) (5,6) (5,12) (6,7) (7,11)
(8,9) (8,12) (9,10)

Q15:
(0,2) (0,3) (0,4) (0,8) (1,5) (1,6) (1,7) (1,8)
(2,3) (2,9) (3,10) (4,5) (4,11) (5,12) (6,7) (6,13)
(7,14) (9,11) (10,13) (12,14)
```

The exact checker verifies 59 and 85 nonedges, respectively, and no old six-path. Q15 contains a singleton low joining two anomalous maxima, which is why the pure-triangle-only promotion test would not apply; indeed Q15 cannot be padded with T12 (adding an edge from its low 8 to a pure-triangle high fails). We use it only at n=15. Q13 provides the required isolated upper at n=13; no padding from it is necessary because Q25 is already available in residue 1. The preceding complete eventual proof supplies all other upper seeds and arbitrary 12-vertex padding from their seed orders. The only seed-order gaps for n>=8 were n13 and n15; these two graphs fill them.

For n6 and n7 use the [complete labeled graph census](../sims/six_small_labeled_agent90.cpp). This enumerates both choices of every possible edge, exactly all 2^15=32768 graphs of order 6 and all 2^21=2097152 graphs of order 7. It tests original and every inserted nonedge with bitmask DFS and degree recomputation. Minimum edge counts are 14 and 13, with 15 and 1260 labeled extremizers respectively. It also reproduces zero saturated order-seven eleven-edge graphs used earlier. Completeness follows immediately from binary edge-subset recursion and the exact simple-path DFS.

Combining the lower census and upper seeds with the earlier analytic theorem proves the full all-order formula, including the three exceptional orders n=6,7,15.

## 6. Reproduction and limits

Run in the sims directory:
```
python six_finite_core_agent90.py
g++ -O3 -std=c++17 six_small_labeled_agent90.cpp -o /tmp/six-small90
/tmp/six-small90
```
The Python script imports only the frozen exact DFS/checker from six_bowtie90.py and the standard library. The C++ code is self-contained. [Lean generalized slack, parity, special no-pair arithmetic, 40-case count and Q13/Q15 data](../formal/SixFinite90.lean) gives six strict declarations, standard axioms only. This is not a full kernel certification of the template enumeration or the unbounded graph classification; those parts are explicitly analytic and exact executable, respectively. All graph proofs and the finite-template completeness argument require independent review before promotion to independently verified. External novelty scoped to exact h(n,6) remains to be cleared. No claim to solve original Problems 4 or 8 for all k, and no additional original count.
