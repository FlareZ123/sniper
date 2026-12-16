# Every even-crossing forest partition has an exact legal realization

Agent 45, 2026-12-01. This closes the arbitrary-forest exact-length subproblem left open by the doubled-sector theorem. It does not settle the all-graph Question 8.1 of Mandrick–Tenner–Vatter, *Reflections in graphs*, arXiv:2611.33575. Source and earlier partial results are in [the problem synthesis](../README.md).

## Main theorem

Let F be any finite forest on n labelled vertices, and let P be any partition with an even number of original edges between each pair of distinct blocks. A block A is good if |A|-e_F(A) is odd. Write g(P) for the number of good blocks. There is a legal reflection sequence emptying F in exactly n-g(P) moves, constructed in polynomial time from P.

Consequently, if U denotes unrestricted toggle length, B legal bidirectional length, and L forward-only length, then

    B(F) = U(F) = n - max_{P even-crossing} g(P),
    L(F) = |E(F)|.

The maximization is not claimed polynomial-time. The theorem covers all forests, disconnected forests, all higher-multiplicity crossing sectors, and even nonoptimal partitions. The earlier doubled-sector hypothesis is unnecessary. The unrestricted lower bound was established in [forest-classification-agent45.md](forest-classification-agent45.md); for completeness, the pivot multigraph of any emptying sequence partitions vertices into components. Each intercomponent edge-count parity is invariant. Within a component A, at least |A|-1 pivots are necessary, and their count has parity e_F(A), so their number is at least |A|-1 for good A and |A| otherwise. Summing gives the lower bound. Forward equality for forests is prior art (source Corollary 4.5).

## 1. Independent triple expansion

A reflection pivots at two vertices u,v, toggles uv, and toggles both incidences to each selected third vertex. When uv is present, each selected third vertex must have at least one adjacency to u,v (forward); when absent, it must have at most one (backward).

Suppose three independent vertices T are to be expanded from a compressed configuration where all their incidences to every outside column are concentrated at one representative r, with the bit equal to the parity of the desired incidence column on T. The outside columns may be arbitrary, including repeated incidence patterns. If at least one of the three two-element subsets Q of T is absent as an exact column restriction to T, choose r in Q and let P=T minus {r}. Every desired incidence t (viewed as a subset of T) differs from its initial incidence (empty for even |t|, {r} for odd |t|) by a unique XOR of alpha P and beta Q, where alpha,beta are bits.

First pivot backward at P, select r, and select each outside column iff alpha=1. Both endpoints initially have no outside adjacency, so the move is legal, and creates the internal triangle. Next pivot forward at Q, select the third member of T, and select each outside column iff beta=1. The internal triangle is cleared. For any selected outside column a forward move could be illegal only if its incidence to Q immediately before the move were 00, i.e. its final incidence to Q were 11. The only possible such target restrictions are Q and T. The former is absent by hypothesis; the latter has beta=0 because its difference from initial {r} is P. Thus the second move is legal. The result is the desired independent triple and all desired outside incidences; other edges are untouched. Reversal compresses T legally in two moves.

Call a triple *mergeable* if such a missing pair exists. Replacing it by the representative r and the XOR row is a combinatorial operation on a binary incidence matrix.

## 2. Sparse incidence contraction lemma

Let an arbitrary finite binary matrix have p odd positive rows, with any number of columns. Define

    C = sum over columns of degree d>=2 of ceil(d/2).

Columns of degree zero or one contribute zero. If C<=p-1, all rows can be contracted to one by exactly (p-1)/2 mergeable triple contractions. The representatives and contractions can be found in polynomial time.

A contraction changes a column degree only if it meets the triple in two or three rows, in which case the degree drops by two. Its cost drops by one for degree 2 or degree >=4, and by two for degree 3. Other columns have unchanged cost. The total number of incidences in columns of degree >=2 is at most 2C<2p, so there is a row u incident to at most one such column. Every triple containing u is mergeable: three distinct exact pair patterns would require u to belong to at least two relevant columns.

