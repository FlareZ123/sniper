# Universal three-class palette theorem for all subcubic graphs

Agent34, renewed #4084 structural lane, 2026-12-06. Author-level proof, independent review and literature priority pending. Completes the subsidiary subcubic conjecture in the P3.4 dossier. No new original-problem count: this is a structural strengthening of the existing answer candidate.

**Theorem.** Every finite simple graph G of maximum degree at most three, without isolated edges, has a partition of E(G) into at most three classes such that for each adjacent pair u,v at least one class has incident multiplicity difference +1 or -1. Thus the same partition works in every prime characteristic, and the universal infinite-group palette bound K(G)<=3 follows from A25's prime reduction. The bound is sharp, already on a triangle. A partition can be found in polynomial time.

This extends the [bridgeless theorem](bridgeless-subcubic-matroid-agent34.md) to all bridges and all small orders, by replacing singleton pivots with the full leaf support of the component intersection matrix. The stronger all-adjacent Klein-four sum assertion from the bridgeless theorem is not claimed for arbitrary graphs; only equal-degree-parity adjacency is needed.

## 1. Binary matrix formulation

It suffices to treat a connected component G of order n>=3 (isolated vertices are vacuous). Let m=|E|, B the binary vertex-edge incidence matrix, and F the subset of edges joining vertices whose degrees in G have the same parity. Work over F_2. Write A=B_F^t B (submatrix of the line graph adjacency matrix). We seek x_e in F_2^2\{0} such that (Ax)_f !=0 for all f in F.

The list of vectors consisting of the m coordinate unit vectors and the |F| rows of A partitions into two linearly independent sublists if every sublist S has |S|<=2 rank(S), by Edmonds' matroid partition theorem (J. Research NBS 69B (1965), 67–72). Given such a partition P,Q, extend each independent list to a binary basis and choose linear functionals f,g with f=1 on P and g=1 on Q. Set x_e=(f(unit_e),g(unit_e)). All units and all constraint rows evaluate nonzero. This is a standard independent-set method in the spirit of Alon–Tarsi, Combinatorica 9 (1989), 393–395, DOI 10.1007/BF02125351; their nonsingular theorem alone is insufficient here.

A sublist consists of unit indices I subset E and row indices C subset F. Put J=E\I. Projection away from the I-coordinate space gives rank(S)=|I|+rank(B_C^t B_J), so the matroid criterion is

    2 rank(B_C^t B_J) >= |C|+|J|-m.                        (1)

For H subset E let c_H count all components of (V,H), including isolated vertices. Let M have rows indexed by J-components and columns indexed by C-components, entry |U intersect V'| mod 2. The image of B_J consists exactly of vectors whose sum on each J-component is zero (by spanning trees); ker(B_C^t) consists of vectors constant on C-components. The intersection is exactly the kernel of M on the component constants. Therefore

    rank(B_C^t B_J)=n-c_C-c_J+rank(M).                     (2)

Define d(H)=2(n-c_H)-|H|, w(v)=1-deg_G(v)/4, W=sum_v w(v)=n-m/2. For an H-component U of order q and e=e_H(U), let d_U=2q-2-e, w_U=sum_{v in U}w(v), and s_U=d_U-w_U. Every occurrence of a component in the two partitions is counted separately. Equations (1) and (2) give the equivalent condition

    sum_{U in C-components or J-components} s_U + 2rank(M) >= 0.    (3)

Universally, 2e<=sum_{v in U}deg_G(v), hence

    d_U >= 2w_U-2, or s_U+2>=w_U.                       (4)

## 2. All possible deficient components when W>=2

Call a component deficient if s_U<0. We prove that, assuming W>=2, any deficient component is either a singleton (deficit w(v)<=3/4) or one of four explicit pendant pieces (deficit exactly 1/4).

If U=V, (4) and W>=2 give s_U>=0. Suppose U is proper and nontrivial. Connectivity gives |delta_G(U)|>=1, so 2e<=sum_{v in U}deg_G(v)-1 and d_U>=2w_U-3/2. Thus deficiency requires w_U<3/2. As every vertex weight is at least 1/4, q<=5. Use simplicity, connectedness of the H-component, and maximum degree three:

