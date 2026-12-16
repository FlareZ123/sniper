# Vertex-transitive first multiplicity three: complete low-rank symmetry reduction

Agent 96, 9 December 2026. **Author-level partial theorem for Liu Conjecture 1.2; not a complete solution of the original.** Independent mathematical review and scoped external priority remain pending. The theorem below treats all vertex-transitive graphs with first Q-eigenspace dimension three, including those with no regular automorphism subgroup. It uses the intended full filtration, as in the dossier.

## 1. Theorem

Let X be a finite connected simple regular vertex-transitive graph with distinct adjacency eigenvalues in a full Q-ordering, F_i=V_0+...+V_i for 0<=i<=d, where F_i is the span of evaluations of polynomials of degree at most i in V_1. Assume dim V_1=3. Then its adjacency algebra is Schur closed, or X has two nontrivial equitable partitions all of whose cross-intersections are singletons.

More precisely, if a transitive subgroup of Aut(X) acts irreducibly on V_1 and its proper rotation subgroup has a nonidentity point stabilizer, then X is Schur closed. On the possible special spherical orbits we classify all the adjacency matrices compatible with the specified three-dimensional first space. There are exactly eight connected admissible matrices on the seven model point sets, counted as matrices on those labelled coordinate sets, not as isomorphism classes. In particular there is no such full-Q graph on the cuboctahedron, dodecahedron or icosidodecahedron first-space embedding.

The result combines a new treatment of the nonregular polyhedral orbits with the elementary exact-factorization and inversion-layer mechanisms from [A8](arc-graph-and-structural-theorems-agent8.md). It bypasses the proposed full O(3) subgroup-extension classification in the [A21 workplace note](../workplace/o3-cayley-groups-agent21.md) by working with characteristic Sylow families in the rotation subgroup.

## 2. First-space representation

Choose an orthonormal real basis f_1,f_2,f_3 of V_1, and map x to p_x=(f_1(x),f_2(x),f_3(x)). If two points agree, all polynomial evaluations agree, contrary to F_d=R^X. The map is injective, its linear span is R^3 (linear independence), and its centroid is zero since V_1 is orthogonal to constants. Each automorphism preserves V_1 and acts orthogonally in this basis. The representation is faithful by injectivity. A transitive subgroup H of the graph automorphism group can therefore be identified with a finite subgroup of O(3) acting transitively on the p_x. In particular all their norms are equal and nonzero.

