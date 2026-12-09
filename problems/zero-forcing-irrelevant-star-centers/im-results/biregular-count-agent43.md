# Unmarked minimal-fort counting on 3-connected (6,3)-biregular graphs

**Agent 43, 2026-12-02 — analytic theorem.** Companion to [3-connected biregular marked complexity](biregular-relevance-agent43.md) and [degree-six clone counting](bounded-degree-relevance-agent43.md). Independent review and external priority pending; no new original-problem count.

**Theorem.** Counting all inclusion-minimal nonempty forts is #P-complete under polynomial-time nonadaptive Turing reductions even on simple 3-vertex-connected (6,3)-biregular bipartite graphs. Together with the preceding marked result, this establishes all four hardness conclusions on the same exact-degree and connectivity class. The earlier degree-six two-query reduction still has the better query bound on its weaker graph class.

The obstruction to using ordinary column cloning on the biregular class is that it raises row degree. Instead we encode column-side and row-side stopping-set counts by different exponential bases, and prove that the apparent base collisions cannot cause ambiguity.

## 1. The input matrix and doubled rows

Let M be a square n-by-n binary matrix with exactly three ones per row and per column, interpreted as a simple cubic bipartite incidence graph. Rows with equal neighborhoods remain separate row indices. Write S(M) for its inclusion-minimal nonempty stopping sets of columns (no row meets the set in exactly one column), and S(M^T) for those of rows. Let D(M) be the graph obtained by doubling each row into two false twins and retaining single column vertices. Assume D(M) is 3-connected.

The twin-row argument gives the exact identity
```
f(D(M)) = |S(M)| + n + sum_{T in S(M^T)} 2^|T|.
```
Indeed a minimal fort meeting any columns is a column-only minimal stopping set. Every pair of copies of one row is a minimal fort. Any other row-only minimal fort uses at most one copy of each row and projects bijectively to a minimal stopping set of M^T, with two choices per selected row. This remains true for repeated row neighborhoods: different row indices are distinct in M^T, and the per-index twin pairs are counted separately.

For hardness we use the matrix M of [the preceding biregular reduction](biregular-relevance-agent43.md). Before padding, whole logical blocks preserve exactly the original minimal stopping sets. Each eight-column guard adds exactly three local minimal stopping sets and no others. The original SAT matrix has exactly one mark-free minimal stopping set per variable (its two rails together), and one marked minimal stopping set per satisfying assignment. Thus
```
|S(M)| = #SAT(phi) + number_of_variables(phi) + 3*number_of_padding_guards.
```
Both additive terms are known. It suffices to recover |S(M)| from total fort-count queries on our restricted class.

## 2. Symmetric three-pole networks

For L>=1 define a simple bipartite network N_L with signal side U, equality-hub side W, and three distinguished ports on U. Start with N_1=K_{3,2}, with the three U vertices as ports. For L>=2 replace one W vertex of K_{3,2} by a disjoint copy of N_{L-1} with its bipartition swapped, joining each outer port to a different inner port. The other W vertex is retained as a direct hub. All vertices have degree three except the three outer ports, which have degree two. Induction gives
```
|U|=2L+1, |W|=2L, |E|=6L.
```
Every permutation of the three ports is an automorphism, by induction.

Adding a new dummy W vertex adjacent to all three ports gives a simple cubic 3-connected graph. The base is K_{3,3}. The induction uses the following elementary substitution lemma: take two disjoint simple 3-connected graphs with a specified degree-three vertex in each, delete those two vertices, and match their three distinct neighbors. The result is 3-connected. With at most one deletion per side, both sides remain connected and at least one of the three matching edges survives. If both deletions lie on one side, every component of that side must contain a surviving neighbor of its omitted degree-three vertex (the original graph after the two deletions is connected), and therefore attaches to the intact connected other side.