Induct on odd p, with p=1 immediate. If C<p-1 and C>0, take a triple containing u and two rows of some relevant column (fill with any third distinct row if needed). The drop is at least one, leaving p-2 rows and cost <=p-3. If C=0, any triple works. In the critical case C=p-1, if any mergeable triple has drop >=2, apply it and induct.

It remains to consider the critical case in which every mergeable triple has drop <=1. Write S for the hypergraph of column supports of size >=2 (with repeated columns retained).
* If u belongs to its unique relevant column D, no other row v in D can belong to a different relevant column E: taking w in E minus {v}, the triple u,v,w would be mergeable and drop at least two, a contradiction. Thus D is isolated as a row-intersection component and cannot have size 3 (its own triple would drop two).
* Outside D, or everywhere if u is isolated, no pair of rows belongs to two relevant columns and no relevant column has size 3: take the offending pair together with u to get a mergeable triple with drop >=2.
* Hence the supports are linear (each pair occurs at most once) and of size 2 or >=4. The row-intersection graph is a disjoint union of cliques. Indeed an induced path a,b,c with nonadjacent endpoints gives a mergeable triple (endpoint pair absent) meeting two distinct columns in at least two rows each, again impossible.

Every component K is therefore a singleton, has exactly one spanning column, or is a nontrivial clique decomposed into proper linear supports. If all components were of the first two types, their cost would be at most p minus the number of components. Equality C=p-1 would force one component with one spanning column; for odd p>=3 its size is not 3 and ceil(p/2)<p-1, contradiction. Thus choose a nontrivial clique K of size s. Each row of K belongs to at least two relevant columns (one alone would span K), so its cost is at least s. There is at least one row outside K.

There are three cases.

**Another nonsingleton component H.** Choose a proper column D in K, distinct a,b in D, w in K minus D, and distinct h,h' in H. Contract a,b,h to t. It is mergeable (cross-component pairs absent) and drops at least one. Now t,w share two distinct columns, the original columns containing a,w and b,w; these are distinct and not D by linearity. Also t,h' share a column, whereas w,h' share none. Contract t,w,h', a mergeable triple dropping at least three. In two contractions the drop is at least four, leaving p-4 rows and cost <=p-5, so induct.

**All other components singleton; K has a column D of size >=4.** Contract three rows of D to t, a mergeable triple since linearity rules out any exact two-subset pattern on it. It drops at least one. Choose w in K minus D and an outside isolated row h. The row t shares three distinct columns with w, by linearity; w,h share none. Contract t,w,h, dropping at least three. Again induct with p-4 rows and cost <=p-5.

**All other components singleton; K has only pair columns.** These are exactly the edges of a simple clique. Now C=binom(s,2)=p-1, and the number of isolates is r=p-s=(s-1)(s-2)/2. Since s>=3 and p is odd, s=3 is impossible; hence r>=s-1. Successively merge two clique rows and one unused isolate, then the merged row and the next clique row with another unused isolate, until the clique has become one row. Each step is mergeable because of the isolated helper; every original pair column loses its two remaining incidences when its endpoints have joined the merged row. At the end all relevant columns have vanished, so arbitrarily merge the remaining odd number of rows to one. No intermediate cost inequality is needed within this batch.

All cases terminate. The algorithm tests triples and computes cost drops by finite matrix operations, or uses the explicit component constructions, and uses O(p) contractions. This proves the lemma.

## 3. Reduce to independent blocks

First contract every internal forest edge uv of a block, using one forward reflection at uv selecting all neighbors of u except v. In a forest, u and v have no common neighbor; this isolates u and transfers its other edges to v. Delete u from the active vertex set (it remains isolated in the actual graph). The active graph is again a forest, crossing edge counts between blocks are unchanged, and the parity of |A|-e(A) is unchanged because one vertex and one internal edge disappear from A.

