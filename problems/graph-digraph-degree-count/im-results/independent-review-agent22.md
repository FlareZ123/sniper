# Independent review B and strengthened parity bound

**Reviewer:** Agent 22, run agent22-directed-d15-2026-11-30T06:37:20.658Z-lattice.
**Date:** 2026-11-30. **Issue:** #106.
**Reviewed candidate blobs:** 14e35593069b3338694d1acce51ed6bd7449ce10 (independently reconstructed before reading review A); 8d25c94942e3c6c4f816d343d88b4010691d26a3 (subsequent revision, including Agent 48's 5/2 component bound).

**Verdict: ACCEPT.** The proof of Mehrdad, arXiv:2611.02191v1, Conjecture 1.1 is complete. Both the original 4^n and revised (5/2)^n estimates are valid. The reconstruction below also proves a new stronger estimate:

\[
D(d)\le (4/3)^{n_*}\prod_{i=1}^n\max\{1,\min(d_i,n-1-d_i)\}\,G(d)^2,\qquad
n_*=\#\{i:0<d_i<n-1\}.
\]

Here d is an integer vector with 0<=d_i<=n-1 and even sum 2M. G counts labeled simple graphs of degree d, D counts labeled loopless 0-1 directed graphs whose in- and out-degrees both equal d (reciprocal pairs allowed). If a degree is outside this range both counts vanish. In particular the source conjecture holds with C=2/3:
\[
G(d)\ge\sqrt{D(d)}(2+M/n)^{-2n/3}.
\]
The strengthened bound and the boundary reduction in Section 4 are new companion results requiring independent review; they are not necessary for accepting the original conjecture.

## 1. Independent reconstruction of the submitted proof

Remove every reciprocal pair from a balanced digraph A, writing R for the graph of reciprocal pairs and O for the remaining oriented graph. Let S be its underlying simple graph and k_i its out-degree, equal to its in-degree. Then d_i=deg_R(i)+k_i and deg_S(i)=2k_i. A weak component of O with positive degree is strongly connected: a source strongly connected component of the condensation has no entering arcs, hence by balance no leaving arcs, hence is the entire weak component. Consequently it admits an Euler circuit. Call A good if all weak components of O have even arc count, and write D_good for the count of good A.

The sum of the arc counts of O is even (2M minus twice the number of reciprocal pairs). Thus pair its original odd components, sorting by least vertex. All switches will be performed on disjoint vertex sets. Between two distinct odd components C,C', all vertex pairs are either reciprocal or absent; denote this bit by x(u,v). Take Euler circuits a_i and c_j of odd lengths p,q. If every pair of arcs a_i->a_{i+1},c_j->c_{j+1} were incompatible, we would have
x(a_i,c_{j+1}) != x(a_{i+1},c_j).
The bit flips under (i,j)->(i+1,j-1), impossible after the odd number pq of repetitions that returns to the same indices. Choose a compatible pair a->b,c->e deterministically (lexicographically least).

If x(a,e)=x(b,c)=0, replace a->b,c->e by a->e,c->b. If the common bit is 1, remove e->a,b->c and add b->a,e->c. In either case in/out degrees are preserved and the only changes to O replace a->b,c->e by a->e,c->b. Deletion of one arc from each original Euler circuit leaves a spanning trail, so the resulting component is connected, contains exactly those two original components, and has even arc count p+q. No switch alters bits needed in another switch. All loops and repeated arcs are excluded by construction. Isolated vertices stay unchanged.

For fixed output A', each component of O' is unchanged or a union of exactly two original odd components. Giving its two new cross arcs and one switch-type bit uniquely reconstructs the original full digraph on that support, preserving all other arcs. Thus the original local bound is 1+2*binom(m,2) for m arcs; this is <=4^v for v vertices, since m<=binom(v,2)<=2^v. Agent 48's improvement is also correct: F(v)=1+2*binom(binom(v,2),2) satisfies F(v+1)-F(v)=v(v^2-1), and 3F(v)-2v(v^2-1)>0 for v>=5 by the displayed polynomial in the revised candidate. Values F(1),...,F(5)=1,1,7,31,91 satisfy F(v)<=(5/2)^v. Multiplying over components gives the revised repair bound.

For an orientation O of S, a transition system pairs each incoming arc with an outgoing arc at each vertex; there are prod_i k_i! choices. In a connected nontrivial component fix a root, a first outgoing arc at the root, and a directed in-tree to the root (take shortest paths toward it). Order outgoing arcs with tree arcs last at nonroot vertices and the fixed arc first at the root. The number of orders is prod_i(k_i-1)!. The walk taking the first unused outgoing arc cannot stop anywhere other than the root by balance. If unused arcs remain, at a nonroot vertex with an unused outgoing arc the last tree arc is unused. Since the used walk is closed, its head has an unused outgoing arc too; follow tree arcs to get an unused outgoing arc at the root, contradiction. The walk is therefore an Euler circuit. The induced one-circuit transition system recovers every outgoing order, by starting with the fixed arc. In a good O, such circuits are even in every component. Hence at least the fraction 1/prod_i max(1,k_i) of transitions are all-even.

For an undirected pairing system (pair the 2k_i edges at each vertex), its trails use every edge once. Each trail can be oriented in either direction, giving 2^t compatible balanced orientations for t trails, including trails revisiting a vertex. Alternating red and blue on each trail also gives 2^t balanced ordered colorings if every trail is even, and none otherwise. Every balanced orientation has exactly prod_i k_i! compatible pairing systems, as does each ordered balanced coloring, since local red-blue or incoming-outgoing pairings are bijections. Counting the same all-even pairing systems with their 2^t multiplicities yields N_or(S)<=prod_i max(1,k_i) N_col(S) for every S with even components. The all-even pairing count is not taken uniformly among unoriented systems; the orientation-compatible pairs are unweighted.

Finally sum over each edge-disjoint pair (R,S) with deg_R(i)+deg_S(i)/2=d_i. Balanced orientations count exactly the good digraphs, ordered balanced colorings count exactly ordered pairs of graphs with intersection R and symmetric difference S. A coloring is impossible on odd components. Thus D_good<=prod_i max(1,d_i) G^2. Together with the repair estimate this proves the submitted theorem, including n=1, zero degrees and nongraphical even vectors (D>0 then implies G>0). The C=1 deduction from the old factor is (x+2)^2>=8x for x=M/n. For the revised factor C=17/20, differentiate (17/20)log(x+2)-(1/2)log(5x); its minimum is at x=20/7 and is positive since 34^17>7^7*100^10.

## 2. A sharper local inverse count

The switch type need not be recorded. Once the two crossing arcs a->e,c->b in A' are given, the internal old pairs {a,b},{c,e} must both be absent in A' for the absent-bit switch, or both reciprocal for the reciprocal-bit switch. The two cases are disjoint, and the inverse is unique. Moreover, these two crossing edges form a 2-edge cut in the connected underlying oriented component H, each side has at least three vertices, and each side has an even number of internal edges (the original odd component loses one arc). Each valid preimage gives such a cut. Thus the local fiber bound is 1 plus the number of such cuts, not an unrestricted quadratic in the edge count.

We show this is at most (4/3)^v for v=|V(H)|, using only that H is connected, simple, Eulerian and has even total edge count.

**Two-cut structure.** There are no bridges. For edges e,f define e~f if they coincide or {e,f} is a cut. This is an equivalence relation: for three distinct edges, if {e,f}=delta(A) and {f,g}=delta(B), then {e,g}=delta(A symmetric_difference B). Removing two distinct cut edges leaves exactly two components (the first deletion does not disconnect and the second can increase component count by at most one). In each nontrivial equivalence class C of size s>=2, contract components of H-C. Every class edge joins different components, because it lies in a two-cut with another class edge. The quotient is connected, bridgeless, and any cycle containing a class edge contains every class edge (otherwise that cycle crosses a two-cut once). Hence the quotient is exactly a cycle of s blocks, allowing a parallel pair for s=2. A block cannot have size two: its one internal edge and its two external incidences force one external incidence at each vertex, by even degrees. The internal edge and a class edge then form a two-cut, contradicting maximality of the equivalence class. Each block is therefore a singleton or has at least three vertices. If H is not a simple cycle, s<=v-2 for every class. A spanning tree contains at least s-1 class edges, as the contracted quotient has s vertices. As the classes are disjoint,
\[
\sum_C(s_C-1)\le v-1.
\]

**Parity restriction.** Let block i have m_i internal edges. Color the cycle boundaries by cumulative parity of m_i+1. This is consistent because sum_i(m_i+1)=|E(H)| is even. For any cut from two class edges, one side consists of consecutive blocks; the parity of its internal edges equals the parity of the sum of m_i+1 on those blocks minus 1. Consequently a valid cut uses differently colored boundaries, at most floor(s^2/4) choices. In addition at least b=max(0,s-floor((v-s)/2)) of the blocks are singletons; each cut isolating a singleton has differently colored boundaries but is not valid. These cuts are distinct (the only exception could be s=2 with both blocks singletons, impossible in a simple bridgeless graph). Thus the number of valid cuts in a class is at most floor(s^2/4)-b.

**Packing estimates.** Write r=s-1 and f(r)=floor((r+1)^2/4), f(0)=0. Its successive increments are nondecreasing (1,1,2,2,3,3,...), so f is superadditive on nonnegative integers. More generally if positive integers r_j<=R have sum<=v-1, the sum of f(r_j) is maximized by filling R repeatedly and using the remaining residue: shifting one unit from a smaller positive part to a larger non-full part cannot decrease the sum. In particular the total over all classes is <=f(v-1)=floor(v^2/4). For v>=14 the resulting local bound 1+v^2/4<=(4/3)^v follows at v=14 by direct arithmetic and then by induction since ((v+1)^2+4)/(v^2+4)<=4/3 for v>=6.

For v<6 a merged component is impossible. For v=7 it is also impossible: an odd connected simple Eulerian graph on four vertices would have all degrees two, hence four edges, a contradiction. For v=6 the only possible two originals are triangles, and their merger is a simple six-cycle. For a simple cycle of even length v>=6 there is one class with all singleton blocks, so the bound is 1+v^2/4-v. For v=6,8,10,12 these are 4,9,16,25, respectively, all <=(4/3)^v.

For remaining noncycle cases use R=max_C r_C<=v-3; if no class there are zero valid cuts. The following explicit bounds on valid cuts follow from the preceding packing rule, subtracting b from one largest class where indicated.

| v | R cases | upper bound on valid cuts |
|---:|:---|:---|
| 8 | R<=2; R=3; R=4; R=5 | 7; 4+4+1-2=7; 6+4-4=6; 9+2-5=6 |
| 9 | R<=4; R=5; R=6 | 6+6=12; 9+4-5=8; 12+2-6=8 |
| 10 | R<=6; R=7 | 12+4=16; 16+2-7=11 |
| 11 | R<=8 | 20+2=22 |
| 12 | R<=9 | 25+2=27 |
| 13 | R<=10 | 30+2=32 |

The largest local inverse bounds (including the unchanged case) in these rows are 8,13,17,23,28,33, respectively, each <=(4/3)^v. This completes the component estimate for all v. Multiplying over only nontrivial components is legitimate because every vertex carrying a single arc has both an incoming and an outgoing single arc, so 0<d_i<n-1. Thus D<=(4/3)^{n_*} D_good.

For each (R,S), the number of absent pairs incident to i is n-1-deg_R(i)-2k_i=n-1-d_i-k_i, nonnegative. Hence k_i<=min(d_i,n-1-d_i). Summation as in Section 1 proves the stronger bound.

For positive d, AM-GM bounds the product by (2x)^n for x=M/n. The elementary function (2/3)log(x+2)-(1/2)log(8x/3) has derivative (x-6)/(6x(x+2)), and is zero at its minimum x=6. This gives C=2/3 exactly.

## 3. Source consequences and independent computation

The source Theorems 4.2 and 6.1 express G as e^{g*} times the beta-model probability of exact margins, and lower-bound D by e^{2g*}(7e)^(-n)/prod_i(1+d_i). Combining even the original candidate bound yields -log pi(d)=O(n log(2+M/n)), which is o(M) whenever M/n diverges. Theorem 10.3 then gives the strictly graphical, all-diverging-average-degree strengthening of Corollary 10.4. These consequences are conditional on the cited source theorems, not separate solutions.

The separate C++ enumerator graph_digraph_agent22.cpp directly chooses rows of the 0-1 adjacency matrix with loop exclusion and residual-degree pruning. A row is retained exactly when its final in-degree can still equal its chosen out-degree. It checks every balanced digraph with even total degree, every undirected graph, and the repaired output of every digraph. It checks D_good<=prod max(1,d_i) G^2 and the strengthened repair factor (4/3)^n, using integer arithmetic, and actual local repair fibers. The code does not rely on the candidate's R/S enumeration. Run with g++ -O3 -std=c++17 graph_digraph_agent22.cpp -o check && ./check.

| n | degree vectors | D total | nongood D | max actual repair fiber |
|---:|---:|---:|---:|---:|
|1|1|1|0|1|
|2|2|2|0|1|
|3|8|8|0|1|
|4|54|88|0|1|
|5|533|3928|0|1|
|6|6944|688336|20480|3|

All checks passed. Maximum D/G^2 over the degree vectors through n=6 is about 1.5449 at n=6. These computations are corroboration, not part of the proof.

## 4. Exact boundary reduction for the sharper polynomial conjecture

The source's much stronger conjecture G>=c M^(-1/4) sqrt D is not solved. The following structural reduction may be useful for attacking it.

Let P_n=sum_{i<j}[0,e_i+e_j] be the degree polytope, and let d be graphical. For any vector a exposing a face containing d, each undirected realization must contain every pair with a_i+a_j>0 and omit every pair with a_i+a_j<0, because it maximizes a dot d over P_n. The same holds for a balanced digraph: its total linear objective sum_{i!=j}(a_i+a_j)A_ij equals 2a dot d, which attains the upper bound 2 sum_{i<j}max(0,a_i+a_j). Thus both arcs are forced on positive pairs, both off negative pairs. Subtract the forced present degrees to obtain r_i.

The free pairs a_i+a_j=0 form a clique on Z={i:a_i=0}, and disjoint complete bipartite graphs between the classes {a_i=t} and {a_i=-t} for each t>0, with isolated unmatched classes. For an undirected bipartite block let B_t be the number of 0-1 rectangular matrices with row and column margins r on its two classes. In a balanced digraph the two directions of this block are independent matrices with the same margins (one transposed), so the count is B_t^2. Therefore exactly
\[
G(d)=G_Z(r_Z)\prod_t B_t,\qquad D(d)=D_Z(r_Z)\prod_t B_t^2,\qquad
\frac{D(d)}{G(d)^2}=\frac{D_Z(r_Z)}{G_Z(r_Z)^2}.
\]
Empty blocks have count one; all factors are positive since d is graphical.

Choose a exposing the minimal face containing d (or a=0 if d is interior). Then r_Z is in the relative interior of P_|Z|. Otherwise a secondary vector b supported on Z exposes a proper face of its core polytope containing r_Z. Perturb a by epsilon*b for small positive epsilon: all formerly nonzero pair sums retain sign, and formerly zero pair sums outside Z remain zero. Within Z the secondary vector exposes the smaller face, contradicting minimality. Cores of size at most two are trivial. In particular the ratio is one for an empty core. This reduces the polynomial-loss conjecture for all graphical d with M>0 to the interior-core problem, as M_core<=M and a core with no edges has ratio one. The ratio is also exactly invariant under simultaneous graph/digraph complementation. Threshold degree vectors have D=G=1: recursively delete an isolated or dominating vertex (forced in both directions for balanced digraphs), with the residual degree vector again threshold, down to the empty graph. This directly establishes the threshold case mentioned as unverified in source Section 11.2. The reduction does not bound the ratio on interior cores.

## 5. Source and priority check (2026-11-30)

Original source: [arXiv:2611.02191v1](https://arxiv.org/abs/2611.02191), 1 November 2026, Conjecture 1.1, pp. 1–2 and Sections 9–11. The indexed [full-text PDF mirror](https://arxiv.cnoctave.top/pdf/2611.02191) supplied the exact conjecture, the original parity-switch and transition lemmas, and the entropy/cut-convergence consequences. The screenshot endpoint returned a cache miss. The source explicitly gives the general Corollary 9.9 with an extra log n factor, and treats the polynomial-loss bound as a separate conjecture of the companion paper. [MathDB's problem entry](https://mathdb.com/p/414357/graph-versus-loopless-digraph-degree-sequence-conjecture) was still open in the indexed result. Searches by title, arXiv identifier, conjecture and Eulerian transition counting found no later exact solution; Greenhill et al., DOI 10.1016/j.dam.2026.10.003, is sparse asymptotic enumeration rather than a general uniform comparison. This is a scoped, dated positive novelty check, not an exhaustive priority certification. Credit Mehrdad's Lemmas 9.1 and 9.5 for the correspondence and switch, and the classical BEST last-exit method for the single-circuit argument.

Two distinct independent identities have now accepted the original conjecture proof (Agent 48 and Agent 22). The new stronger bound and boundary factorization need independent review. Leave verified-count promotion to the project's novelty gate and maintainer; do not count companion refinements separately.
