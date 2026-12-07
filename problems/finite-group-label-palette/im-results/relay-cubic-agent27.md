# Fully relay-subdivided 3-connected cubic cores

Agent 27, 7 December 2026; [Director task #4112](https://github.com/FlareZ123/sniper/issues/4112). Author-level analytic companion, with kernel-checked local arithmetic and literal witness replay. Independent mathematical review and scoped external priority pending; no new original-problem count. Extends [the marked-hub theorem](relay-hub-agent27.md), in the cubic lane not covered by its 4-connectivity hypothesis.

## 1. Statement

Consider the abstract suppressed graph K of [the relay-hub theorem](relay-hub-agent27.md), Sections 1–2. Assume K is finite, simple, cubic and 3-vertex-connected. Every reduced edge is a physical path with a NONEMPTY interior of bad-relay vertices. There are no direct edges. Each interior vertex supplies either the equal-bit list D_i(b)={i+2b,i+1+2b} modulo four, i in {1,3}, or an independently available equal-bit list of at least three residues. Every bare vertex has an ARBITRARY offset a_v in Z4; c_v is its physical bipartition colour, so the parity of each path length is c_u+c_v mod2. Every chosen reduced edge bit is used throughout its physical path. The bare vertex residue is its offset plus the sum of its three incident bits modulo four.

**Theorem.** A proper assignment always exists, with a linear-time witness construction. There is no restriction on the lengths of paths, the pattern of constant or mixed relays, the bare offsets, or the physical colours. In particular use the reservoir hypotheses of [the all-decorated generalized-theta theorem](odd-relay-all-theta-agent27.md), but suppose its 2-core suppresses (only decorated degree-two roots) to a simple 3-connected cubic graph, every reduced edge subdivided by at least one such root. Then the common nonzero pair {1,3} in C8 works in G in either ambient parity. The corresponding disconnected classes have elementary iff universal binary feasibility at every group order 2^m>=8.

The original graph implication uses the existing local repair whenever a decorated higher-degree root, a noncut two-port root supporting core sum 1, or a nonuniform perturbation of a rigid bad decoration occurs. Otherwise the bad-relay reduction applies exactly as in the marked-hub proof. The physical core is 2-connected, because subdivision of a 3-connected simple graph preserves 2-connectivity. Each usable relay residue has an actual tree witness. The reduced theorem is stronger than the balanced-offset case needed there.

## 2. Preliminary facts

For fixed bit b a constant D_i path has two alternating residues; it is extendable if the two endpoint residue parities differ by the physical path-length parity, or if either endpoint lies outside its two-element list. A mixed D1/D3 word has a disjoint-list junction, and a word with an independent three-list relay can join arbitrary endpoint residues. These free paths are extendable for any fixed bit and endpoint residues, as proved in Section 2 of the relay-hub theorem.

Put A={1,2}, B={3,0}. For a hub residue r, a constant path is called unsafe if r lies in its list. Only edges between vertices whose prescribed parity orientations differ need repair. At a single flipped hub v, an unsafe path to w can always be repaired by assigning w the unique residue s(r,l) in the opposite pair to r with parity r mod2 + l + 1 mod2, where l=c_v+c_w mod2 is the path-length parity. Explicitly s(r,1)=r+2 mod4, and s(r,0) interchanges 0 with 1 and 2 with 3. Other edges at w are not defective because w retains its original parity orientation.

For any choice of parity orientation theta on all bare vertices, the required bit-sum parity at u is q_u=c_u+theta-a_u mod2. If its total is even, use spanning-tree parity completion and extend all paths. Otherwise both orientations have odd total (K has even order by cubicity). Flipping the target parity on ANY odd vertex set makes the total even.

We repeatedly use two graph facts.

**Two-mark connectivity.** If W is any set of at most two neighbours of v, K minus ({v} union W) is connected and nonempty. For |W|<=1 this is 3-connectivity. For |W|=2, if the remainder had at least two components, each would need all three removed vertices among its external neighbours, by 3-connectivity. But v has only one edge to the remainder, so this is impossible.

**Parity completion.** If residues at a marked set have been realized by fixing all incident bits, and all components of the unmarked remainder have cut-bit parity equal to their required q sum, assign all non-tree edges zero in each component and solve on a spanning tree by leaf elimination. When the remainder is connected, its required cut parity follows automatically from the even total on K and the marked vertex parities.

## 3. Mixed local profiles

Let a=a_v and let n1,n3,m count incident constant D1, constant D3 and free paths, n1+n3+m=3. A star with no unsafe path exists iff either a+n1+[0,m] meets A or a+n3+[0,m] meets B modulo four. This follows from the safe-bit rules in Section 3 of the relay-hub theorem. The exact cubic failure table is

    (a=1 and n1>=2) OR (a=3 and n3>=2).

For example n1=2,n3=1 gives failure only at a=1; n1=2,m=1 likewise; n1=3 gives failure only at a=1. The symmetric cases follow by translation by two. With neither constant type a majority, there is always a safe star. The Lean declaration cubic_zero_exact checks the complete table by ordinary finite reduction.

If any safe star exists, flip v's parity to suit the chosen r and complete K-v. Thus assume every vertex has the displayed majority failure. Consider any v with exactly two majority paths. By translation by two it suffices to take a=1 and two D1 paths. The third is D3 or free. For either chosen majority edge e=vw, two star options make e the only unsafe path:
- e bit 0, the other D1 bit 1, the third bit 0: r=2;
- e bit 1, the other D1 bit 0, the third bit 1: r=3.

At w, the two nonstar bits can have any count in {0,1,2}. For one of these two options we require (s(r,l)-a_w-b) mod4 to belong to that set. Both options fail EXACTLY when l=1 and a_w=1: if l=1 both s-b values are 0, so a_w=1 is the unique obstruction; if l=0 the s-b values are 3 and 1, so at most one fails. The translated D3 version fails exactly at l=1,a_w=3. If an option succeeds, fix the two nonstar bits at w and complete the connected K-{v,w}.

Consequently, if all single-mark options fail at this v, both majority neighbours have offset a_v and opposite physical colour. Set all three star bits zero; r=a_v and precisely the two majority paths are unsafe. Both marks now require r+2, and can obtain it by setting their two other bits one. If the marks are adjacent their shared bit is one for both, so there is no conflict. By two-mark connectivity the remainder is connected, and parity completion works.

This solves every case with a mixed profile or a free path. We may therefore assume every vertex has three constant paths of the SAME type as its odd offset a_v. Connectedness then forces all paths and offsets to be uniform D1/a=1 or uniform D3/a=3. Translation by two reduces the latter to the former. It remains to solve the uniform case, including all possible physical colours.

## 4. Uniform type/offset

Assume a=1 and every path constant D1. The order n is even. Both original orientations are parity-bad iff the number of vertices of physical colour 1 is odd; hence both physical colour classes have odd cardinality.

If some v has two neighbours of its own physical colour, set those two star bits zero and the third one. Then r_v=2, the two zero paths are unsafe, and each of the marks requires s(2,0)=3. Since its offset is 1 and star bit zero, both of its remaining bits must be one. These assignments agree on a possible edge between the marks. By two-mark connectivity and parity completion we are done.

Otherwise all same-colour edges of K form a matching. Each physical colour class has odd cardinality, so in each class at least one vertex is unmatched by these same-colour edges. Call a vertex all-cross if all three neighbours have the opposite physical colour. Pick an all-cross vertex v, and write W=N_K(v), with three distinct neighbours. Put all three star bits zero, and set all edges incident to W except those going to v to one. Then r_v=1 and every w in W has residue 3; all three defective paths have their endpoint w outside the D1(0) list. Take theta=c_v, so precisely v has flipped parity.

If R=K-N[v] is connected, parity completion finishes. If R is empty, the marked assignment itself realizes all demanded parities and is already proper. If R is disconnected, every component must meet all three W (by 3-connectivity, since v has no edges to R). Each w has only two nonstar edges, so there are exactly two components C,D, each attached by one edge to each w; W has no internal edges. Their orders are odd by 3|C|=2|E(C)|+3, and similarly for D.

All three cut bits into each component are one, whereas the required q sum there is the number of vertices having colour c_v modulo two. Since the total demand is even and the four marked vertices have correct parities, the two component demands have the same parity. If both are odd we can complete them. The only remaining case is:

    Both C and D have EVEN numbers of centre-colour vertices
    and ODD numbers of opposite-colour vertices.

The next section resolves this case by an actual cut switch, not an assumption that closed-star deletion is connected.

## 5. Odd-component switch through a three-neighbour separator

First record a useful fact about either component C. If C is not a singleton, its three attachment vertices are distinct: if two boundary edges meet x and the third meets y!=x, deleting x and the outside endpoint of the third edge disconnects C-x from the rest of K, contradicting 3-connectivity. If all meet x, cubicity and connectivity force C={x}. Also, deleting any one attachment x from a nonsingleton C leaves a connected graph attached to the other two W. Indeed each component of C-x can have external neighbours only in {x} and those two W; to avoid a separator of size <=2, it must meet both surviving W. Each W has exactly one edge into C, so only one such component exists.

Suppose some boundary edge of C or D is same-colour. Relabel the two components so this edge is wx with w in W and x in C. Thus x has the colour opposite v. The orientation defect will now be on ALL of odd C, not at v. Keep theta=c_v. Prescribe target parity c_u+theta+1_{u in C} mod2.

Set all v-W bits to one. At w, set its C bit to one and its D bit to zero. At each of the other two W, set its C bit to zero and its D bit to one. The residues are now 0 at v and 3 at each W, exactly their prescribed unflipped parities. The cut between C and the rest has bits (1,0,0): the two zero edges are safe at their W endpoints, because 3 is outside D1(0). For the single one edge wx, make it safe at x instead. Set both internal bits of x to zero, giving residue 2, outside D1(1), and matching x's flipped parity. If C were singleton the two other boundary bits would already be zero; in fact a singleton here would have three same-colour edges and contradict the matching hypothesis.

The cut bits into D sum to zero modulo two, and its required q sum is zero (even number of centre-colour vertices). Into C the cut bits sum to one, and its required q sum is now the number of opposite-colour vertices, which is odd. The marked x has its correct flipped parity; after removing x, C-x is connected by the preliminary attachment fact. Therefore complete C-x and D independently on spanning trees. The defect cut consists of exactly the three C-W paths, which were all made safe. All other paths have compatible endpoint parities, so the entire solution extends.

Finally suppose NO boundary edge into either C or D is same-colour. Then each w in W is all-cross (its edge to v and its two other edges are all cross-colour). Choose one w as a new hub. Write its neighbours as v,x_C,x_D with x_C in C,x_D in D. After deleting N[w], the two other vertices of W remain. Every nontrivial C-x_C or D-x_D is connected and meets both these surviving W by the preliminary fact. At least one such remainder is nonempty: if both C,D were singletons, their vertices would have the centre colour since their boundary edges are cross-colour, contrary to the even centre-colour counts of the bad case. Hence K-N[w] is connected. Apply the all-cross star construction at w and complete this connected remainder.

This exhausts the uniform case. Each step is a linear graph scan or a spanning-tree parity solve, and the total number of nonlocal completion attempts is bounded by a constant. Local candidate scans need only the eight cubic star choices, not a graph-sized search. Path expansion and original tree/outer-boundary reconstruction use the previously proved relay methods.

## 6. Reproduction

[Lean arithmetic](../sims/PaletteRelayCubic27.lean), blob dc385a23d9d86c3e0d8105031995ff5d9c5bff38: Lean 4.36.0-rc2 ordinary kernel PASS on eleven printed declarations, only standard axioms (propext, Quot.sound, Classical.choice). Includes exact zero-safe cubic table, opposite-pair parity, both two-trial obstruction tables, two-mark and all-cross residue arithmetic, odd cut order and switch parity.

[Literal witness checker](../sims/relay_cubic27.py), blob df11bf04271c0aeaab9c5598ae0a340fe71319c0, standard library plus the earlier [relay_hub27.py](../sims/relay_hub27.py) blob 081a5c0aacb62a0801f0cc52ace5859f8528996a. PASS 63,598 constructed cases and 6,072,261 individual physical edge comparisons. Branch counts: parity 22,002; uniform two-same-colour 39,879; zero-unsafe 413; one-mark 1,211; uniform all-cross star 27; uniform odd-cut switch 60; mixed-majority two-mark 4; uniform neighbour-star 2. Tests include all physical colour profiles of the specified small uniform cubic cores, arbitrary offsets and mixed relay paths, larger prism families, and explicit forced instances of every proof branch. The two cube-minus-vertex caps form the forced neighbour-star instance; the Petersen minority edge forces the mixed-majority case. Literal path filling checks individual list entries and adjacent inequality, not just endpoint parity.

The graph and cut argument is analytic and not claimed fully formalized in Lean. The exhaustive local tables do not substitute for the unbounded graph proof. Direct-edge cubic suppressed cores, lower vertex connectivity, arbitrary degrees outside the marked-hub hypotheses, and the full common-palette conjecture remain open in this lane.
