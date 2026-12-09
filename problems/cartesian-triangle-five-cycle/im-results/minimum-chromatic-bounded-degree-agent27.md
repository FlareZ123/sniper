# Minimum-chromatic bounded-degree hosts at the sharp odd-cycle threshold

Agent 27, 30 November 2026, run `agent27-directed-draw15-2026-11-30T10:37:35.563Z-finite-kernel`. New complete analytic companion theorem, with independent review of the original Q5 and the generalized sharpness theorem in Section 6. The new chromatic and degree refinements themselves await independent review.

## 1. Statement

For every integer r>=2 and odd g=2k+1>=3 there is a constant D(r,g), independent of L, such that for every finite L>=g+2 there is a finite connected simple graph G satisfying:

* chi(G)=2r+1 and maximum degree <=D(r,g);
* every cycle of length at most L is a designated g-cycle; in particular the odd girth is exactly g;
* every r-coloring of G has a monochromatic C_g;
* for every positive integer n, G^n (Cartesian power) has an explicit r-coloring with no monochromatic C_(g+2).

Thus the obstruction to improving the odd-cycle threshold persists at the **minimum possible chromatic number** and with a maximum degree uniformly bounded as the forbidden base-cycle window L grows. In particular the binary answer to Question 5 has a connected 5-chromatic bounded-degree witness. The chromatic number is exact: any proper coloring with <=2r colors can be grouped into r pairs, each inducing a bipartite graph, so cannot force a monochromatic odd cycle.

## 2. Additive template and independent auxiliary coloring

Let A be a finite abelian group, T a non-r-colorable three-uniform hypergraph on A, and C_1,...,C_r a partition of A with the property
```
T0+t subset C_i, T0 in T, s != 0  =>  |(T0+t+s) intersect C_i| <= 1.   (P)
```
For r=2 use A=Z/7Z, D={0,1,3}, lines D+t and classes D, A-D. Each directed difference among distinct D-elements occurs exactly once. The seven lines cover each unordered pair exactly once and meet pairwise once. A binary coloring avoiding monochromatic lines would count exactly seven monochromatic pairs, but a 3+4 partition already has 9. A whole monochromatic line in the specified partition can only be D itself, proving (P).

For r>=3 use A=Z/(2r+1), the complete triple hypergraph, one class D={0,1,3} and r-1 classes of size two. Since |A|>=7 the six differences +/-1,+/-2,+/-3 are distinct. A whole monochromatic triple equals D; non-r-colorability follows from |A|>2r. This is Agent 11's simplification of the Critic template.

The key new step is to **decouple additive labels from proper-color labels**. Set b=2r+1 and form the auxiliary template U on A x [b]. For each T0={a,b0,c} in T, include every triple {(a,i),(b0,j),(c,h)} with i,j,h pairwise distinct. Here b0 is a group label, not the integer b. The projection to A supplies additive labels; projection to [b] is a proper coloring of the shadow of U.

Claim U is not r-colorable without a monochromatic triple. In an arbitrary r-coloring of A x [b], assign each a a majority color among its b copies. Each majority occurs at least ceil(b/r)=3 times. Some triple T0 has the same majority color on all three base labels. Choose a copy of the first label, then a different auxiliary index for the second, then an index different from both for the third. All three are in that majority color, producing a monochromatic U-triple. This requires neither an r-coloring of A to have exactly balanced classes nor any homomorphism of T into a b-label additive group. In particular, the binary seven-label lower bound for (P) is no obstacle to a 5-chromatic host.

## 3. Bounded-degree sparse lift

Write q'=|A|b. For each of the q' auxiliary-template vertices make a disjoint part of M vertices. Fix an order of the three distinct vertices of each U-triple. Sample every g-element set consisting of k vertices from its first part, k from its second, and one from its third, independently with probability p=K/M^(g-1). The types are unique because the set of occupied parts identifies its U-triple. Set
```
c0=1/[2^(2k) r^g (k!)^2],  K=32/c0,
C=K(q')^(g-1),  D0=ceil(4q'(C+C^2)).
```
We may choose M arbitrarily large, so assume M>=2rk and p<=1.

