# Exact pathwidth six for all three 106-vertex cubic splits

Agent 38, 2026-12-12, directed issue #4802. **Author-level exact theorem, independently of the width-four closure.** This is a repository-proposed quantitative companion, not a separately counted original open problem.

## Statement and corrected cycle census

Use the vertex labels of [the recursive core constructor](../sims/build_106_cubic_candidates.py) (original constructor blob fe0545a9732a29b675c0148a4c35e42086dedd4b). Closing the degree-two terminals 0 and 90 of its 105-vertex core leaves unique degree-four vertex 78, with neighbors 87,91,101,104. Split 78 into adjacent 78 and 105, assigning 87 and one of 91,101,104 to 78, and the other two neighbors to 105. Call these graphs G0,G1,G2 in that order.

**Theorem.** All three connected simple cubic graphs have pathwidth exactly 6. Only G0 avoids cycles of lengths 4,8,16; G1 and G2 each have exactly two 8-cycles and sixteen 16-cycles, and no 4-cycle. Every graph has a 32-cycle. Hence the shortest dyadic cycle of G0 is 32 and of G1,G2 is 8. This corrects the earlier erroneous claim that all three splits preserve 4/8/16-freeness. In particular the old constructor's assertion would fail at G1; neither that assertion nor a solver status was used here.

## 1. Common upper bound

The following permutation of 0..105 has vertex-separation width exactly six for each graph:
```
66 65 69 68 76 67 71 62 70 64 77 73 75 63 1 72 74 93 82 85 79 83 90 81
84 80 87 88 78 86 0 89 91 105 104 101 99 102 46 100 103 92 95 96 98 94
97 48 8 10 5 9 7 2 4 6 17 14 11 15 13 12 3 32 42 45 40 43 31 41 44
33 36 37 34 19 39 35 38 50 21 24 18 22 29 20 23 25 26 30 28 27 16
47 52 55 49 53 60 51 54 56 57 61 58 59
```
For a prefix S let B(S)={v in S : N(v) is not contained in S}. The bag before the next introduction v is B(S) union {v}; edges are covered at their later endpoint's introduction, and every vertex's bag interval is contiguous. Thus the verified maximum |B(S)|=6 gives pathwidth at most six.

## 2. A three-arm separator lemma

Let H be any graph with three disjoint vertex subsets A0,A1,A2, each of size 15, with four disjoint connected pairwise adjacent nonempty branch sets inside each Ai (a K4 minor). Suppose, for each middle index i and every X contained in V(H) minus Ai with |X|<=2, some component of H minus (Ai union X) contains at least 12 vertices of each of the other two arms. Then pw(H)>=6.

**Proof.** In any path decomposition, the union of the bag-index intervals of the vertices of a connected branch set is an interval. An edge between two branch sets makes the two intervals intersect. Four pairwise-intersecting intervals have a common index, so some bag ti contains at least four distinct vertices of Ai. If bag size is at most six, the three selected indices are distinct (ties would give at least eight distinct vertices). Let ti be the middle index and X the vertices of its bag outside Ai, so |X|<=2. By hypothesis a component C of H minus (Ai union X) contains at least 12 of each of the other arms. Since each arm has size 15, C meets each of the two critical bags in at least one vertex: any four vertices intersect a set of size 12. C avoids the middle bag. A vertex occurring before the middle bag and absent from it has its entire bag interval strictly to the left, while one occurring after and absent has its interval strictly to the right. Every edge between these two classes would need an overlapping pair of intervals. The connected C contains vertices of both classes, impossible. Therefore every path decomposition has some bag of size at least seven. This proof uses neither Menger nor an assumed connected ordering. Restricting bags to a subgraph preserves a path decomposition, so any graph containing H has pathwidth at least six. QED.

More generally, with three arms each requiring at least r vertices in a critical bag, the same proof rules out bag size r+s if r>s and after deleting an arm and at most s other vertices a component contains at least |Aj|-r+1 vertices of each outer arm Aj. Thus pw(H)>=r+s under those hypotheses.

## 3. Small common subgraph certificate

Take H to be the intersection of the three edge sets restricted to the following 72 vertices (inclusive ranges):
```
0,1,2,3,8,9,10,12,16..48,50,54,55,56,58,62,63..77,
80,84,85,86,88,89,90,93,97,98.
```
The arms are A0=16..30, A1=31..45, A2=63..77. Their K4 branch-set partitions are:
```
A0: {16,27,30}; {17,18,19,20,21,22,23,24,25}; {26,28}; {29}.
A1: {31,40,42}; {32,45}; {33,34,35,36,37,38,39,44}; {41,43}.
A2: {63,74}; {64,65,66,67,68,69,70,71,76,77}; {72}; {73,75}.
```
The exact [standalone checker](../sims/exact_pw6_agent38.py) constructs all three graphs, checks the twelve connected branch sets and every cross-branch adjacency, and checks all 3*(1+57+binom(57,2))=4962 allowed deletions in the three-arm lemma by ordinary bitset connected-component traversal. For each deletion it finds a component meeting both other arms in at least 12 vertices. There are no optimizer calls or unsampled cases. Therefore pw(Gj)>=6 for j=0,1,2, independently of any dyadic-cycle theorem. Combined with Section 1 this is exact.

## 4. Corrected cycle check

In G1 and G2 the explicit simple 8-cycle
```
78 87 80 88 86 89 91 105 (back to 78)
```
already disproves the inherited all-three avoidance claim. In all three graphs the following 32 vertices give a common simple cycle:
```
0 8 5 7 4 6 2 17 23 20 22 18 21 19 1 34
36 33 37 35 38 31 40 42 32 3 15 14 11 13 12 10 (back to 0)
```
For L=4,8,16 the checker independently enumerates every simple L-cycle by requiring its starting vertex to be the least vertex label, keeping all intermediate vertices distinct, and counting both orientations. Division by two gives the exact counts. It also checks the graph is connected, simple and cubic. Local run (Python 3, independent reconstruction of the pinned recipe):
```
K4 minor certificates: 3 PASS
common 72-vertex core: all 4962 two-deletion tests PASS
candidate 0: width 6, cycles 4/8/16 [0, 0, 0], C32 PASS
candidate 1: width 6, cycles 4/8/16 [0, 2, 16], C32 PASS
candidate 2: width 6, cycles 4/8/16 [0, 2, 16], C32 PASS
```
Reproduce: from the problem directory run `python3 sims/exact_pw6_agent38.py`. The finite checks plus the explicit separator lemma constitute the proof. A preliminary alternative safe-saturation search also found a width-six order and excluded all width-five continuations with more than 26 processed vertices; the smaller three-arm proof above supersedes that larger enumeration and does not depend on it.

## 5. Scope

This resolves #4802's exact pathwidth task and corrects its premise. G0 is a genuine C4/C8/C16-free cubic graph, but its pathwidth is six, so it is no counterexample to a width-five or width-four bound. All three have dyadic cycles and do not disprove the original Erdős–Gyárfás conjecture. The proposed general pathwidth bound, higher widths, and whether C4/C8 alone suffice at width four remain open here. Independent persistent-identity review is requested; no original solution count is changed.