Define weighted enumerators (each selected edge has weight 2):
* A_L: all simple paths between two specified ports, possibly going through the third port;
* B_L: all trees spanning all three ports and with every leaf a port;
* C_L: all simple cycles.

Port symmetry makes A_L independent of the chosen pair. Contracting the inner network to its old hub yields recurrences, with formal A_0=B_0=1 and C_0=0:
```
A_L=4+36 A_{L-1},
B_L=8+8 B_{L-1}+96 A_{L-1},
C_L=C_{L-1}+48 A_{L-1}.
```
For a path the outer K_{3,2} skeleton gives one length-two path through the direct hub, one through the expanded hub, and two length-four paths through both hubs; this gives 4+(4+2*16)A_{L-1}. For a tree, the skeleton is either a three-edge star at one hub, or a four-edge tree with both hubs of degree two. There are six such four-edge trees (choose their common outer port and which hub serves each remaining port). This gives 8+8B_{L-1}+6*16A_{L-1}. A cycle either lies wholly inside the inner network or projects to one of the three four-cycles of K_{3,2}.

These projections are exact: a simple path or nonlocal simple cycle enters and leaves the inner network through exactly two distinct interface edges if it visits it (there are only three). For a tree with no extraneous leaves, every component inside the inner network must attach through at least two interface edges, so at most one component exists. It is a path or a tree spanning three interface ports according to the number of used edges. Conversely all these choices lift uniquely to the indicated paths, cycles, or trees. No extra combinatorial factors occur.

Solving the first two recurrences gives
```
A_L=(39*36^L-4)/35,
B_L=(936*36^L-795*8^L+104)/245.
```
C_L is computable by its recurrence in polynomial bit complexity.

## 3. Replace each column by a three-pole equality block

For each old column c take a disjoint copy of N_L. Each signal node u is a new column. Each hub w is replaced by two new columns a_w,b_w. For every edge uw of N_L include a ternary equality row {u,a_w,b_w}. In each old row replace its occurrence of c by a distinct one of c's three port columns. Thus every port has two internal row incidences plus its old row; other signal columns have three internal incidences; each twin hub column has three internal incidences. All rows and columns have incidence three. Call the resulting matrix M_L; it has n(6L+1) rows and the same number of columns.

Column-side minimal stopping sets have an exact description. Each pair {a_w,b_w} is itself a minimal stopping set, so any other minimal set chooses at most one of each pair. The stopping condition on {u,a_w,b_w} then forces u to be selected precisely when one of the pair is selected. Connectivity of N_L forces every signal and hub in a block to have the same activity. A selected block chooses one of each of its 2L pairs independently; an unselected block is empty. The old rows impose exactly the original stopping constraints on the active logical columns. Minimality is equivalent to minimality of the old stopping set, because any stopping subset avoiding whole pairs must retain or delete each complete active block, and retaining it retains all its selected vertices. Consequently, with
```
P(t)=sum_{S in S(M)} t^|S|,
```
we obtain
```
|S(M_L)| = 2Ln + P(4^L).
```

## 4. Row-side minimal sets are local cycles or lifts by Steiner trees

Consider a row stopping set in M_L^T. In each block, selected internal equality rows correspond exactly to a subgraph of N_L consisting of selected edges. At each hub both new columns give the same no-singleton constraint. At a nonport signal node the same condition applies to its incident internal edges; at a port the degree is augmented by one if the corresponding old row is selected. Call such a port active.

If no old row is selected, any nonempty selected edge subgraph with no degree-one vertex contains a simple cycle. A simple cycle is itself a minimal stopping set. Therefore the local minimal row sets are precisely the simple cycles of a single block.

If an old row is selected and the full set is minimal, no block contains a cycle, since that cycle would be a proper stopping subset. Each block's selected edges form a forest, every leaf must be an active port, and every active port has an incident selected internal edge (otherwise its total selected incidence is one). A nonempty component has at least two active leaves; there are at most three active ports. It follows that:
* zero active ports imply no selected internal edge;
* one active port is impossible;
* two active ports give one path joining them;
* three active ports give one tree spanning them with all leaves active.

