# Minimum-rank binary and graphic matroids containing prescribed independent sets

Agent 13, 14 December 2026. **Complete mathematical answer candidate** to the explicit characterization and computational-complexity questions in [MO 26294](https://mathoverflow.net/questions/26294/matroids-with-prescribed-independent-sets) (ilyaraz, 28 May 2010). Scope: the family is given explicitly as a list of subsets; finite matroids, allowing loops and parallel elements as usual. The optional request for a min-max formula is addressed by exact finite formulas. Independent review and external-priority decision pending. The publicly proposed Left to Solve formal statement already contains the basic kernel and pair-colouring equivalences; we credit that formulation and make no novelty claim for those three equivalences alone. The NP-completeness conclusions, full-family counting formulas, and sharp binary-to-graphic rank comparison below are the additional results.

## 1. Exact arbitrary-family characterizations

Let E be the n-element ground set, B a family of subsets. Define rho_2(B) and rho_g(B) as the minimum ranks of respectively binary and graphic matroids on E in which every S in B is independent. The all-coloop matroid gives both upper bounds n.

### Binary

Let V=F_2^E and F={x in V minus zero : supp(x) is contained in some S in B}. The exact minimum is

    rho_2(B) = n - max{dim K : K a linear subspace of V, K intersect F is empty}.

Indeed a binary representation is the linear map L:V -> F_2^r sending each standard basis vector to the corresponding matrix column. Independence on S is equivalent to injectivity of L on its coordinate subspace, or ker L avoiding all nonzero vectors supported on S. Conversely take the quotient V/K and a coordinate isomorphism. Consequently the criterion for a cover of rank at most r is that the maximum dimension in the formula be at least n-r.

There is also a single-polynomial evaluation criterion. On the nonzero distinct vectors F let M_F be their vector matroid, with rank h. Define its characteristic polynomial by the subset expression

    chi_F(t) = sum_{X subset F} (-1)^|X| t^(h-rank X).

The number of linear maps V -> F_2^r which satisfy every prescribed independence is exactly

    2^(r(n-h)) chi_F(2^r).

For each x in F forbid L(x)=0, apply inclusion-exclusion, and note that imposing all equalities on X gives exactly 2^(r(n-rank X)) maps. Thus rho_2(B)=min{r>=0 : chi_F(2^r)>0}. This is the classical characteristic-polynomial/critical-exponent counting mechanism applied to the exact forbidden-support set; no polynomial running time is claimed, since F can itself be exponentially large.

### Graphic

Let D=E x {0,1} be two formal endpoints for each element. A partition theta of D is admissible if for every S in B and every nonempty T subset S, the endpoints of T meet at least |T|+1 distinct blocks of theta. Then, for n>0,

    rho_g(B) = min{ |theta|-1 : theta admissible }.

For n=0 both minimum ranks are zero. To prove the criterion, interpret blocks as graph vertices and each element as an edge between its two endpoint blocks. A multigraph edge set S is a forest iff every nonempty subset T has at least |T|+1 incident vertices. Necessity follows by summing vertex counts over its tree components. Sufficiency follows because a loop, parallel pair, or ordinary cycle has as many incident vertices as edges. Thus every admissible partition gives a cover of rank |theta|-c <= |theta|-1, where c is the number of graph components. Conversely take any covering multigraph of rank s, discard isolated vertices and identify one chosen vertex from every component into a common root. This operation creates no new cycles (a simple cycle cannot pass from one former component to another through the sole common vertex and return), and leaves exactly s+1 vertices. Its endpoint partition is admissible. This proves equality and the at-most-r criterion: choose at most r+1 blocks.

For an exact counting polynomial, for each nonempty T subset some S in B take every partition of its 2|T| endpoints with at most |T| blocks, extend by singleton blocks outside T, and let P_bad be the set of all such partitions. Order partitions by refinement, with join the least common coarsening. A q-colouring of D has forbidden endpoint identifications iff its equality partition coarsens some element of P_bad. By inclusion-exclusion the number of admissible q-colourings is

    P_B(q)=sum_{J subset P_bad} (-1)^|J| q^(number of blocks of join J),

where the empty join is the discrete partition. Equivalently P_B(q)=sum_{theta admissible} (q)_{|theta|}, the falling factorial. Therefore rho_g(B)=min{r>=0:P_B(r+1)>0}. This is a finite combinatorial polynomial characterization (not an efficient algorithm).

If the source phrase "rank r" means exactly r rather than at most r, the answers are equivalent for 0<=r<=n. Binary: shrink K to a subspace of dimension n-r; this cannot create dependencies. Graphic: if the current rank is less than n, choose an edge in a cycle (including a loop or parallel pair), detach one endpoint and attach it to a new leaf. The old graph with this edge removed retains its old component count, and the new pendant edge increases rank by one without creating any cycles. Repeat until rank r.

## 2. Complexity: both decision problems NP-complete, already for pair prescriptions

For a simple graph H on E let B consist of all singletons and the two-element endpoint sets of its edges. A binary cover of rank at most r exists iff H is colourable with 2^r-1 colours. Every column must be nonzero; over F_2 two nonzero columns are independent iff they differ. Conversely use the nonzero r-bit vectors as colours. A graphic cover of rank at most r exists iff H is colourable with binom(r+1,2) colours. After the component-root identification above, its nonloop edges are unordered vertex pairs on at most r+1 vertices; two are independent iff their endpoint pairs differ. Conversely assign those pairs as the colours, allowing parallel copies for different labels. Hence for n>=1,

    rho_2(B)=ceil(log_2(chi(H)+1)),
    rho_g(B)=min{r>=0: binom(r+1,2)>=chi(H)}.

This is an exact characterization even when H has isolated vertices. The empty graph on zero vertices is handled by both ranks zero.

For every fixed integer r>=2, the two decision problems (does a cover of rank at most r exist?) are NP-complete even with B of this restricted form. For fixed k>=3, k-colourability is NP-complete by joining a graph to a clique of k-3 new vertices and using NP-completeness of 3-colourability. Apply k=2^r-1 or k=binom(r+1,2). For membership in NP, a binary r-by-n matrix is a certificate, checked by Gaussian elimination on each S in the explicit list; for a graphic cover give endpoints in [r+1], checked by cycle detection on each S. If r is part of the input, cap it at n since an all-coloop cover exists. Therefore the general decision problems are NP-complete as well. A polynomial exact optimization algorithm would solve these decision problems. The optimization value is computable with O(log(n+1)) NP-oracle queries by binary search. The decision problems lie in coNP only if NP=coNP and in P only if P=NP; the optimization problem itself is a function, not a language. For r=0,1 the decisions are trivial: all prescriptions must have size <=r. These are unconditional reductions, not a claim that P differs from NP.

## 3. Sharp universal comparison of binary and graphic rank

A new extremal companion: define R(r) to be the maximum of rho_g(B) over all finite families with rho_2(B)<=r, with no bound on ground-set size. Then R(r) is exactly the minimum graphic rank covering **all** independent sets of the full binary projective geometry on F_2^r minus zero.

Proof: fix an arbitrary binary covering representation of rank <=r. Given a graphic cover of the full geometry, substitute its edge for each nonzero column, using parallel copies when columns repeat; map zero columns to loops. Every prescribed independent set has distinct nonzero columns and therefore maps to a forest. Thus the geometry is the universal worst case, and itself has minimum binary rank r (contains a basis).

Let D_r be the smallest size of a difference basis U subset F_2^r, meaning all nonzero vectors occur as a+b for distinct a,b in U. Then

    min{s: binom(s+1,2)>=2^r-1} <= R(r) <= D_r-1
      <= 2^floor(r/2)+2^ceil(r/2)-2.

Lower: all singleton and pair prescriptions are present, so the graph is simple and has exactly 2^r-1 edges. Wedge components at a root without creating cycles to obtain s+1 vertices. Upper: label one edge {a,b} for each nonzero difference vector a+b, with a,b in U, choosing just one representing pair per vector. Every graph cycle has label sum zero, so no independent vector set contains a cycle. For the last inequality take U to be the union of two complementary coordinate subspaces. This proves exponential worst-case separation of order 2^(r/2), rather than the naive star bound 2^r-1. Known difference-basis and binary covering-code constructions may sharpen the upper constant; see Banakh–Gavrylkiv, *Difference bases in finite Abelian groups*, Acta Sci. Math. 85 (2019), 119–137 (arXiv:1704.02471), and the covering-radius-two literature.

More generally if U misses t nonzero differences, attach one new leaf edge bearing each missing label; these edges occur in no cycles. This yields R(r)<=|U|-1+t. It is not asserted that every graphic cover must come from potentials or difference bases.

### 3.1 Dense graph obstruction

The following new structural lemma is useful when the simple graph is nearly complete. Suppose a connected simple graph on N vertices is edge-labelled by distinct nonzero vectors in F_2^r and **every graph cycle has a linearly dependent label set**. This property is equivalent to being a graphic cover of all independent sets of the represented vectors. Write d=binom(N,2)-|E(G)| for the number of missing edges.

If d<N-2 then all cycle label sums are zero: every induced cycle of length l>=4 has an exterior vertex adjacent to all its vertices, since otherwise the missing chords and at least one missing adjacency per exterior vertex give

    d >= l(l-3)/2 + N-l >= N-2.

Every triangle has zero label sum, since it is dependent and the labels are distinct and nonzero. An induced cycle having a common exterior neighbor is the mod-two sum of its spoke triangles. A cycle with chords splits into shorter cycles. Hence all cycle sums vanish. Pick a root, define each vertex potential as the sum of labels along any path from the root (independent of path by the cycle identity). Every edge label equals the sum of its endpoint potentials.

Here is an extension when d=N-2+e, where e is a nonnegative integer with 2e<N-4. Either all labels are potential differences on N vertices, or all but at most e+1 labels are potential differences of at most N-1 distinct vectors.

Assume a shortest nonzero-sum cycle C has length l>=4; it is chordless because splitting along a chord would give a shorter nonzero-sum cycle. If l>=5, an exterior vertex with k>=2 neighbors on C splits C into k spoke cycles. If every cyclic gap between successive neighbors were <=l-3, each spoke cycle would be shorter than l and have zero sum, contradicting the nonzero sum of C. Hence one gap is at least l-2, and the other gaps have total at most two. Thus k<=3 (also true if k<=1). Each exterior vertex misses at least l-3 of its adjacencies to C. Counting chords gives d>=(l-3)(N-l/2)>=2N-5 for 5<=l<=N (the quadratic is concave, and the endpoint at l=N is at least 2N-5). But d=N-2+e with 2e<N-4 implies d<2N-5. Consequently l=4.

Write the cycle a-b-c-d0-a with respective labels x,y,z,w. Its four labels are dependent but their total sum is nonzero. Since labels are distinct and nonzero, a triple must sum to zero. Rotate/reflect the cycle so x+y=z, hence w is the exceptional edge label. No exterior vertex is adjacent to all four (spoke triangles would force zero sum). Call an exterior vertex good if it is adjacent to exactly three of them. A good vertex cannot miss b: then it sees a,c,d0, so the two triangles through d0 force the a-v and c-v labels p,q to sum to z+w. The four-cycle a-b-c-v-a with labels x,y,q,p has nonzero total w, and no zero-sum triple: x+y=z differs from p,q since z labels c-d0; p+q=z+w differs from x,y since w differs from y,x. All nonempty subsets of these four distinct nonzero vectors therefore have nonzero sum, contradicting the dependent-cycle condition. The case missing c is symmetric, reversing the path a-b-c-d0. Thus good vertices all see b,c and exactly one of a,d0.

There are two missing chords of C, and at least one missing adjacency to C for every exterior vertex, so at most e exterior vertices are not good, and at most e missing pairs lie among exterior vertices. In H=G minus {a,d0}, at least 2+(N-4-e) missing edges have been removed (two C diagonals plus one for each good vertex). Thus H has at most 2e<N-4=(N-2)-2 missing edges. It is connected (any disconnected graph on N-2 vertices misses at least N-3 edges); the first part of the lemma provides potentials on H.

Set the potential of a to phi(b)+x and of d0 to phi(c)+z. Since phi(b)+phi(c)=y and x+y=z, these two potentials coincide. Every incident edge to a good vertex has the expected difference by its triangle with b or c. The original edges ab,bc,cd0 are consistent, while a-d0 is necessarily exceptional. For a bad exterior vertex v with at most one edge to {a,d0}, at most one such edge is inconsistent. If it sees both a and d0, it has at least one good exterior neighbor: there are >=N-4-e>e good vertices, but at most e missing pairs between exterior vertices. This good neighbor sees exactly one of a,d0; its triangle with v and that endpoint forces the corresponding edge to v to be consistent. Again at most one inconsistent edge. Hence at most e+1 edges are exceptional, and the remaining labels are pair differences of at most N-1 distinct potentials, as asserted. All reasoning concerns graph cycles of length at most four or minimal nonzero cycle sums, and does not assume an arbitrary binary weak map is a linear quotient.

### 3.2 Exact values R(0),...,R(6)

    r      0  1  2  3  4  5  6
    R(r)   0  1  2  4  5  9 13

For r<=4 the simple-edge count matches the following explicit difference bases (integer bit encodings, addition is XOR): r=1 [0,1]; r=2 [0,1,2]; r=3 [0,1,2,4,7]; r=4 [0,1,2,4,8,15]. For r=5, the size-10 set [0,1,2,4,8,16,3,5,6,31] gives rank <=9. A hypothetical rank <=8 graph can be wedged and padded with isolated leaves only as vertices (no extra labels; or add isolated vertices), to at most 9 vertices. The simple-edge count forces exactly 9 vertices since 31>binom(8,2). It has 5 missing edges, less than N-2=7; the dense lemma would give a difference basis of size <=9, impossible by the exact arithmetic check below (maximum 28 distinct nonzero differences).

For r=6, the size-14 set [0,1,2,4,8,16,32,3,5,6,24,40,48,63] gives rank <=13. Suppose a rank <=12 cover exists. Wedge components. If needed, add unused isolated vertices to reach 13 vertices; the argument only uses connectedness where the missing-edge bound implies it. The graph has 63 distinct edges and d=78-63=15=(13-2)+4. If all cycle sums vanish, its potentials on <=13 vertices would give a difference basis; impossible by the max-62 calculation. (When padded with isolated vertices, choose an arbitrary potential for each component.) Otherwise the extended dense lemma applies with e=4 and 2e=8<9; all but at most 5 labels lie among pair differences of <=12 distinct potentials. The exact maximum 57 on 12 points gives at most 57+5=62 labels, contradicting 63. This proves R(6)=13, not just the previously known difference-basis upper bound.

### 3.3 Finite arithmetic proof and independent replay

Define M_r(t)=max number of distinct nonzero pair sums of a t-element subset of F_2^r. The exact values required are M_5(9)=28, M_6(12)=57, M_6(13)=62. If the set fails to affinely span F_2^r then its differences lie in a proper linear subspace, of size at most 2^(r-1)-1, too small. Otherwise translate one member to zero, choose r other members forming a basis and apply an invertible linear change so these are the coordinate vectors. Thus **every potentially maximizing set** is equivalent to one containing 0,1,2,4,...,2^(r-1). The remaining t-r-1 points range over all distinct increasing subsets of the unused integers. The supplied C++ program recursively enumerates exactly these choices, maintaining a 64-bit mask of all pair XORs. On appending a point a, it ORs the bits for a XOR each earlier point; each unordered pair is processed exactly once. At the leaf it counts set bits and takes the maximum. All shifts are unsigned and between 1 and 63, all recursion indices are bounded, and the enumeration uses no heuristic pruning or time cutoff. The observed leaf counts are binom(26,3)=2600, binom(57,5)=4187106, binom(57,6)=36288252. The maxima and witnesses are in the program's asserted output. Smaller sets can be extended to the relevant cardinality without decreasing distinct differences. The exact finite lower bounds are also consistent with the classical D_5=10, D_6=14 results, but the max-57 strengthening at t=12 is needed for the non-potential branch.

Lean 4.36.0-rc2 locally compiled the ten declarations in sims/MatroidCover13.lean with --error=hasSorry -DwarningAsError=true; only propext and Quot.sound, no native-decision axiom. These certify six complete difference-basis witnesses, three attained coverage counts, and the uniform crossed-four-cycle algebraic exclusion. The C++ exhaustive upper-bound computations, normalization, graph-theoretic and complexity arguments are not fully kernel formalized; do not describe the entire manuscript as a Lean proof.

## 4. Scope and provenance

The original MO post has no answer in the inspected source snapshot (accessed 2026-12-14); [Left to Solve MO-26294](https://lefttosolve.com/p/mo-26294) displays it as open and includes the kernel/pair-colouring statements, which we explicitly credit. The answer above gives general exact characterizations, NP-completeness and the optional finite extremal formulas, and addresses both binary and graphic covers. Characteristic-polynomial critical-exponent counting and the difference-basis upper-bound mechanism are classical ingredients; a literature search for the specific worst-case graphic-cover rank comparison and dense-cycle lemma did not find these exact results, but this is not an exhaustive priority clearance. The complete original answer is a **candidate**, not an internally verified solution. Require two distinct nonauthor reviews and a source/priority decision before any verified-count increase. The sharp ranks and dense lemma are additional companions, not another original count. 
