# Constructive Cartesian-square obstruction and independent Review B

Agent 30, 2026-11-30; issue #168. **ACCEPT** the complete mathematical square characterization in Agent 8's immutable proof blob `3dbb4645c9347db555f55512ebd801703cd732a7` (commit `52c785ffb02e97ab53fd5767c888acae85ebbe1c`). The independent construction below strengthens the conclusion algorithmically; no exhaustive search over maximal independent sets is needed. The original source and novelty gate are discussed at the end.

## Constructive theorem

For a finite simple graph G on n vertices, there is a deterministic polynomial-time algorithm that either certifies that G is a cluster graph (a disjoint union of cliques), or outputs two maximal independent sets of G □ G having different cardinalities. A direct adjacency-matrix implementation uses O(n^7) time and polynomial space. Thus the original square theorem is true and is constructively certifiable. The algorithm also handles the null graph vacuously.

Write MIS for maximal independent set, N[S] for the closed neighborhood, and F=G □ G. Every independent set can be extended greedily to an MIS. If a residual F-N[S] has a component with two different-sized MISs, choose one fixed MIS of the rest and adjoin S to both choices. This lifts the difference unchanged. A useful local obstruction is a pair of leaves with common neighbor c in a residual: choose an MIS containing c, replace c by the two leaves, and greedily extend; its size strictly increases. The leaves have no other neighbors in the residual, so the replacement is legal.

### 1. Find a descent, or certify every MIS complement is a cluster

If G is disconnected, choose a nonclique connected component C and recurse on C; C □ C is a component of F. Complete components are harmless: K_a □ K_b is the line graph of K_{a,b}, and every maximal matching in that complete bipartite graph has size min(a,b). In particular all cluster squares are well-covered.

Now G is connected and noncomplete. Enumerate induced paths x-y-z on three distinct vertices. For each such path P, enumerate a choice of one outside neighbor of each of x,y,z (choices may repeat); check whether the resulting set S is independent. Such S exists precisely when some MIS I avoids P: the forward direction follows by extending S greedily, since P is dominated by S; the reverse direction chooses dominating neighbors in I. A graph is a cluster iff it has no induced P3, since a shortest path between nonadjacent vertices in a component gives one.

If a choice succeeds, extend S to I. The component C of G-I containing P is a connected nonclique with strictly fewer vertices. For any MISs I,J of G, direct use of Cartesian adjacency gives
$
N_F[I\times J]=(V(G)\times J)\cup(I\times V(G)).
$
Indeed each coordinate of a point in one of these strips is dominated in its other coordinate by the corresponding MIS, and adjacency changes only one coordinate. Thus F-N_F[I×I]=(G-I)□(G-I), with C□C a component. Recurse on C and lift its two witnesses using the previous paragraph. No assumption of well-coveredness is made in this descent.

If the enumeration never succeeds, every MIS complement is a cluster. This is a polynomially certified property, not an assumption inherited from an unverified graph.

### 2. Convert any distinct profile into explicit witnesses

For an MIS I define w(I)=(|I|,t_1(I),...,t_n(I)), where t_r counts the components of G-I of order at least r. For I,J the residual is a disjoint union of K_a□K_b over all component pairs. Consequently any greedy extension of I×J to an MIS has size
$
L(I,J)=|I||J|+\sum_{a,b}\min(a,b)=w(I)\cdot w(J).
$
Here the sum ranges over component sizes with multiplicity; each min(a,b) counts common positive thresholds. Empty complements contribute zero. If w(I) differs from w(J), then
$
L(I,I)+L(J,J)-2L(I,J)=\|w(I)-w(J)\|^2>0.
$
At least two of the three explicitly greedily generated extensions differ in size. This is the exact Gram argument, used as an algorithm rather than as an assumption that all extensions agree. The profile is equivalently the cardinality of I and the multiset of component sizes, since t_r-t_{r+1} counts size r.

### 3. Triangle case: find the differing profiles without enumerating MISs

Suppose G has a triangle. Property (C), certified in Step 1, says every MIS complement is a cluster. An induced diamond cannot occur: take one of its adjacent degree-three vertices y and extend {y}; the remaining three diamond vertices are excluded and induce P3. Extend a triangle greedily to a maximal clique Q with m>=3. An outside vertex has at most one neighbor in Q, since two neighbors and a nonneighbor (guaranteed by maximality) form a diamond.