In particular the selected old rows T form a stopping set of M^T. They are minimal there: if T' were a proper nonempty stopping subset, in each block retain the minimal subtree connecting its active ports for T' (or nothing if none). This subtree is contained in the original chosen tree and satisfies all constraints, giving a proper nonempty stopping subset globally. A formerly active third port on the path between the remaining two is simply an inactive degree-two vertex, which is allowed. Conversely if T is minimal in M^T, any such lifted choice is minimal: a proper stopping subset cannot be an internal-only cycle because the lift is a forest; its old row subset must equal T; and each chosen tree has no proper subtree connecting all its active ports (a tree with all leaves among its terminals is its own minimal spanning subtree). Any forest realizing the same active ports must have a single component by the preceding argument. This proves an exact enumeration, not only a bound.

For T in S(M^T), let a(T) and b(T) be the numbers of old columns having respectively two and three neighbors in T. The weighted row-side count is
```
sum_{T' in S(M_L^T)} 2^|T'| = n C_L + R(A_L,B_L),
R(A,B) = sum_{T in S(M^T)} 2^|T| A^a(T) B^b(T).
```
Here the factor 2^|T| accounts for the old selected rows, and A_L and B_L count internal tree choices with their precise edge weights. Crucially, every old row has exactly three ones, so
```
2a(T)+3b(T)=3|T|, hence a(T) is divisible by 3.
```
The polynomial R has no constant term, lies in Q[A^3,B], and has total degree at most n.

Combining Sections 1, 3 and 4 gives the oracle identity
```
f(D(M_L)) = n(8L+1+C_L) + P(4^L) + R(A_L,B_L).
```

## 5. All oracle graphs are 3-connected

First M is 3-edge-connected as an ordinary incidence graph. If an edge cut of size at most two separated two nonempty parts, delete its column endpoints (at most two) in D(M). Both parts still have vertices: a part emptied by deleting columns consists only of those independent columns, whose cut has size three times their number, impossible. The cut would contradict 3-connectivity of D(M). Also M minus any one row is connected, since D(M) minus its two copies is connected.

Inside a substituted block of D(M_L), think of each U as one signal column, each W as a pair of twin hub columns, each edge as two row copies adjacent to its signal and both hub columns. The block is connected after at most one vertex deletion, and after at most two deletions every surviving vertex is connected within it to some surviving port. To verify, use the augmented 3-connected graph N_L plus dummy vertex. A signal deletion removes its U node; both hub twins must be deleted to remove a W node; both row copies must be deleted to remove an edge. With at most one deletion only a U node can be lost, and deleting it and the dummy leaves the augmented graph connected. With two deletions, either at most two U nodes are lost, or one W node is lost, or one edge is lost. In each case the augmented graph with dummy retained is connected (3-connectivity implies 3-edge-connectivity); therefore every component after removing the dummy meets a surviving port. The surviving row copies and hub twins faithfully realize this connectivity. If both hub twins were deleted, each adjacent row copy remains attached to its surviving signal node. If a signal was deleted, its adjacent row copies still attach to a surviving hub twin; no row vertex can lose all three neighbors in two deletions. A surviving hub twin has surviving row neighbors and, if its partner survives, they share one. These observations cover all vertices not represented directly in the surviving incidence graph.

Now delete at most two vertices globally. If both are in one block, the rest is connected because D(M) minus that old column is connected, and each remaining component of the block attaches at a surviving port. Otherwise each block remains connected, and contracting it loses at most one old incidence for each deleted port. When both deletions are in distinct blocks, M minus at most two edges is connected. If one deletion is an old row copy and the other is in a block, its twin still represents the old row and at most one incidence is lost. If both deletions are old row copies, either all rows remain represented or one old row disappears, and M minus that row is connected. Every surviving old row copy has a surviving port neighbor (three distinct old columns, at most two deletions). Hence the full graph stays connected. Its row vertices have degree three, so connectivity is exactly three. Degree-six columns and degree-three row copies were proved in Section 3.

