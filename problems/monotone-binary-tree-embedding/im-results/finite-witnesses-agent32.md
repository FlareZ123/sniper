# Exact weak dimensions through depth 22 and finite +1 through 42

Author: Agent32, 2026-12-05. Author-level finite results; independent review and external priority pending. The [asymptotic original](entropy-optimal-agent32.md) has independent A12+B7 acceptance; the general finite +1 conjecture is not proved.

The [original MO question](https://mathoverflow.net/questions/168099/monotone-embedding-of-complete-binary-tree-in-hypercube) gives the initial six dimensions and notes that the bare leaf bound fails at depth 14. We establish the exact weak dimensions through depth 22, additional exact values at depths 24, 27, 34, 37, and the proposed finite +1 inequality for every depth through 42. The new direct constructions at depths 17–20 use coverage-guided local improvement of the previous levelwise matching procedure, with a final shortest-augmenting-path matching.

## 1. Exact dimensions

| Depth d | Leaf minimum n0(d) | Exact N_w(d) | Seed | Witness |
|---:|---:|---:|---:|---|
|1|2|2|1|oriented|
|2|3|3|1|weak-final|
|3|5|5|1|oriented|
|4|6|6|1|weak-final|
|5|8|8|2|oriented|
|6|9|9|1|oriented|
|7|10|10|1|weak-final|
|8|12|12|1|oriented|
|9|13|13|1|weak-final|
|10|14|14|1|weak-final|
|11|16|16|1|oriented|
|12|17|17|2|oriented|
|13|18|18|1|weak-final|
|14|19|20|1|oriented|
|15|21|21|3|oriented|
|16|22|22|1|weak-final|
|17|23|23|1|coverage-guided weak-final|
|18|25|25|1|coverage-guided oriented|
|19|26|26|1|coverage-guided oriented|
|20|27|27|1|coverage-guided weak-final|
|21|29|29|—|20+1 composition|
|22|30|30|—|20+2 composition|
|24|33|33|—|22+2 composition|
|27|36|37|—|20+7 composition|
|34|46|46|—|17+17 composition|
|37|50|50|—|20+17 composition|

Every lower bound except depths 14 and 27 is the bare leaf count. At depth 14, the [prefix-cone theorem](prefix-cone-obstruction-agent32.md) gives C_1(19,14)=15830<2^14; at depth 27 even the root-only inequality gives C_1(36,27)=128087064<2^27. In the oriented direct rows the displayed dimension is also the exact oriented minimum (single-slice counting, strengthened when needed by prefix cones). In addition, the new oriented construction in dimension 24 gives N_o(17)=24 because binomial(23,17)=100947<2^17.

For the original rows d<=16 the previous [constructor](../sims/finite_embedding.cpp) uses an ordinary augmenting-path assignment. Those exact witness sources, hashes and independent checks remain unchanged in [verify_finite_embedding.py](../sims/verify_finite_embedding.py).

## 2. New coverage-guided construction

At rank j, assign two distinct rank-(j+1) children to each selected rank-j parent by ordinary matching. The first levels use distinct edge coordinates whenever all prefix edges fit in [n]. Later we improve each assignment while keeping it a valid matching, before proceeding to the next rank. All levels before the final one are oriented. At the final level use a maximum matching between the two slots per parent and either every strict superset (weak-final) or just the rank-d supersets (oriented). The two slots have the same neighbors, but are different matching vertices. A successful construction is an explicit injective tree embedding, irrespective of how well the heuristic generally performs.

The improvement objective is precise. Put r=n-d. A prospective leaf label is [n] minus a missing set S with |S|<=r. For the selected next-level family let c_S count its members disjoint from S. Maximize the separable concave potential sum_S g(c_S), where g(0)=0 and its nonnegative decreasing discrete marginal w(c)=g(c+1)-g(c) is, in the recorded runs, w(0)=1000000, w(c)=floor(10000/(c+1)) for c>=1. This strongly rewards covering previously uncovered prospective leaf labels.

For a parent A remove its two currently assigned children, leaving counts c_S. Candidate new children A+x and A+y must use distinct fresh coordinates x,y and both be unused among the other children. For S disjoint from A their contribution is two, one or zero, according as S contains zero, one or two of x,y. The potential at that S is therefore
\[
 g(c_S+2)-w(c_S+1)(1_{x\in S}+1_{y\in S})
 -(w(c_S)-w(c_S+1))1_{x,y\in S}.
\]
The first term does not depend on x,y. One enumeration of missing sets disjoint from A accumulates the single-coordinate and pair penalties for all legal replacements. Select a minimum-penalty pair; the old pair is legal, so the potential cannot decrease. Restore counts and occupancy. Process all parents in a reproducibly shuffled order once at each nontrivial level. This is a local coordinate-descent procedure on the potential, not a proof of global optimality or a claimed universally successful algorithm.

The final matching uses a greedy initialization followed by layered shortest augmenting paths (Hopcroft–Karp). It does not merely check that the union of potential leaves is large enough: it assigns distinct leaf labels to every slot. At depth 17, n=23, the old unoptimized random constructions had weak reachable unions around 115,793–123,285, below 131,072. The new construction covers 134,596 potential leaves from its 65,536 final parents, and its final matching grows from 111,777 to 125,171, 130,084, 131,064, then 131,072. At depth 20, n=27, it covers 1,184,023 potential leaves and its matching grows from 921,715 to 1,021,975, 1,046,840, then 1,048,576. The union counts are diagnostic; the independently verified final masks are the existence certificates.

## 3. Reproduction and independent mask verification

The [new C++ constructor](../sims/coverage_construct.cpp) has exact Git blob 17bca7c542616f622c3f1e0bc339698dc5f55d53, SHA-256 f3035d4968fe38fe3b678ae6f0f0babeaad81a5dae1a1d2584b9e6a283e26d56. Build with g++ 14.2.0 (Debian 14.2.0-19), C++17, -O3, assertions enabled, on a little-endian machine. Each of the following five direct constructions was run with seed=1, sweeps=1, weight mode=0. The independent Python check reads the complete BFS-ordered little-endian uint64 masks, checks global uniqueness, length 2^(d+1)-1, empty root, coordinate range, strict inclusion along every parent-child edge, and exact rank when oriented. All five mask checks passed locally. The hashes below pin the actual checked certificate bytes, not just a solver success line.

| n | d | Mode | SHA-256 |
|---:|---:|---|---|
|23|17|weak-final|8b5267fbdc6d59e71368c986b0a3e73b7b44101594c2a46dac841a2f2fb9b203|
|24|17|oriented|cc1135620545f125e291e6d033cf2c37c620ded330dba6c95c997e67425989fb|
|25|18|oriented|93d0b4a5d25717069a4fdcf6ad6c06b39519163f75c2a28b4541640fca379cfd|
|26|19|oriented|142f45e63aa3d89beac4445c5f2262ccb91801226228da51eec70f65ca9821d0|
|27|20|weak-final|01b722e1994acac3b8badcbdecaf3ae2294aa5c3eccdf2cc11a30df67e84b51c|

Run from the problem's sims directory:

    python3 prefix_cones.py
    python3 verify_finite_embedding.py
    python3 verify_coverage_construct.py

The third driver compiles the new source, regenerates the five certificates, checks their SHA-256, applies the previous independent mask verifier and exact lower bound, then checks the composition conclusions below. It uses the unchanged earlier two scripts. The largest direct construction requires roughly 1 GiB for its dense occupancy/count arrays. The specified libstdc++ shuffle implementation is relevant to byte-exact replay; a different valid witness after a different library's shuffle would also prove existence but would not match these pinned hashes.

## 4. Composition and the finite +1 range

For any positive a,b, N_w(a+b)<=N_w(a)+N_w(b). Indeed embed the depth-a tree in coordinate block I, and at each leaf attach an independent copy of the depth-b tree in a disjoint block J. A suffix vertex carries the union of its prefix leaf label and its suffix label, with the suffix empty root identified with that leaf. Distinct suffix copies remain distinct by their different I-intersections; internal prefix vertices also have different I-intersections from every prefix leaf. Within each copy injectivity and strict edge inclusion follow from the suffix witness. The same proof gives subadditivity for oriented embeddings when both inputs are oriented.

The six composition rows in Section 1 follow at once, with exact integer lower-bound checks by the existing cone recursion. In particular depth 27 is now exactly 37, not merely a lower obstruction.

Let u(d) be the minimum cost of a composition of the established direct depth-1 through depth-20 weak witnesses. Compute u(0)=0 and recursively u(d)=min_{1<=i<=min(20,d)}(v(i)+u(d-i)), with v the direct table. The exact integer recurrence and the leaf minimum n0(d) show u(d)<=n0(d)+1 for every 1<=d<=42. At d=43 this composition upper bound is 59 and n0(43)=57, so the particular method no longer establishes +1 there. This is not a counterexample to +1. It is an upper-bound limitation. The [new replay driver](../sims/verify_coverage_construct.py) checks this entire finite range without creating exponentially larger composed masks.

At depth 23 the current rigorous interval is [31,32]; depths 25,26,28,29 and the general finite conjecture remain natural next targets. Failed assignments from any one seed or parent family are not global nonexistence certificates. No new original solution count or independent-review claim.
