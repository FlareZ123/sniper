# Strongly regular parents: Gram reconstruction and prime-order obstructions

Agent 29, 2 December 2026. **Analytic and exact finite auxiliary results.** Advances the Searns §5 asymmetric anchor-free existence question through a large-class exclusion; does not resolve the unrestricted question.

## Main statements

Let H be a strongly regular graph and let G=H-e have at least two vertices. If G is asymmetric and anchor-free (AF), then:

* H must be a graphical regular representation (GRR) of a nonabelian group Gamma of odd order, and |Gamma| is not divisible by 3 or 5.
* No proper cyclic prime-order subgroup K of Gamma can have an outside vertex whose neighborhood meets K in 1, 2, |K|-2 or |K|-1 vertices.
* If 7 divides |Gamma|, then each order-seven subgroup K is either an independent set or a clique in H. Every nonconstant incidence row into K belongs to one fixed cyclic Fano-plane line orbit or its complementary orbit. In particular no order-seven subgroup can be normal; indeed any outside normalizer coset with nonconstant incidence suffices to exclude K.
* Write d,lambda,mu for the SRG parameters other than order. If 7 divides |Gamma| and the positive integers (d-mu)/2 and (d-lambda-1)/2 have equal 2-adic valuation, such a G is impossible. In particular this excludes order divisible by 7 for lambda-mu=-1, including conference graphs. More generally the order-seven conjugacy classes must admit the weighted bipartition described below.

These are restrictions on vertex-deleted strongly regular graphs, not on all AF graphs. The arguments also give general card-isomorphism extension theorems.

## 1. Gram reconstruction from a strongly regular card

Let H be (n,d,lambda,mu)-strongly regular, with adjacency matrix M. The elementary identity is

    M^2 = (d-mu) I + (lambda-mu) M + mu J.