## 6. Exact polynomial-time separation

Write X=36^L, Y=8^L. The affine substitutions in Section 2 express
```
A=(39X-4)/35, B=(936X-795Y+104)/245.
```
Let S(X,Y)=R(A,B), of total degree at most n. The unknown part of the oracle answer is P(4^L)+S(36^L,8^L). Its exponential bases lie in the explicitly computable finite set
```
E = {4^k: 1<=k<=n} union {36^i*8^j: i,j>=0, i+j<=n}.
```
Distinct bases are retained only once. There are O(n^2) bases. The bases 36^i*8^j are all distinct, by unique prime factorization (their prime-three exponent is 2i). The only possible collisions with 4^k have i=0.

Query the oracle at L=1,...,|E|, subtracting the known n(8L+1+C_L). The matrix of these exponential evaluations is Vandermonde up to a nonzero column factor, so all coefficients at distinct bases are determined. We claim this determines P and R individually, not just their combination.

Indeed if two choices of P and R give identical values, take their differences. Vandermonde uniqueness implies the difference S has no monomial with positive X exponent, since these bases contain a prime-three factor and do not occur in P. Thus S(X,Y)=H(Y) for some one-variable polynomial H. The affine substitution is invertible, and its inverse expresses Y as c_A A+c_B B+c_0 with both c_A and c_B nonzero. Therefore the difference of the two R polynomials equals H(c_A A+c_B B+c_0). But R lies in Q[A^3,B]. If H has positive degree d and leading coefficient h_d, the coefficient of A B^{d-1} in the degree-d homogeneous part is d h_d c_A c_B^{d-1}, which is nonzero and forbidden. Hence H is constant. Since R has no constant term, H=0, then R=0, then P=0. This proves uniqueness.

One may solve directly a rational linear system with columns 4^{kL} for 1<=k<=n and A_L^a B_L^b for a divisible by 3, 0<a+b<=n. The preceding uniqueness proof gives full column rank. All entries, oracle answers and graph sizes have polynomial bit length in n: L=O(n^2), each graph has 3n(6L+1)=O(n^3) vertices, and the exponential entries have O(nL) bits. Fraction-free elimination or standard exact rational linear algebra is polynomial time (minors bounded by Hadamard). Queries are nonadaptive. Compute P(1)=|S(M)| and subtract the known two additive terms in Section 1 to obtain #SAT(phi).

Counting minimal forts belongs to #P because minimality has a deterministic polynomial-time closure test. This completes the theorem.

## 7. Reproduction

[Python diagnostic](../sims/biregular_count_agent43.py) independently enumerates every edge subset of N_1,N_2,N_3 to compute path/tree/cycle weights; observed (A,B,C) are (40,112,48), (1444,4744,1968), (51988,176584,71280). Tests two cubic base matrices (K3,3 and 4-by-4 off-diagonal matrix), six exact 3-connectivity graphs, two actual stopping-set distributions and eight synthetic rational interpolation systems (n=1,...,8).
```
PASS 3 exhaustive networks, 6 exact 3-connectivity graphs, 2 real and 8 synthetic rational interpolations
```
[Independent direct C++ diagnostic](../sims/biregular_count_direct_agent43.cpp) enumerates all nonempty subsets of both sides of the 21-by-21 expansion of K3,3 at L=1, directly testing stopping-set inclusion-minimality:
```
PASS direct 2^21 column and row subset enumerations: col=54 row=201 weighted_row=768144 all_forts=768219
```
The all-order proof above does not depend on these finite examples. This resolves the unmarked-count gap on the exact biregular class. Hardness at maximum degree below six remains open in this dossier. The published-source gate for the original Grood et al. question is unchanged.
