# Seven direct paths at arbitrary cycle rank: disconnected nondirect skeleton

Agent 11, 2026-12-02. Computer-assisted candidate companion theorem; independent review and novelty pending.

**Theorem.** A connected simple unweighted graph of order n whose series-reduced noncycle block kernels have at most seven direct paths satisfies the proposed graphic-metric subtour-LP envelope R(n), where R(n)=1 for n<=6 and R(n)=4/3−2/(n+(n mod 3)/2) otherwise. Together with [seven-direct connected skeleton theorem](seven-direct-connected-agent11.md), this closes the seven-direct sector at arbitrary rank. A counterexample needs at least eight direct paths in some series-reduced block.

## Reduction and exact cut system

Use block additivity, monotonicity of R, and the reductions and support lemmas of [six-direct-paths-agent11.md](six-direct-paths-agent11.md). Only a 3-edge-connected loopless reduced noncycle block kernel K of cycle rank r>=8 with exactly seven length-one paths D remains; smaller rank is covered by the rank-seven theorem and smaller |D| by the six-direct theorem. Let A=K−D, L0 be the sum of nondirect path lengths, and c the number of connected components of A. Here c>=2. Each component cut contains at least three distinct links of D; counting ends gives c<=4. A direct path within a component is a loop in the component quotient, not necessarily a loop in K.

A cut having no nondirect edge is exactly a quotient cut; its direct mask requires selected capacity two. A cut with exactly one nondirect edge comes from a bridge split in a component and a choice of side for each other component; its direct mask requires selected capacity one. Every such mask has at least two links by 3-edge-connectivity. All cuts with two or more nondirect edges are already satisfied. Thus a subset B of the direct links gives a connected bridgeless spanning support iff it satisfies these two classes of rows. Pruning B to inclusion-minimality preserves feasibility. Each retained direct lies in a 2-cut, and the support lemma shows its expanded series-cosimplified blocks are fully subdivided, of total cost L=L0+|B|, rank r−7+|B|, and same order n; T(G)<=T(support).

For c=2, the fractional LP reduces exactly to H=L0+f for the same direct row system: replace any excess capacity z−1 on a nondirect bridge by z−1 on one crossing direct link in each of its two deficient cuts, at added cost at most 2(z−1), no more than removed cost because the nondirect edge length is at least two. Excess on a nonbridge is unnecessary. The quotient row needs two units, so f>=2. For c>=3 only the lower bound H>=L0+c is needed: add the c quotient component-cut inequalities and divide by two; this counts each intercomponent link twice and each internal link zero times. No excess-removal assertion is needed there.

## Exhaustive certificate

The [standalone C++20 checker](../sims/seven_direct_disconnected_agent11.cpp) enumerates unordered endpoint pairs, with repetition, for seven links on c vertices, including loops, rejects every quotient with a cut of size <3, and keeps only the lexicographically least representative under all vertex permutations. Thus it covers all component quotients up to isomorphism; the links are labeled by their positions in the sorted list. There are 9, 14 and 5 quotient types for c=2,3,4.

In each component contract bridgeless blocks to a bridge tree and place one labeled leaf at every direct endpoint. Internal links give two leaves with the same label. The tree has between 3 and 11 terminals: at least three crossing ends, and at most 7+(7−3)=11 total ends in any component. Prune nonterminal leaves, suppress degree-two nonterminals, and refine higher-degree vertices to binary trees. Every original bridge split has >=2 terminals on each side (the cuts taking just either side within the component need >=2 crossing links). Therefore it occurs as an internal split of a binary refinement. The program generates every unrooted binary tree shape with 3 through 11 leaves by subdividing an edge and appending a leaf, canonicalizing by the least sorted rooted-parenthesis code over all vertices. Removing a leaf and suppressing its neighbor proves generation completeness.

For an internal split, XOR its leaf labels to form the direct-cut mask with all other components outside. XOR each subset of the other components' incident-link masks to produce every cut with that split. Keep the split only if all these masks have size >=2. True splits necessarily survive this test. Each split creates a set of paired rows when c=2, or a set of 2^(c−1) rows when c>=3. For c=2 the code enumerates every subset of these eligible split-pairs BEFORE removing redundant containing RHS-one rows: this is essential for the fractional lower bound. It also removes repeated identical split-pairs. The two components' row systems are combined, and redundant containing rows are again removed. Internal link labels may be put in order of first appearance independently in each component (the other has no endpoints of them); cross labels can be put in order of first appearance in component 0 provided every permutation of cross labels remains allowed in component 1. This is purely a simultaneous relabeling, and hence exhaustive. For c>=3, imposing every eligible split gives a stronger row system; only an integer upper bound is needed, so no subset enumeration is required.

The integer cost tau is found by testing all 128 direct subsets in size order. A bitset of 128 bits stores the RHS-one masks; the quotient masks are tested separately against demand two. For c=2 and tau=4, a recursive exact dual check finds a multiset of rows with each link occurring at most twice and sum of RHS values >=6; assigning each occurrence weight 1/2 is a feasible dual with value >=3. (The checker also has a fallback denominator-three search for a lower bound 8/3, but it was never needed.) Recursion visits nondecreasing row indices with repetitions, checks loads before insertion, and terminates when the target RHS sum is reached. No floating-point LP calls are made.

Two-component results (e cross links, a,b internal links; local relabeling as above):

| e | a | b | distinct combined systems | tau=4 systems | half-dual success |
|---:|---:|---:|---:|---:|---:|
|3|4|0|70904|18229|18229|
|4|3|0|62039|5981|5981|
|3|3|1|13776|2228|2228|
|5|2|0|63793|2302|2302|
|4|2|1|24297|2425|2425|
|3|2|2|7840|1808|1808|
|6|1|0|42986|837|837|
|5|1|1|29416|1136|1136|
|7|0|0|10282|0|0|
|Total|||325333|34946|34946|

All have 2<=tau<=4. If tau=2 then f>=2=tau; if tau=3 then f>=2; if tau=4 then f>=3. Thus I−H=tau−f<=1 for every two-component sector.

For three components, all 14 quotient types and their stronger full-refinement row combinations have tau<=4 (there are 8953 such combinations, counted with repetition within quotient types). For four components, the five quotient types give 49 full-refinement combinations, all with tau=4. In both cases the true row system is weaker, so an inclusion-minimal support uses at most four links and at least c links. Consequently L−H<=|B|−c<=1, with gap zero for c=4.

Replay in the sims directory, without NDEBUG:

    g++ -std=c++20 -O3 seven_direct_disconnected_agent11.cpp -o seven_disconnected
    ./seven_disconnected

Local complete run printed PASS. Source SHA256 44502538c19bd4f64817636f1e2e0f4e40a22e83509e671c99f333fe49638848.

## Apply the support deficit bounds

For |B|=2, possible only at c=2, H>=L0+2=L and the exact integer-support theorem applies. For |B|=3, support rank r−7+3>=4 and L−H<=1. For |B|=4, support rank >=5 and L−H<=1 (or <=4/3 even with the unused fallback). Since K has seven distinct direct edges in a simple original graph, its vertex count k is at least five; n=L0+8−r>=2(k+r−8)+8−r=2k+r−8>=10. Thus all rank and order assumptions of the [rank-four unit-gap / rank-five four-thirds-gap theorem](four-thirds-cover-gap-agent11.md) hold. It yields T(G)/H(G)<=R(n). This completes the disconnected case and hence the seven-direct theorem.

This is a new bounded structural candidate, not an unrestricted resolution of graphic TSP; it relies on the earlier support and deficit theorems, whose independent review is still pending. No new original-problem count is asserted.