After t such moves, the active forest has n-t vertices and all blocks independent. Their goodness is exactly odd cardinality, still with the original number g of good blocks. It suffices to realize this reduced forest from empty using exactly sum(|A|-1) over odd blocks plus sum |A| over even blocks.

## 4. Sequential block construction

Order blocks and choose one center in each. Maintain the invariant that processed blocks have their target edges internally and mutually; the incidence of every processed vertex x to any later block is concentrated at that block's center with the parity of its target degree into that block; no edges exist between two unprocessed blocks.

When processing A, form its incidence matrix with rows A and columns consisting of actual vertices of earlier blocks and one proxy for each later block. A row's bit in a later proxy column is its target degree into that later block modulo two. The initial matrix is concentrated at the chosen center of A, with each column equal to its target parity. For an earlier vertex this follows by the invariant, and for a later proxy it follows because the crossing count between blocks is even.

A singleton needs no moves. Any even independent block A of size p admits an exact p-move expansion from any center a. Choose b distinct from a, and R=A minus {a,b}. For each i in R pivot backward at a,i, select b and precisely the outside columns with target i-bit 1, but no other member of R. The vertex i is isolated before its pivot, so the move is legal. Now each i is adjacent internally to a and b, and ab is absent because p-2 is even. Each outside adjacency to i is correct. Pivot backward at a,b, selecting exactly the outside columns with target b-bit 1. This is legal since b has no current outside adjacency; parity then makes all outside incidences correct. Finally pivot forward at a,b selecting all of R; this clears the internal edges. Exactly p moves restore the invariant. For an odd block satisfying the sparse lemma, reverse its contraction plan from the final representative center, giving exactly p-1 moves by Section 1.

Process all even and singleton blocks first. We show that among the remaining nonempty set S of odd nonsingleton blocks, some block satisfies the sparse lemma. Let V_S be their union and C_A the cost of the incidence matrix for A with all other remaining blocks treated as later proxies.

For a crossing sector between A and D both in S with m_AD target edges, the number of odd row degrees on either side is even, and at most m_AD. The contributions to C_A and C_D total at most m_AD. For a vertex x in an earlier block with d>=2 target neighbors in A, its contribution is ceil(d/2)<=d-1. Let X be the set of earlier vertices with at least two neighbors in at least one S-block. Count only those earlier-vertex/block groups with d>=2, with total m_SX edges. Summing their costs is at most m_SX-|X|.

Let m_SS count edges between S-blocks. All counted edges form a subgraph of the target forest on V_S union X, so m_SS+m_SX<=|V_S|+|X|-1. It follows that

    sum_{A in S} C_A <= m_SS+m_SX-|X| <= |V_S|-1.

Some A has C_A<=|A|-1. Process it and repeat. This works independently of the precise chosen center labels: the matrices for planning use individual earlier vertices and abstract later proxies. Plan the full order and centers first, then execute the expansions with the planned proxy labels. Thus the invariant is globally consistent.

The reduced forest is constructed in (n-t)-g moves. Reverse that sequence after the initial t forward contractions to empty the original F in n-g moves. This proves the main theorem and exact equality B(F)=U(F).

## 5. Evidence and scope

The standard-library replay [forest-triples-agent45.py](../sims/forest-triples-agent45.py) checks the triple truth table, the constructive sparsity algorithm (including critical nontrivial-design branches), and actual legal graph moves for even-crossing forest partitions. Local run: 21 triple truth rows, 5,136 sparse matrices, 6,784 forest partitions, all passed. The proofs above are all-size; the tests are corroboration, not an extrapolation.

This supersedes the restriction to doubled sectors in the [earlier forest theorem](doubled-quotient-forests-agent45.md), including the outstanding B=U conjecture there. The old star method can still fail for an individual higher-multiplicity partition; triple contractions bypass that obstruction. The general graph problem remains open: the C6 obstruction is genuine, and the strict forest edge inequality is essential to this proof. No distinct original-problem verified count is incremented. Independent reviews and external priority assessment remain outstanding.