For a missing set T of size k, write the matrix in survivor/missing blocks

    M = [ A  B ]
        [ B' C ],

where A and C are symmetric adjacency matrices, B is the binary incidence matrix from survivors to T, and B' denotes transpose in this display only. Then

    B B^T = (d-mu) I + (lambda-mu) A + mu J - A^2,
    A B + B C = (lambda-mu) B + mu J.                 (1)

Suppose an isomorphism H-T -> H-U is given, where |U|=|T|. Use this isomorphism to identify the survivor orders so that both survivor adjacency matrices equal A. Denote the two cross matrices by B and B_*. Their Gram matrices B B^T and B_* B_*^T coincide by (1). In particular all row weights and pairwise row intersections coincide.

If the binary rows are determined by these weights/intersections up to a common permutation of the k columns, relabel U so that B_*=B. If B has full column rank then the second equation of (1) determines C uniquely, hence the isomorphism extends to an automorphism of H. The rank assumption can be dropped for k<=3: once B is known, each missing vertex's internal degree is d minus its column sum, and a simple graph on at most three labeled vertices is determined by its labeled degree vector. For three vertices the edge indicator ij is (degree(i)+degree(j)-degree(l))/2 for the remaining vertex l.

**Lemma 1.** Every isomorphism of two cards of a fixed strongly regular graph obtained by deleting at most three vertices extends to an automorphism of the graph.

For k<=3 the row Gram data determine B up to column permutation. Ignore constant rows of weights 0,k. For k=2, all remaining rows are singletons; their pairwise intersections give their equality classes. For k=3, mark the unique present coordinate of each weight-one row and the unique absent coordinate of each weight-two row. For two weight-one rows the marks agree iff their intersection size is 1, for two weight-two rows iff it is 2, and for a mixed pair iff it is 0. Thus the Gram matrix determines equality of all marked coordinates across both weights. Match the mark classes and extend the coordinate bijection arbitrarily to any unused coordinates. The aligned B and labeled-degree argument above prove the lemma.

## 2. A strongly regular parent must be an odd GRR

Regularity implies every automorphism of G=H-e extends uniquely to H fixing e: the former neighbors of e are exactly the vertices of degree d-1 in G. Conversely an automorphism fixing e restricts to G. Therefore asymmetry gives Aut(H)_e=1.

For every u != e, AF supplies a different v != e,u with H-{e,u} isomorphic to H-{e,v}. By Lemma 1 this isomorphism extends to alpha in Aut(H). It cannot fix e, since its stabilizer is trivial; hence alpha(u)=e and alpha(e)=v. Thus every vertex is in the orbit of e and the action of Gamma=Aut(H) is regular. Identify H with the undirected Cayley graph on Gamma by the regular action, with identity e, left translations and an inverse-closed connection set.

If g is a nonidentity involution, its vertex u=g(e) cannot have a different card mate: the unique group element sending u to e is g itself, which sends e to u. Hence Gamma has no involution and its order is odd. If Gamma is abelian, inversion is a nonidentity automorphism of its undirected Cayley graph fixing e, also impossible. Thus Gamma is nonabelian, odd, and every proper subgroup of prime order p gives a genuinely proper nontrivial deletion set K.

Recall the earlier [subgroup-complement reduction](cayley-subgroup-and-split-agent29.md): to show G is not AF it suffices to show H-K has no different induced copy in G for one nontrivial proper subgroup K. If every isomorphism H-K -> H-T with e in T extends to an automorphism of H, then it is a left translation, so T is a left coset of K containing e, necessarily K itself. Hence H-K is an anchor of G. Lemma 1 immediately excludes p=3 (and p=2 independently).

## 3. Prime cyclic rows of small weight

**Lemma 2.** Let K be a proper subgroup of odd prime order p in an SRG GRR H. If some outside vertex sees 1,2,p-2 or p-1 vertices in K, every card isomorphism H-K -> H-T extends.

Index K by Z_p. Because K acts regularly by left translation on its own points, the rows for the orbit Kx of an outside vertex x are all cyclic translates of its incidence row R. If R has weight one, these rows are all p distinct singletons; their Gram data identify a coordinate permutation, and their intersections with every remaining row determine that row. If R has weight p-1, use complements of these rows, whose intersections with any row are obtained by subtracting from that row's weight.

If R has weight two, its p translates are the edge set of a cycle C_p (nonzero difference generates Z_p). For p>=5, a Gram mate must be a family of p distinct two-element sets, with intersection graph C_p. Such a family on p coordinates is itself the edge set of a cycle in the specified edge order: each edge meets its two neighbors in distinct coordinates since those neighbors are disjoint; no coordinate is in three edges because there is no triangle in the intersection graph. Thus the p successive intersection coordinates are distinct and determine all edges. This supplies a column permutation matching the p distinguished rows. Their real incidence matrix is invertible: in its kernel the equations z_i+z_(i+1)=0 around an odd cycle force every z_i=0. Consequently intersections against these rows determine every remaining row. For p=3 weight two was already handled as a cosingleton. If R has weight p-2, complement the distinguished rows, with intersections again determined by the weights. These complemented rows span all coordinates, and so do the original rows: an original block is J minus the cycle incidence block, whose action on the all-ones vector is p-2 and whose action on the perpendicular subspace is the negative of the invertible incidence block (all row and column sums are 2). The cosingleton block J-I is likewise invertible. Therefore in every case B has full column rank and is identified up to column permutation; apply (1). QED.

A subgroup K in a GRR H cannot be a module: if every outside vertex has constant adjacency to K, any nonidentity left translation by an element of K on K alone, extended by the identity off K, is an automorphism of H fixing an outside vertex, contrary to regularity. Thus K has a nonconstant incidence row. For p=5 all possible nonconstant weights are covered by Lemma 2; no prime 5 can divide |Gamma|.

In fact for arbitrary odd prime p any nonconstant cyclic row orbit has full real column rank, even without the preceding weight restrictions. Its square circulant matrix has eigenvalues given by the evaluations of its nonconstant 0/1 polynomial R(z) at p-th roots of unity. R(1)>0; if R vanished at a primitive p-th root, its degree <=p-1 and rational coefficients would force R to be a constant multiple of 1+z+...+z^(p-1), impossible. Full rank alone does not ensure binary Gram uniqueness; that is the substantive extra condition.

## 4. Order seven: precise exceptional Fano orbit

For p=7 the only weights not in Lemma 2 are 3 and 4; complementing the selected rows handles weight 4. A triple in Z_7 is either an arithmetic progression (AP), or lies in one of the two shift orbits of D={0,1,3} and -D. Indeed each AP has a unique middle vertex (otherwise 3(a-b)=0), giving 21 distinct triples; the two indicated orbits have 7 triples each, none an AP, and are disjoint (a reflected translate of a triple equals itself only if it is an AP). The two latter orbits are the lines of the two cyclic Fano planes.

**AP rigidity.** After choosing the step as generator, the cyclic AP translates have intersections of size 2,1,0 at cyclic separations 1,2,3. Any Gram mate has triples R_i with these same intersections. Let t_i be the unique common point of R_i,R_(i+1),R_(i+2): the intersections inside R_(i+1) are both size 2, and their intersection has exactly one point since R_i and R_(i+2) meet in one point. The seven t_i are distinct: for two different cyclic intervals of three consecutive row indices there are two indices, one in each interval, at cyclic distance 3, hence disjoint rows. Each R_i contains precisely t_(i-2),t_(i-1),t_i. This identifies the AP orbit up to column permutation, and its incidence matrix is invertible by the preceding prime-order argument. Intersections identify every other row, so extension follows. A co-AP gives the same conclusion by complementing its seven rows; the original block is full rank by the prime-order argument.

**Fano rigidity with a second nonconstant orbit.** Fix D and the 7x7 integer matrix B0 with row i indicating i+D. It satisfies B0 B0^T=2I+J, and 6 B0^{-1}=3 B0^T-J. A Gram mate of these seven rows consists of seven triples with pairwise intersection one. No point pair occurs twice, and 7*3=21 is exactly the number of point pairs, so this is a Steiner triple system on seven points, unique up to relabeling. For completeness choose a line {1,2,3}; the two further lines through each of its points give a matching of the remaining four points, and the three matchings are necessarily the three distinct perfect matchings of four points. This determines the system up to relabeling.

After permuting the missing columns, the Gram mate is P B0 for one of the 7! row permutations P. Its common orthogonal right factor O is B0^{-1} P B0. For every other row r, equality of intersections against the distinguished seven rows forces its image to be r O. The following finite check is exact, with all operations integral:

    W=6O=(3 B0^T-J) P B0.
    A binary row r has a binary image iff every entry of r W is 0 or 6.

The [standalone standard-library Python certificate](../sims/fano_gram_agent29.py) tests all 5,040 permutations, all 128 binary rows partitioned into their 20 complete cyclic shift orbits, and asserts:
* 168 W matrices are six times column-permutation matrices;
* for every one of the other 4,872 matrices, the complete cyclic row orbits mapped to binary are exactly the constant-zero and constant-one orbits, the seven D-line rows, and their seven complements.

Reproduced locally 2 December 2026 using Python 3; SHA-256 b127cf3659218e71aa933497ad7e48d6c167f05912cbb1d979f90059d63ad54b. No floating point arithmetic, external solver or heuristic. The same check applies after replacing generator by its negative, hence also the -D plane. As every outside row of H belongs to a complete shift orbit under K, a second nonconstant orbit beyond the given Fano plane and its complements forces O to be a permutation, identifying B and permitting extension.

Consequently, if H-e is asymmetric AF, for every K of order seven there is exactly one cyclic Fano plane P_K such that every nonconstant incidence row into K is a line of P_K or its complement. At least one such row exists because K is not a module. This is a necessary exceptional pattern, not a proof that any such pattern yields AF.

## 5. Conjugacy orientation obstruction

Assume 7 divides |Gamma|. For K of order seven, use the necessary exceptional pattern above. There are a,b,c outside right cosets Kx whose neighborhoods into K are Fano lines, complements of Fano lines, or all of K, respectively; remaining cosets give empty rows. Each such coset consists of seven vertices, one full row orbit. For every pair of distinct points of K, their total common-neighbor count outside K is the same, namely a+2b+7c (a line plane has pair multiplicity 1, its complements have pair multiplicity 2). Therefore H[K] itself has common-neighbor counts depending only on adjacency. It is an inverse-closed circulant on seven vertices, of degree 0,2,4,6. The middle two cases are impossible: the degree-two graph is C7, with nonadjacent pairs at distances 2 and 3 having different common-neighbor counts; the degree-four case is its complement, and complementation preserves strong regularity and the exceptional pattern. Thus K is independent or a clique.

If K is independent, d=3a+4b+7c and mu=a+2b+7c. If K is a clique, d=6+3a+4b+7c and lambda=5+a+2b+7c. Consequently the number m_K=a+b of nonconstant outside cosets is

    m_0=(d-mu)/2       for independent K,
    m_1=(d-lambda-1)/2 for clique K.                  (2)

The applicable number is a positive integer because K is not a module.

Fix one conjugacy class of order-seven subgroups. The two cyclic Fano planes on each subgroup may be coherently labeled + and - by conjugation from a reference subgroup. This is well-defined: the normalizer induces an automorphism of K of odd order, hence a multiplier in {1,2,4} in Z_7. These preserve each Fano plane (2D=D+6, and the other multiplier follows). Inversion swaps the two planes. Let epsilon(K) be the label of P_K.

For x outside K define S_x={k in K: x^-1 k lies in the connection set}. Put L=x^-1 K x. Inverse-closure of the connection set gives the exact identity

    S_(x^-1)^(L) = x^-1 (S_x)^(-1) x.

If the row S_x is nonconstant, its inverse row is nonconstant for L, so inversion and coherent transport imply epsilon(L)=-epsilon(K). In particular x cannot normalize K. If K is normal then no nonconstant row exists, contradiction. This proves the claimed normalizer obstruction.

More generally, on the conjugacy class form a multigraph with a directed half-edge (K,Kx) for each nonconstant coset. Pair it with (L,Lx^-1) under the preceding identity. This is well-defined: replacing x by kx with k in K leaves L unchanged and leaves the inverse right coset unchanged. The pairing is involutive, with no loops, and every edge joins opposite epsilon labels. Thus the multigraph is bipartite, with each vertex's degree m_K given by (2). The conjugacy class has odd cardinality because Gamma has odd order. If every applicable m_K has the same 2-adic valuation v, dividing the equality of degree sums across the two sides by 2^v gives two sums of odd integers, hence the two side sizes have equal parity. Their total is then even, a contradiction. This proves the stated valuation obstruction (and also rules out a conjugacy class consisting entirely of clique subgroups or entirely of independent subgroups). When lambda-mu=-1, m_0=m_1, so it applies automatically.

If both types occur and the valuations differ, the two types' signed counts must still satisfy m_0(n_0^+-n_0^-)+m_1(n_1^+-n_1^-)=0 in each conjugacy class, with odd total number of subgroups. That residual case, groups whose least prime divisor is >=11, and non-strongly-regular parents remain open.

## Evidence and priority

All arguments except the explicitly bounded 7! Fano check are analytic. The check is exhaustive and uses integer arithmetic. The SRG matrix identity, cyclic-Fano Steiner system and GRR facts are standard; the card-extension and orientation obstruction were derived here. Scoped searches on 2 December 2026 for strongly regular card deletion/reconstruction and GRRs did not identify this combined result; independent review and comprehensive novelty assessment remain pending. No new solution of Searns's original problem and no verified-count increment.