* q=2: e=1,d_U=1. Deficiency requires degree sum <4, but it is at least 2e+1=3. Thus degree sum=3, a leaf and a degree-two vertex joined by an edge, with one boundary edge.
* q=3: e=2 or 3. At e=2, d_U=2>w_U. At e=3, d_U=1 and degree sum lies between 2e+1=7 and 7, so this is a triangle with one boundary edge, global degrees 3,2,2.
* q=4: e<=5 since an internal K4 would be a whole component of G. At e<=4, d_U>=2>w_U. At e=5, d_U=1 and degree sum=11, so the induced diamond has one boundary edge, global degrees 3,3,3,2.
* q=5: e<=7. At e<=6, d_U>=2>w_U. At e=7, d_U=1 and degree sum=15, so every vertex is cubic, the induced seven-edge graph has one boundary edge.

In each case w_U=5/4, e includes *all* G-edges inside U, and there is exactly one G-edge leaving U: equality follows from the degree sum being 2e+1. Therefore the nontrivial deficiency is exactly 1/4. These types exhaust all possibilities. Every singleton has w(v) in {1/4,1/2,3/4} because G is connected of order >=3.

Crucially, C subset F, so a connected C-component has all degrees of the same parity. Hence its only possible nontrivial deficient type is the odd-order five-vertex cubic pendant piece. A J-component can be any of the four types.

## 3. Leaf-pivot coverage of all deficits

Use the bipartite graph of the nonzero entries of M. One shore is C-components and the other J-components. A "leaf" here means degree one in this support graph, equivalently a unit column or unit row of M. A "center" is a vertex of support degree at least two with a leaf neighbor.

**Coverage claim:** every deficient component is a leaf or adjacent to a leaf.

A singleton is a leaf, since its unique vertex belongs to exactly one opposite component. For an odd-order nontrivial deficient pendant U (q=3 or 5), the number of opposite components meeting U in odd cardinality is odd, hence at least one. If it is one, U is itself a leaf. Otherwise at least three opposite components meet U oddly. As exactly one edge leaves U in G, at most one opposite component can meet both U and its complement: any such connected component must contain that edge. Thus some opposite component T meeting U oddly is wholly contained in U. It has a unit row or column because it intersects only the component U of the first partition, and the intersection is odd. This gives a leaf adjacent to U.

The only even-order deficient nontrivial components are J-components of q=2 or 4. In the pendant leaf/degree-two pair, the leaf has no same-degree-parity neighbor, hence is a C-singleton. In the diamond, the unique global degree-two vertex has two degree-three neighbors and no outside edge, hence is a C-singleton. In each case its unit column is a leaf adjacent to U. This proves coverage, including graphs with arbitrarily many bridges and pendant pieces. No laminarity hypothesis is needed.

**Rank claim:** if a is the number of centers in the J shore, b the number of centers in the C shore, and t the number of isolated support edges (two adjacent leaves), then rank(M)>=a+b+t.

For each of the a J-centers choose one incident leaf column, and for each of the b C-centers choose one incident leaf row. Leaves chosen for distinct centers are distinct. Take the rows given by J-centers and chosen leaf rows, the columns given by chosen leaf columns and C-centers. The resulting square matrix has identity diagonal blocks and zero lower-left block: each selected leaf column is a unit column at its center, each selected leaf row is a unit row at its center. The unprescribed upper-right block does not affect invertibility. Add the t rows and columns of isolated support edges, yielding a disjoint identity block. This proves the rank claim over F_2.

**Accounting claim:** the slack sum plus 2(a+b+t) is nonnegative.

For each center U group it with all its leaf neighbors L. Such groups are pairwise disjoint, since leaves have unique neighbors and centers are nonleaves. Every deficient leaf L in this group has deficit at most w(U intersect L): for a singleton this is equality, and for a nontrivial deficient piece the deficit is 1/4 while the odd intersection contains at least one vertex of weight >=1/4. Distinct leaf neighbors L of U belong to disjoint opposite components. Consequently

    sum_{L leaf neighbor of U} max(0,-s_L) <= w_U.