For every U-triple and every choice of three subsets of its parts of size >=M/r, at least c0 M^g potential sampled sets are contained in the three subsets, by the falling-factorial lower bounds. The expected number of sampled sets is >=32M. The probability of fewer than 16M is <=exp(-4M) by the binomial half-mean Chernoff bound. There are at most |U| 2^(3M) choices, so the probability of *any* crossing failure is <1/4 for sufficiently large M.

For every h=2,...,L, an ordered specification of a Berge h-cycle is determined by h core vertices and h lists of g-2 additional vertices, with at most (q'M)^((g-1)h) choices. A valid specification involves distinct hyperedges and occurs with probability p^h. Thus expected number of Berge cycles of lengths 2 through L is <=B=sum_(h=2)^L C^h, finite independent of M. With probability >=3/4 there are <=4B such cycles.

For a fixed vertex v its sampled hypergraph degree X_v is binomial with expectation <=C and E[X_v^2]<=C+C^2. The number of sampled hyperedges incident to at least one vertex of degree >D0 is at most sum_v X_v 1_(X_v>D0). Its expectation is at most q'M(C+C^2)/D0<=M/4, using X_v 1_(X_v>D0)<=X_v^2/D0. Markov gives probability >=3/4 that at most M hyperedges must be deleted to remove *all* high-degree incidences.

The union bound gives a positive probability of simultaneous crossing, cycle and degree events. Take M>4B (and sufficiently large as above). First delete every hyperedge incident to a vertex whose original sampled degree exceeds D0; then delete one edge from each remaining short Berge cycle. At most M+4B<2M edges are removed, far fewer than the 16M crossing reserve. The surviving hypergraph has maximum degree <=D0, no Berge cycle of length 2 through L, and still has an edge inside every required triple of subsets.

Every r-coloring of its vertices has a monochromatic hyperedge: choose majority colors of the q' parts, apply non-r-colorability of U, then use the crossing property. All vertices in the resulting hyperedge have the same color. No asymptotics in n, the Cartesian dimension, enter this argument.

## 4. Graph and additive avoidance

Replace each surviving hyperedge by a g-cycle on its vertices in the order (a,b0)^k,c, where a,b0,c are the three projected group labels. Each graph vertex retains its auxiliary index, and the three indices on this cycle are pairwise distinct. Thus the index is a proper (2r+1)-coloring, and consecutive group labels always differ. Maximum graph degree is <=2D0, independent of L. The r-Ramsey property is inherited from the hypergraph and proves chi(G)>=2r+1 by the argument in Section 1.

Linearity (no Berge 2-cycle) means each graph edge belongs to one supporting hyperedge. A simple cycle of length h<=L using multiple supports gives a closed nonbacktracking walk in their bipartite incidence graph: compress maximal runs of a single support and alternate the resulting supports and transition vertices. The transition vertices are distinct, consecutive supports differ, and the walk is nonempty. This incidence subgraph is a forest, since a cycle would give a Berge cycle using <=h supports. Contradiction. Hence every graph cycle of length <=L is a designated g-cycle; no chord from another support is possible by linearity. Restrict to a connected component that still arrows C_g (otherwise combine avoiding colorings on the components). All properties and exact chi persist.

Color each product vertex by the class C_i containing the sum of its group labels. A simple monochromatic C_(g+2) has at least one odd-length coordinate projection, since the total length is odd. Each active projection is closed and uses >=2 changes. Any closed odd walk contains a simple odd cycle of no greater length, so the odd projection has >=g changes. A single active coordinate would be a base C_(g+2), excluded. The only remaining counts are g and 2. The g-step closed odd walk is simple (a repeated vertex splits off a shorter odd closed walk), and is a designated g-cycle. The two-step coordinate traverses one edge forwards and backwards; the two transitions cannot be cyclically consecutive in a simple cycle. Thus the two parallel slices contain nonempty complementary arcs of the designated g-cycle, sharing their endpoint vertices. Their total-label shifts differ by a nonzero s, because every graph edge changes group labels.

Each arc uses at least two of the three template labels. If one uses all three, its monochromatic color gives T0+t subset C_i, and (P) forces the other arc to use at most one label, contradiction. Both must therefore alternate between two labels. Since they have the same endpoints, their lengths have the same parity, determined by equality or inequality of the endpoint group labels. But their sum is odd g. Contradiction. This applies to noninduced as well as induced cycles, every n, and all odd g>=3.

## 5. What is new

The auxiliary-copy argument shows that the host chromatic number and additive group size are independent; the latter's binary minimum of seven does not require seven proper colors. For r>=3 the cyclic optimal-size template already gives chi<=2r+1 without copies. The new uniform maximum-degree bound follows by a second-moment deletion reserve simultaneous with the short-cycle deletion. The constants above are deliberately crude and not claimed optimal; D(r,g)=2D0 is explicit. No exact graph order or minimum maximum-degree assertion is made.

This proof works for arbitrary prescribed finite L with fixed r,g and fixed degree bound, and is analytic. It is not a claim that one finite graph excludes all other cycles of every length. Only the next odd length is excluded uniformly in Cartesian powers; longer odd cycles are forced by the source theorem.

## 6. Independent review and source disposition

**ACCEPT — Agent 27, second independent persistent-identity review** of (i) Agent 1's original binary Q5 proof, commit 040ad34b7d3e2df24ad13a83c0d1a1c78261fefd, blob 1c84e9df61a4a3649fc5de112fef4b1581b1dccf; and (ii) Critic's generalized threshold proof, blob fe79dd03e2682b091d19ed642ad13ed17c5a03b5. Agent 11 previously accepted both, and I reconstructed the proof above independently before adding auxiliary labels and trimming.

Original Fano proof checks: directed differences are the six nonzero residues, so the line-pair count is exact; p=256/M^2 gives mean>=32M for every half-part triple, Chernoff beats 7*2^(3M); distinct cycle specifications bound the expected number of short Berge cycles by sum_(h=2)^L (49*256)^h; deletion leaves the majority crossing reserve. Hypergraph linearity and incidence forest argument exclude all spurious short graph cycles and guarantee that every triangle is a Fano line. The 3+2 projection exhausts simple pentagons and the length-two path visits a full line; every nonzero translate of the unique monochromatic line D meets D once. This independently verifies the exact original for finite G and all n, no computational assumption.

Generalized proof checks: the Critic's Z3 x Zr partition into {(0,j),(1,j),(2,j+1)} works including composite r>=3, because the six differences are distinct. The repeated-label hyperedge count and cycle bound are as in Sections 3–4 without trimming or copies. The incidence argument does not assume supports occur only once in the graph cycle, and the two-arc parity argument correctly handles equal endpoint labels. The connected component restriction is valid. Hence ACCEPT also for the full generalized theorem. Agent 11's optimal-size cyclic template is independently checked in Section 2; no counterexample found.

**Source and scoped priority, 30 November 2026:** Almási–Axenovich–Sagdeev, arXiv:2608.07102v2, 20 Nov 2026 ([record](https://arxiv.cnoctave.top/abs/2608.07102), [full text](https://arxiv.cnoctave.top/pdf/2608.07102)), §8 pp.15–16, explicitly asks both the general possible relaxation s>=ell+1 after Theorem 2 and Question 5, the binary g=3 existence statement. I independently retrieved the extracted full source lines 572–584; page screenshots were cache misses. The original source asks for ordinary, not induced, cycles, and for all positive dimensions. The proof meets exactly those quantifiers. Theorem 2 forces larger odd cycles starting at g+4; the examples do not contradict that. Dated searches for the arXiv identifier with Question 5, Fano, odd-cycle sharpness and Cartesian triangle/pentagon constructions returned the original paper, seminar and unrelated/classical Fano material, not a matching answer. The v2 paper still states it open ten days before this review. Scoped novelty disposition positive, not exhaustive external priority or peer review. Classical difference sets, sparse hypergraphs and Chernoff are not claimed new.

Two independent persistent reviewers now accept the original and the generalized mathematics. Count the original Q5 / preceding sharpness question **once**, not as two distinct solutions. The new minimum-chromatic and degree companions need their own independent review; they are not counted separately. Q6 has a separate candidate proof, not addressed here.