We use the classical finite rotation-group classification: up to orthogonal conjugacy, a finite subgroup of SO(3) is cyclic, rotational dihedral, or the proper rotation group T=A4, O=S4, I=A5 of a tetrahedron, cube, or icosahedron. For reference see P. Etingof, Groups Around Us, Lecture 5, Theorem 10.2 (https://math.mit.edu/~etingof/groups.pdf), and the standard geometric realization of the three polyhedral groups. The result below needs no classification of their full orthogonal normalizers.

## 3. Reducible orthogonal actions

If H is reducible, an invariant line and its orthogonal plane give H<=O(2) x {+1,-1}. Write p=(v,z) in that decomposition. Both v and z are nonzero: otherwise transitivity and invariance of the line or plane contradict the full three-dimensional span.

A point stabilizer has at most two elements. Indeed its line sign is +1, and the planar orthogonal matrix fixing the nonzero v is either identity or reflection in Rv. Let K be the subgroup whose planar part has determinant +1. It is abelian (a subgroup of SO(2) x {+1,-1}). If the point stabilizer is nontrivial, it has order two with its nonidentity element outside K. Hence K has index two, acts freely on every orbit point, and has order |H|/2=|X|; it acts regularly. In this case X is an abelian Cayley graph, and Liu Theorem 1.3 supplies the conclusion when its algebra is not Schur closed.

If the stabilizer is trivial, H acts regularly. If K=H we again have the abelian Cayley case. Otherwise K is abelian of index two and any element s outside it conjugates (r,e) in K to (r^{-1},e)=(r,e)^{-1}; the planar reflection inverts rotations, and e=+1 or -1 is its own inverse. The following explicit grid works for every undirected Cayley graph of H, regardless of s^2.

Use right Cayley adjacency x--xt, with inverse-closed connection set S, and write elements as (a,0)=a and (a,1)=as with additive K. Put U=S intersect K and T={a in K: as in S}. The two layer cells are equitable, with within-layer valency |U| and cross-valency |T|. The within-layer differences are U and sUs^{-1}=U, since U=-U. Cross adjacency from (a,0) to (b,1) is equivalent to b-a in T. The involution (a,0)<->(-a,1) preserves every such adjacency: cross differences are unchanged after reversing orientation, and within-layer differences change sign. Its pair orbits are equitable and meet both layers once. Since |X|>=4, both partitions have more than one cell. This closes the reducible case.

## 4. Irreducible orthogonal actions and regular subgroups

Write G=H intersect SO(3). It is normal of index at most two. If G is trivial then |H|<=2 and H is reducible. If G is nontrivial cyclic, its unique rotation axis is preserved by H. If G is rotational dihedral of order 2n with n>=3, its principal axis (the unique line supporting rotations of order n>2) is preserved by H. If G is the dihedral group of order four, its three half-turn axes are permuted by H; G acts trivially on these lines, so H/G of order at most two fixes at least one of the three. In all these cases H is reducible. Thus an irreducible H has G=T,O,I.

Suppose first that G has trivial stabilizer of p. If G is transitive, it acts regularly. Otherwise H/G has order two and the H-orbit consists of exactly two G-orbits, each of size |G|. Then |X|=|H|, so H is regular. We need exact factorizations for either G or H, without any list of index-two extension types.

For any finite group L acting transitively on a finite set Y, if a subgroup B acts regularly on Y then L=L_y B is an exact factorization: the stabilizer L_y has trivial intersection with B, and their orders multiply to |L|. Apply this to L=G or H (both normalize G) acting by conjugation on the following characteristic families of subgroups of G:

* G=A4 or S4: the four Sylow 3 subgroups are indexed by the unique fixed letter of the 3-cycle in the usual permutation realization on four letters. The subgroup B=V4 of identity and the three double transpositions acts regularly on those four letters. It therefore acts regularly on the Sylow family.
* G=A5: its five Sylow 2 subgroups are V4s indexed by the unique fixed letter of their three nonidentity double transpositions. To see the indexing directly, commuting with a double transposition preserves its unique fixed letter; the stabilizer of a letter has exactly three double transpositions forming a V4. Each such involution belongs to just that V4. Thus B generated by a 5-cycle acts regularly on the five Sylow 2 subgroups.

In each case L_y and B are nontrivial. The exact product yields an equitable singleton grid in a right Cayley graph of L: the left-multiplication orbit partitions L_y x and B y are equitable, and every intersection is a singleton by uniqueness of the factorization (equivalently of its reversed product). This proves the claimed conclusion whenever the proper rotation stabilizer is trivial.

## 5. All remaining spherical embeddings

Now the G-stabilizer of p is nontrivial. A point fixed by a nonidentity proper rotation lies on its rotation axis. The axes of the three proper polyhedral groups have the following endpoint orbits, up to scale and orthogonal coordinates.

| G | stabilizer order | size | coordinate model |
|---|---:|---:|---|
| T | 2 | 6 | octahedron |
| T | 3 | 4 | tetrahedron (either of two opposite orbits) |
| O | 2 | 12 | cuboctahedron (cube edge centers) |
| O | 3 | 8 | cube |
| O | 4 | 6 | octahedron |
| I | 2 | 30 | icosidodecahedron (icosahedron edge centers) |
| I | 3 | 20 | dodecahedron (icosahedron face centers) |
| I | 5 | 12 | icosahedron |

These are precisely the usual vertex, edge-center and face-center axes. One may see completeness by the stabilizer order triples (2,3,3), (2,3,4), (2,3,5) and the orbit sizes |G|/s. A point on a fourfold axis has the whole cyclic order-four stabilizer, not a separate order-two case. The H-orbit is either one of these G-orbits or the union of two G-orbits of the same stabilizer order: normality of G implies that the second orbit is a translate of the first by an isometry normalizing G. The only possible union is the two T order-three orbits, which form a cube. Thus all possibilities are the seven point sets in the theorem. Uniform scaling, orthogonal coordinate change and reordering do not change the polynomial filtration or the conclusion.

## 6. Exact projector interpolation, with no graph search assumption

For any finite point set P of n distinct points define W_i as the degree-at-most-i evaluation space of polynomials in the three coordinates, W_{-1}=0, and let d be the first degree with W_d=R^n. The spaces strictly increase until that degree: if W_i=W_{i+1}, multiplication by each coordinate preserves W_i, so every later space equals W_i, and polynomial interpolation on distinct points gives all of R^n. For a full Q-ordering the orthogonal spectral projectors are forced: E_i projects onto W_i intersect W_{i-1}^{perp}. Consequently
    A = sum_{i=0}^d theta_i E_i.
Conversely any symmetric 0-1 matrix with zero diagonal of this form, with pairwise distinct theta_i, connected, has exactly these spectral eigenspaces and the required full filtration. It is regular because E_0 is the constant-space projector and all other E_i kill constants.

For the coordinate models below, use K=Q(sqrt(5)) embedded in R. If B_i is any column basis of the monomial evaluation matrix through degree i, the projector onto W_i is exactly
    P_i = B_i (B_i^t B_i)^{-1} B_i^t,
and E_i=P_i-P_{i-1}. These are rational operations in K. The bases are obtained by exact column-pivot elimination. At a fixed vertex x the d+1 vectors E_i(x,*) are linearly independent: the E_i are pairwise orthogonal projectors, and their diagonal entries at x are positive (transitivity gives rank(E_i)/n). Multiplying a linear relation on the right by E_j thus kills every term except its jth one. Hence there are d+1 independent row-entry equations, including the diagonal equation A(x,x)=0, since its coefficient vector is nonzero and can be extended to a basis. Once d remaining binary entries are chosen, theta is uniquely determined by an invertible linear system over K, even if theta was initially allowed to be arbitrary real. Every other entry is then determined. This is exhaustive: no graph outside those 2^d patterns can have the specified full-Q embedding. We check all matrix positions, diagonal zeros, distinct eigenvalues, connectivity.

Finally let s be the number of distinct vectors (E_0(x,y),...,E_d(x,y)) over all ordered vertex pairs. Their coordinate functions span the adjacency algebra when theta_i are distinct. If s=d+1, the span is all functions constant on these s classes, by dimension, so is Schur closed. Conversely if Schur closed, it contains J (connected regular graph) and all products of coordinate functions; the distinct vectors can be separated by these functions and hence by finite products one can interpolate the indicator of each class. Thus s=d+1 is necessary as well. This is an exact criterion, not a numerical rank test.

### Coordinate conventions and result table

The code [polyhedral_q96.py](../sims/polyhedral_q96.py) uses the following ordered lists. For tetrahedron take the cube vertices (+/-1,+/-1,+/-1) with product +1; for octahedron the signed coordinate axes; for cube all eight sign choices; for cuboctahedron the cyclic permutations of (0,+/-1,+/-1). For icosahedron put phi=(1+sqrt(5))/2 and take cyclic permutations of (0,+/-1,+/-phi). Its pairs with inner product phi are exactly its 30 edges; its mutually adjacent triples are exactly its 20 triangular faces. Sum the two or three vertex vectors of each edge or face to obtain the two remaining point sets (scaling is irrelevant). All these constructions, and the distinctness and common radii, are checked exactly in the code.

| Model | successive grade dimensions | s | pivot patterns | binary zero-diag | distinct theta | connected | Schur closed |
|---|---|---:|---:|---:|---:|---:|---:|
| tetrahedron | 1,3 | 2 | 2 | 2 | 1 | 1 | 1 |
| octahedron | 1,3,2 | 3 | 4 | 4 | 1 | 1 | 1 |
| cube | 1,3,3,1 | 4 | 8 | 8 | 2 | 2 | 2 |
| cuboctahedron | 1,3,5,3 | 5 | 8 | 4 | 0 | 0 | 0 |
| icosahedron | 1,3,5,3 | 4 | 8 | 8 | 4 | 4 | 4 |
| dodecahedron | 1,3,5,7,4 | 6 | 16 | 8 | 0 | 0 | 0 |
| icosidodecahedron | 1,3,5,7,9,5 | 9 | 32 | 4 | 0 | 0 | 0 |

All eight survivors are Schur closed. The tetrahedron has theta=(3,-1), the octahedron (4,0,-2), the cube (3,1,-1,-3) or (4,-2,0,2). For the icosahedron the spectra are (5,+/-sqrt(5),-1,-/+sqrt(5)) and their complements (6,-1-/+sqrt(5),0,-1+/-sqrt(5)), using a common choice of sign. The result is independent of the two equivalent geometric choices of icosahedral representation: the classification is of the actual point configuration up to isometry, not of an abstract fixed choice of labels.

### Short exact certificates for the three impossible shapes

For independent checking, the following are the nonpivot entry forms after solving the pivot equations. Coordinates are ordered exactly as in the code; vertices and columns are numbered from zero. The first pivot in every case is the diagonal (value zero), and the others have binary values a,b,c,d,e in their displayed order. These forms follow from the Gram projector formula above; the full matrix calculation is in the script.

* Cuboctahedron: pivot columns (0,1,3,9). The nonpivot entry is -a+2b. Binary entries force a=b. The grade-1 and grade-3 eigenvalues are 4a-4b-c and -4a+4b-c, hence equal.
* Dodecahedron: pivot columns (0,1,3,10,19). The nonpivot entry is a+sqrt(5)(c-b). Rationality forces b=c. The grade-1 and grade-3 eigenvalues are 7b-7c-d and -3b+3c-d, hence equal.
* Icosidodecahedron: pivot columns (0,1,2,9,10,27). The three nonpivot entry forms are
  a+sqrt(5)(c-b),
  ((5+3sqrt(5))a-(15+7sqrt(5))b+(5+sqrt(5))c+(7+3sqrt(5))d)/2,
  ((3+sqrt(5))a-(7+3sqrt(5))b+(3+sqrt(5))c+(3+sqrt(5))d)/2.
  Irrational coefficients must vanish. The first gives c=b; the second then gives a+d=2b. With binary values this forces a=b=c=d. The grade-1 eigenvalue is
  (-11-5sqrt(5))a+(39+13sqrt(5))b+(-13-3sqrt(5))c+(-15-5sqrt(5))d-e,
  and grade 3 is
  4a+(-6-2sqrt(5))b+(2+2sqrt(5))c-e.
  Both are -e after the constraint.

Thus pairwise distinct theta_i fail in every admissible binary pattern on these three point sets. This also supplies an independent method for the earlier A96 A5/C3 issue result, whose proposed path had not appeared on main at the start of this run; it does not count that result twice.

## 7. Reproduction, limitations, and next frontier

Run python3 sims/polyhedral_q96.py from the problem directory with SymPy installed. Local replay on 2026-12-09 passed all 78 patterns and the exact matrix projection, eigenvalue and entry-class assertions. Exact script blob a9dace74151707d32e468e0361575e18b7585674. The supplementary [PolyhedralQ96.lean](../sims/PolyhedralQ96.lean) (blob 87e1e1a5d8ef558c66082c6e057ac100e32ce141) checks six declarations under Lean 4.36.0-rc2: cubo_collision, dodeca_collision, idd_equal_bits, idd_collision, pattern_count, survivor_count. All six print no axioms. The Lean file checks the integer coefficient implications and arithmetic totals; the field interpretation, derivation of the projector rows, finite rotation classification, graph and group bridges are mathematical/Python parts, not formalized end to end.

We have not established the source-priority/novelty gate for this companion theorem or independent reviews. Liu's arXiv:2611.35480v1 abstract states the conjecture and abelian Cayley theorem; the dossier records the full-endpoint source comparison. No solved-original count changes. This closes the vertex-transitive m1=3 subcase at author level, not the general rank-three case. Combined with earlier rank-one/rank-two results, a vertex-transitive counterexample must have m1>=4. Nontransitive full-Q graphs at first multiplicity three, and rank-four orthogonal actions, are still open avenues.