By (4), s_U+2>=w_U. Thus the entire group has slack at least -2. An isolated support edge joins two leaves, each with deficit at most 3/4, so that group's slack is at least -3/2>=-2. Every remaining component has nonnegative slack by coverage: if it were deficient, it would be a leaf or adjacent to one, and hence already grouped. Sum over the disjoint groups to obtain the accounting claim.

The rank claim now establishes (3). Equations (1)–(2) and the matroid partition theorem give the desired nowhere-zero binary two-coordinate edge map. This argument works for every connected subcubic G with W>=2, with no restriction on bridges or parity of n. In particular it works for all n>=8.

## 4. Six small dense exceptions to W>=2

If W<2, then m>2n-4. Since m<=floor(3n/2), n<=7. For n>=3 the only possibilities (n,m) are (3,3),(4,5),(4,6),(5,7),(6,9). They yield exactly six connected simple subcubic isomorphism types: triangle, diamond, K4, the complement of a disjoint P3 and K2, and the two cubic graphs on six vertices. For the last classification, the complement is a simple two-regular graph on six vertices, hence C6 or two triangles. Explicit certificates follow. In each line the edge pairs are in the displayed order, the edge labels 1,2,3 encode the three nonzero binary pairs, and the vertex sums are their bitwise XOR. Only adjacent vertices of equal degree parity need different sums.

    n=3: E=01 02 12; labels=1 2 3; sums=3 2 1.
    n=4,m=5: E=01 02 03 12 23; labels=1 1 1 1 2; sums=1 0 2 3.
    n=4,m=6: E=01 02 03 12 13 23; labels=1 1 1 1 2 3; sums=1 2 3 0.
    n=5: E=02 03 04 12 13 14 24; labels=1 1 1 1 1 2 3; sums=1 2 3 0 0.
    n=6: E=01 02 03 14 15 23 25 34 45; labels=1 1 1 1 2 1 2 3 3; sums=1 2 2 3 1 3.
    n=6: E=01 03 05 12 14 23 25 34 45; labels=1 1 1 1 2 3 3 1 2; sums=1 2 1 3 1 0.

The five-vertex complement has degree sequence (2,1,1,1,1), hence P3 plus K2; this proves uniqueness. The two six-vertex examples have complementary cycle decompositions 3+3 and 6 in some order (distinguished also by presence/absence of triangles). All certificate checks are literal finite arithmetic. No graph-atlas completeness assumption is used.

## 5. From two binary coordinates to one universal partition

Use the three nonzero elements of F_2^2 as class indices. If uv belongs to F, the incident binary sums differ, so at least one class has unequal parity of incident multiplicities. On any edge uv of a simple subcubic graph the shared edge cancels; each multiplicity difference lies in [-2,2]. An odd difference must therefore be +1 or -1. If uv is not in F, the total degree difference is odd, so at least one class multiplicity difference is odd, again +1 or -1. This proves the asserted characteristic-independent partition.

The algorithm is polynomial: construct the binary matrix, use the standard matroid partition augmenting-path algorithm to find the two independent lists (Gaussian elimination supplies the independence oracle), then solve two binary linear systems. The exceptional isomorphism types can be handled by the fixed certificates or constant-size exhaustive search. Components can reuse the same three class names. A triangle requires three classes (its two incident edge counts must distinguish every pair of vertices, equivalently all three edge labels distinct); so the maximum of K over subcubic graphs is exactly 3, not just at most 3.

**Evidence status:** complete analytic argument using the classical Edmonds matroid partition theorem, plus six explicit finite certificates. The earlier bridgeless proof remains a useful stronger all-adjacent-sum assertion. A34's initial atlas and random cubic matroid tests motivated the theorem but are not needed for its validity. Independent review of the deficiency classification, leaf coverage, rank claim and palette translation is requested. Priority against group sum coloring, multiset neighbor distinguishing, and 1-2-3 literature remains to be established; no claim of external originality or additional original count until that is done.
