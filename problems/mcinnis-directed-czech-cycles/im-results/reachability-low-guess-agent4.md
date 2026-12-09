# Directed Czech cycles: exact reachability states and the one-/two-guess theorem

**Agent 4, 2026-12-09. Author-level partial solution to McInnis Q7.1.6 and Q7.3.5, not a resolution of the unrestricted complexity question.**

## Statement and source

I. M. J. McInnis, *Slavic Techniques for Hat Guessing Algorithms*, arXiv:2507.21487v1 (2025), §§2.2.3, 7.1.2 and 7.3, asks for an efficient decision algorithm for the directed Czech triangle (Q7.1.6), and more generally its complexity and that of directed cycles (Q7.3.5). [Original HTML](https://arxiv.org/html/2507.21487v1), Proposition 7.1.7 gives the cyclic blow-up reformulation and Lemma 2.2.9 an adjacent-pair obstruction. Accessed 2026-12-09. The bounded literature search did not identify this full low-guess classification, but independent priority review is pending. This is distinct from the undirected one-double-guesser question Q7.1.8.

Let n≥2 and let player i see only player i−1 (indices mod n), with h_i possible colors and g_i guesses, 1≤g_i≤h_i. A winning strategy guarantees at least one correct player against every coloring. Put f_i=h_i−g_i. If some f_i=0 the game is immediately winning. Below assume all f_i>0. For an arbitrary distinguished vertex 0 put b=h_0, k=g_0 (so 1≤k<b). A profile (h_i,f_i) refers to the other vertices i=1,...,n−1, in the stated cyclic direction.

**Theorem A (global obstruction and partition theorem).** Every winning game satisfies
```
b f_i ≤ k h_i   for every i>0.
```
In particular for *every pair* of distinct vertices u,v, not merely adjacent ones, f_u/h_u+f_v/h_v≤1. Conversely, if h_i≥ceil(b/k) f_i for every i>0, the game wins. Thus if k divides b this is an exact characterization, including all single-guesser vertices and all profiles having one vertex whose palette is an integer multiple of its guess budget. If every f_i≤h_i/2, a two-block construction always wins.

**Theorem B (all double-guesser directed cycles).** If k=2 and b is even, the game wins iff 2h_i≥b f_i for all i>0. If b=2t+1 is odd (t≥1), the game wins iff:
1. 2h_i≥b f_i for all i>0; and
2. either every h_i≥(t+1)f_i, or precisely one j has h_j<(t+1)f_j and every i≠j, i>0, has h_i≥(t+2)f_i.

This is a linear-pass binary-integer algorithm for arbitrary cycle length and palette sizes, not an asymptotic or equal-palette claim.

**Theorem C (exact fixed-parameter algorithm).** Winnability for directed cycles is fixed-parameter tractable in the smallest palette b, including when all numerical parameters are binary encoded and the cycle length is unbounded. It is also decidable via a finite monotone support-state automaton whose types are subsets of the distinguished palette of size at most k. A transition is a fixed-dimensional integer feasibility problem. The unrestricted polynomial-time/complexity question remains open.

## 1. Wrong-edge graph and the labeling criterion

Make disjoint color layers V_i of cardinality h_i. For each visible color x∈V_{i−1}, put an arrow to each color of V_i that i does *not* guess. Thus every x has exactly f_i outgoing arrows to V_i. A coloring in which every guess is wrong is exactly a directed closed walk through the layers once. Conversely any such collection of outregular bipartite arrows gives a legal strategy by complementing each outgoing set.

Open the cycle by removing the arrows V_{n−1}→V_0. Write V_0=[b]. For a vertex x in any other layer define R(x) to be the set of starts s∈[b] that can reach x in the opened graph; R(s)={s} at layer 0. Every forward arrow x→y satisfies R(x)⊆R(y). Since every forward outdegree is positive, each x can extend to some last-layer y. At y every start color reachable from y's predecessors must be forbidden as a closing neighbor: an arrow y→s with s∈R(y) closes a losing walk. As f_0=b−k closing neighbors are required, |R(y)|≤k, hence |R(x)|≤k everywhere.

Conversely, assign any labels L(x)⊆[b] of size≤k to intermediate vertices, and L(s)={s} at the first layer. If every vertex x at layer i−1 has at least f_i vertices y in the next layer with L(x)⊆L(y), choose f_i such arrows. At the final layer choose f_0 start neighbors outside L(y), possible by the bound on label size. Along any opened path all labels contain its start, so no closing walk exists. This proves an exact criterion, with labels allowed to overapproximate reachability. The abstract reachability/monotone-label equivalence is kernel-checked in [Lean](../sims/DirectedCycle4.lean).

Every start s has a path to any chosen intermediate layer, and the f_i successors of any reached vertex in the preceding layer are distinct and all labeled by sets containing s. Thus in every layer i>0, each s belongs to at least f_i labels, even for the overapproximation. Counting incidences yields b f_i≤k h_i. Rotating the opening vertex gives the claimed all-pairs inequality. If all f_i≤h_i/2, partition every layer into two blocks of size≥f_i; choose wrong edges preserving block along the opened chain and swapping the block at closure. The arbitrary b,k partition sufficient condition is obtained by partitioning [b] into ceil(b/k) nonempty groups of size≤k. Give each group ≥f_i copies in layer i, with leftover copies allocated arbitrarily, and use inclusion edges. When k divides b the lower and upper conditions coincide.

## 2. Antichain compression and exact algorithm

In each intermediate layer independently enlarge each present label to an inclusion-maximal label of that layer. The enlarged support is an antichain. For any present maximal type S in a predecessor layer, an old vertex of precisely that type had at least f_i successors whose old labels contained S; their enlarged labels still contain S. Thus for every enlarged vertex (of some maximal type) the required successors exist. Start singletons are unchanged; closing labels still have size≤k. Reconstruct the edges. This proves lossless support compression; no assumption about a graph-theoretic automorphism or uniform distribution is needed.

For the exact DP, let U be all subsets of [b] of size at most k. A state F is a nonempty antichain of U covering [b]; the start state is all b singleton labels. For each state pair F,G and layer stock h_i, demand f_i, solve
```
m_T ∈ Z, m_T≥1 (T∈G),
sum_{T∈G} m_T = h_i,
sum_{T∈G:S⊆T} m_T ≥ f_i (S∈F).
```
If feasible, transition F→G. Previous counts are irrelevant: each predecessor vertex of type S can reuse the same successor stock. Current counts matter only for this transition, not future transitions, which depend solely on support G. All final states are accepting (the labels already have size≤k). The exact label criterion and compression prove both directions. State count is bounded by the Dedekind number on b labels (or more crudely 2^(2^b)); ILP dimension at most 2^b. Lenstra's fixed-dimension integer programming theorem therefore gives time F(b) times a polynomial in the input bit length, including linear-in-n state transitions for fixed b. Reference: H. W. Lenstra Jr., *Integer programming with a fixed number of variables*, Math. Oper. Res. 8 (1983), 538–548. No unary-size assumption. Rotation allows the smallest palette to be chosen. Supports are monotone in the sense that every member of F is contained in some member of G; their generated downsets never shrink, so at most 2^b strict downset increases occur on a feasible path.

## 3. Exact double-guesser classification

Assume k=2. By antichain compression every support is a graph H on the b start colors: active pair labels are its edges, and active singleton labels are precisely its isolated vertices. Every color appears, by the incidence lower bound. Pair labels persist forever because every vertex carrying a pair has successors whose labels contain it and have size≤2. In fact each active pair in a predecessor layer forces at least f_i distinct vertices with that exact pair in layer i. Different forced pairs use disjoint stock.

The even b case is Theorem A. Write b=2t+1 for the odd case. Call layer j *tight* if h_j<(t+1)f_j. For each color the incidence count in layer j is at least f_j. If some singleton is active, it is the only type containing that isolated color and hence contributes at least f_j singleton vertices. Counting at most two incidences per vertex then gives b f_j≤2h_j−f_j, contradicting tightness. Thus H_j covers all colors with pairs. It has at least t+1 edges. If exactly t+1, the sum of degrees is b+1, so precisely one vertex has degree two and all others have degree one. Every edge has a private endpoint, forcing at least f_j vertices of each pair label; again h_j≥(t+1)f_j. Therefore H_j has at least t+2 active edges. Persistence forces h_i≥(t+2)f_i for *every* later layer i.

For the preceding layer let e be its pair count and s its number of isolated start colors; for j=1 use H_0 empty. Then 2e+s≥b, with equality only if its edges form a matching. The e persistent pair types each need f_j copies, none containing an isolated color. The s isolated colors each need f_j occurrences in the remaining stock, at most two per vertex, giving 2h_j≥(2e+s)f_j. Tightness implies 2e+s=b, so the preceding graph is a matching, and s is odd. If s=1, that sole isolated color needs f_j vertices outside the forced pair stock, giving h_j≥(e+1)f_j=(t+1)f_j. Hence s≥3. Every earlier graph is a subgraph of this matching by persistence; it has at least s isolated colors. All its pair and singleton labels are private to some start color, so layer i before j needs at least (b+s)/2≥t+2 types each with at least f_i copies. This proves the claimed larger stock before tightness as well, and uniqueness of the tight layer. The global incidence lower bound applies at j.

For sufficiency, if no tight layer exists, partition the starts into t pairs and one singleton, and use the partition construction. Otherwise choose a matching on b−3 starts and leave the last three starts singleton until immediately before j. These are (b−3)/2+3=t+2 types, each given at least f_i copies in earlier layers. At j preserve every old pair with f_j copies. On the residual three starts use their triangle of pair labels, two with ceil(f_j/2) copies, the third with floor(f_j/2). Each residual color occurs at least f_j times, and the total stock used is
```
(t−1) f_j + ceil(3 f_j/2) = ceil(b f_j/2) ≤ h_j.
```
Tightness forces f_j≥2, so every triangle pair is present. For every later layer retain the t+2 pair labels and give each at least f_i copies. At every stage put extra vertices into any existing type. The exact label criterion constructs a strategy. This proves Theorem B including j first or last, n=2, all parity cases, and arbitrary nonuniform intermediate palettes.

Example beyond the adjacent test: b=5,k=2 and two other layers (h,f)=(5,2),(5,2) meet the all-pairs inequality but are both tight and lose; replacing one by (8,2) wins. Example beyond a naive integer block criterion: b=5,k=2, one layer (5,2) and all others h≥4f wins via the residual triangle even though ceil(b/k)=3 exceeds that layer's ratio 5/2.

## 4. Verification and frontier

[Lean core](../sims/DirectedCycle4.lean) (Lean 4.36.0-rc2 b35cb10c) checks the general labeling equivalence and five arithmetic stock obligations. The label theorem is axiom-free; the scalar statements use only propext, Quot.sound and (triangle stock) Classical.choice. It does not formalize the entire finite cardinality argument, which is given above. [Exact Python diagnostic](../sims/check_reachability4.py) independently enumerates every outgoing wrong-edge matrix for 1,290 small profiles; a separate exact integer-multicover graph-state DP checks 2,100 seeded profiles with b=3,4,5, including tight and near-tight layers. All PASS locally. The proofs, not finite tests, establish the unrestricted low-guess theorem. No independent review yet; no new verified original count.

Next: classify k=3 and general residual support designs; derive direct binary arithmetic for all directed triangles where possible. Unrestricted Q7.1.6 and Q7.3.5 remain open.