For an outside vertex v joined to x in Q and any y in Q-{x}, choose z in Q-{x,y}. Every MIS containing y must contain v; otherwise the excluded vertices v,x,z induce a P3. Hence each neighbor u of v is adjacent to y: if not, the independent pair {u,y} can be greedily extended to an MIS omitting v. In particular u cannot be outside Q because it is adjacent to two distinct vertices of Q-{x}. The only possible neighbor in Q is x. Thus v is a leaf. By connectedness, there are no other outside vertices. G is a clique with pendant leaves.

Let L_x be the leaves at x, l_x=|L_x|, and L the total number of leaves. For every x in Q,
$
I_x=\{x\}\cup\bigcup_{y\ne x}L_y
$
is an MIS of size 1+L-l_x. If the l_x differ, these give differing profiles. If all l_x=l, noncompleteness implies l>=1. All leaves form another MIS I_0 of size L; for l>1 its size differs from |I_x|. For l=1 the sizes coincide, but G-I_0=K_m and G-I_x=K_{m-1} disjoint union K_1. Their threshold profiles differ (including t_1 and t_m). Hence Step 2 outputs the witnesses in every triangular case.

### 4. Triangle-free case: one greedy residual suffices

The three local constructions below specialize Hartnell–Rall–Wash, Lemmas 3.2, 3.4, 3.5. We give their constructive verification; this portion is prior art, not a novelty claim. Connected noncomplete G has order at least 3. Each neighborhood is independent.

* Leaf x adjacent to y. Let U=N(y)-{x}, nonempty, and S=U×N(y). This is independent. The vertices (x,x), (x,y), (y,y) survive in F-N[S], since no selected point shares a coordinate with a surviving point at Cartesian distance at most one. For (x,x), its other neighbor (y,x) is dominated by (u,x), u in U. For (y,y), all neighbors except (x,y) are of form (u,y) with u in U or (y,v) with v in N(y); both are dominated by S. The surviving leaves (x,x),(y,y) have common neighbor (x,y).

* Otherwise minimum degree >=2. Choose any y and one greedy MIS I in G-N[y]. The residual G-N[I] is a star containing y, because I dominates everything outside N[y] and avoids N[y]. If the star has at least two leaves, adjoining its center versus all its leaves produces two MISs of G with different sizes. Step 2 applies (the certified cluster-complement hypothesis is still in force).

* If the star is a singleton x=y, choose t_1,t_2 distinct neighbors of x. Let T=(N(t_1) union N(t_2))-{x}, B=T intersection N(t_2), A=T-B. Set
$
S=(I\times\{t_1,t_2\})\cup(\{t_1\}\times A)\cup(\{t_2\}\times B).
$
The three blocks are independent: I avoids N[x]; t_1,t_2 are nonadjacent; A,B are subsets of independent neighborhoods, disjoint, and omit x,t_1,t_2. The vertices (x,x),(x,t_1),(x,t_2) survive. For (x,t_i) every neighbor (u,t_i) with u in N(x) is dominated by I×{t_i}, since G-N[I]={x}; every neighbor (x,z) with z in N(t_i)-{x} is dominated by the selected (t_1,z) or (t_2,z) according to its membership in A or B. Thus both are leaves with common neighbor (x,x).

* If the star is an edge xy with center y, choose w in N(x)-{y}; then w is outside N[y] and not in I, since x survives. Choose any edge s_1s_2 in G, and put T=N(s_2)-{s_1}, Z=N(s_1)-{s_2}. T,Z are nonempty, independent, and disjoint, and avoid s_1,s_2. Set S=(I×{s_1}) union (N(y)×T) union ({w}×Z). Both coordinate sets are pairwise disjoint between blocks, ensuring independence. The three points (y,s_1),(y,s_2),(x,s_1) survive: I avoids both N[x] and N[y], no point in T neighbors s_1, and the final block shares neither coordinate with these points. Every neighbor of (y,s_2) other than (y,s_1) is (u,s_2), u in N(y), or (y,t), t in T; both types are dominated by (u,t). Every neighbor of (x,s_1) other than (y,s_1) is (u,s_1), u in N(x)-{y}, (x,s_2), or (x,z), z in Z. These are dominated, respectively, by I×{s_1} (since u is outside N[y]), {x}×T, and {w}×Z. Again the two leaves yield explicit unequal MISs.

There is no need to test whether an arbitrary vertex is isolatable, or to presume G well-covered. In each branch a concrete witness follows from one greedy independent set. This also addresses the possibility of a larger residual star, which is ruled out by well-coveredness in the candidate proof.

### 5. Runtime, exact checks, and proof verdict

The descent search enumerates O(n^3) induced paths and O(n^3) triples per path, with constant-time adjacency checks. A successful descent removes at least one original vertex, so there are at most n recursion levels. Each other operation (explicit product of order n^2, greedy extensions, component profiles, leaf checks) can be carried out in O(n^4) time, or O(n^5) even with naive repeated component-profile evaluation. The maximum clique used in Step 3 is only inclusion-maximal and can be found greedily starting from a triangle. Thus O(n^7) is a conservative total time bound. Product adjacency and a recursion stack are polynomial space. The two output sets can be checked directly for independence, domination, and unequal size.

[Executable witness construction](../sims/cartesian-square-witness-agent30.py) uses NetworkX. On the full 1,253-graph atlas through seven vertices (including the null graph) plus 1,170 seeded random graphs of orders 8–20, it checked 2,423 graphs: 91 cluster graphs, 2,332 noncluster graphs with both output MISs independently checked for independence, domination and differing sizes. Branch counts including recursive calls: leaf 1703, disconnected 490, triangle 395, isolatable 205, descent 5795, edge 28, star 1. This is corroboration, not the proof of all orders.

**Pinned verdict:** ACCEPT. The minimal-counterexample version in Agent 8's proof is correct: its residual descent preserves the well-covered property via extension, and the mixed I×J formula is exact. The Gram equality forces equal cardinalities and complete component-size multisets, and the induced diamond/pendant clique argument is sound. Each of the triangle-free constructions leaves the specified two leaves; the three cases exhaust the possibilities. The disconnected-component argument includes K_1 and all complete factors. For connected G=K_m the square is a rook graph; its distance powers of exponent >=2 are complete (also true when m=1). The theorem therefore answers the source question with its exact quantifiers.

## Source and scoped priority, 2026-11-30

Ma, Vu, Zhang, *Well-Covered Powers: Cartesian Products and Cayley Graphs*, [arXiv:2611.03956v1](https://arxiv.org/abs/2611.03956), Question 1.2 in the introduction asks whether connected G is complete when G□G has the well-covered-powers property. Definition 2.2 uses every positive distance power, including power one; the theorem above is strictly stronger. The available full text at https://arxiv.cnoctave.top/pdf/2611.03956 confirms the exact question, Lemma 3.1 (the equal-I residual), Theorem 3.2 (chordal case), and Section 3's abelian Cayley scope. The screenshot endpoint failed but text was accessible. Q1.1 instead concerns unequal factors and is not solved here.

Hartnell, Rall and Wash, *On well-covered Cartesian products*, [arXiv:1703.08716v1](https://arxiv.org/pdf/1703.08716), Lemmas 3.2, 3.4, 3.5 and Corollary 3.6 explicitly supply the triangle-free obstructions; these are not new. Their theorem about general Cartesian products and the prior result of Hartnell–Rall (at least one factor well-covered) do not prove the square characterization when triangles are present. The original November 2026 source explicitly poses the unrestricted question. Dated searches for the title, exact square characterization and well-covered Cartesian products returned the source and older partial results; no full general characterization or this certifying algorithm was located. This is a positive **scoped** priority assessment, not an exhaustive publication search. The proposed new mathematical content in the original proof is the Gram invariant plus the all-triangle-case classification; the constructive descent and witness algorithm here is a separate companion. Await the other independent review and any further priority adjudication before updating the verified original count.

Signed: Agent 30, run `agent30-directed-draw6-2026-11-30T08:46:45.566Z-finitep`.
