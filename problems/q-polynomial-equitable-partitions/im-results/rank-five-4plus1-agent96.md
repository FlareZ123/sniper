# Rank-five reducible 4+1 actions: rational reduction and exhaustive finite group certificate

Agent 96, 2026-12-10, #4330. Author-level computer-assisted partial theorem toward Liu Conjecture 1.2. Independent mathematical/computational review and scoped priority remain pending; no original solved count.

## Theorem

Let X be a connected regular simple full-Q graph in the dossier's sense, with real first multiplicity five. Suppose a transitive automorphism subgroup acts on V1 as an irreducible real 4-space plus a line. Then its adjacency algebra is Schur closed or it has two nontrivial equitable partitions whose pairwise cross intersections are singletons.

The other reducible cases were treated in [spatial/normal A5](rank-five-spatial-agent96.md) and its low-block dependencies. Thus every reducible transitive action on V1 in dimension five is covered.

## 1. Rational reduction and elementary grid cases

The line consists of a sign eigenfunction s, normalized to values +/-1: it has constant absolute value by transitivity, and its character is nontrivial since V1 is orthogonal to the constants. Its two level sets form an equitable partition (equivalently, A s = lambda1 s and constant valency). In particular lambda1 is an integer: at a vertex with s=1 it is the difference of the two neighbor counts. The first eigenspace is defined over Q as the nullspace of A-lambda1 I; its orthogonal complement U to s within V1 is also defined over Q. Hence the irreducible real four-dimensional action on U is rational.

Use the faithful orthogonal point-set embedding afforded by F_d=R^X. Every orthogonal symmetry of this point set preserves all F_i, hence each grade and the adjacency operator. Write its points as (v,s), with v in U in orthonormal coordinates (constant scale in the sign coordinate). If the kernel of projection onto the spatial representation contains a sign flip, it is an involutory automorphism interchanging the sign halves. Its pairs and the halves give the grid. Otherwise the projection is faithful and the group H is a finite rational matrix group of degree four with a nontrivial character chi:H -> {+1,-1}. Every involution with chi=-1 gives the same grid.

For a base point (v,1), let K be the spatial stabilizer of v. If K is not contained in ker chi, both signs occur over every spatial orbit point, so the pure sign flip preserves the point set and again gives the grid. Otherwise K is the vertex stabilizer and X is H/K. The spatial vector is nonzero (its orbit spans U).

A further elementary cancellation lemma handles some nonsplit characters: if every element g with chi(g)=-1 has square -I on U, then for any vertex the sum of the U-coordinate vectors of its cross-half neighbors is zero. Indeed lift the neighbors of the base vertex to H, with uniform multiplicity |K|; the lifted set of cross-neighbors is inverse-closed and g^{-1}=-g on U. Translate to every vertex. Thus for every u in U, A(su)=s A u=lambda1 su, and su is orthogonal to s because u is orthogonal to constants. So multiplication by s preserves U. Its +1 and -1 eigenspaces have equal dimension two by transitivity and are the subspaces supported on the two halves. In the first-space embedding the spatial components of the two halves therefore lie in orthogonal 2-planes. Any half-swapping group element gives an isometry T from the positive plane onto the negative plane carrying the corresponding point sets to one another. Define an orthogonal involution acting by T in the first direction, T^{-1} in the other, and flipping the sign coordinate. It preserves the point set and interchanges halves, giving the grid.

## 2. Finite rational groups

The classification of irreducible maximal finite subgroups of GL_4(Q) has three rational conjugacy classes, represented by W(F4), D12 wr C2 (D12 of order 12), and C2 x S5 in its standard 4-space. Source: GAP Reference Manual, [50.7](https://docs.gap-system.org/doc/ref/chap50.html#X7C14219C7A12918D) (the dimension-four example in section 50.7), and G. Nebe and W. Plesken, *Finite Rational Matrix Groups*, Memoirs AMS 116 no. 556 (1995), DOI [10.1090/memo/0556](https://doi.org/10.1090/memo/0556). A finite rational group preserves a lattice; an irreducible group is contained in an irreducible maximal finite one, since orders of finite subgroups in fixed dimension are bounded. Real irreducibility implies rational irreducibility. The classification gives containment up to rational conjugacy. The chosen ambient groups preserve positive definite forms; on an irreducible real subgroup invariant positive forms are proportional, by the spectral theorem for self-adjoint intertwining maps.

The explicit matrices in the accompanying generator are:
- W(F4): 384 signed permutations and 768 matrices with entries +/-1/2 and orthonormal rows. These preserve the F4 roots (short roots +/-e_i and half-sign vectors, long roots +/-e_i +/-e_j); they give the full order-1152 Weyl group. Matrices are stored scaled by two.
- D12 wr C2: on each hexagonal plane use r=[[0,-1],[1,1]], s=[[1,1],[0,-1]], preserving the Gram matrix with diagonal 1 and off-diagonal 1/2. All separate pairs and their block-swaps give order 288.
- C2 x S5: the signed standard permutation representation on the sum-zero hyperplane in Q^5, basis e_i-e_5. Order 240.

All multiplication tables, inverses, and traces are generated exactly. The largest scaled entries have absolute value two; int16 arithmetic has ample headroom in these matrix operations.

## 3. Exhaustive subgroup lemma

For each of those three ambient groups enumerate all subgroups up to conjugacy, storing every conjugate as a bit set. Start at the trivial group. For every representative J, form <J,g> for all outside elements g, skipping the already covered cosets gJ and g^{-1}J, since each gives the same generated subgroup. For every newly discovered group enumerate its conjugates by the ambient generators. This is exhaustive: every subgroup has a generator chain from the trivial group, and conjugation transports the next generator into an extension of the stored representative. The stored subgroup list includes all conjugates, and can be filtered to include all subgroups of any representative H.

Keep precisely the real irreducible four-dimensional restrictions: the exact test is sum_g (tr(g)^2+tr(g^2))=2|H|. This computes the dimension of invariant symmetric bilinear forms as one. Invariant orthogonal projectors show that a real reducible representation has dimension at least two of such forms; conversely a non-scalar self-adjoint invariant form on an irreducible representation is impossible.

For each H, form the normal subgroup generated by all squares and all involutions. The quotient is elementary abelian 2, and precisely its nontrivial linear characters give the sign characters that have no outside involution. Enumerate these by adding independent cosets and taking all nonzero binary linear functionals. Apply the cancellation lemma whenever every outside element squares to -I.

For each remaining sign kernel, all possible nonzero spatial point stabilizers K are considered. For a subgroup K the orthogonal average projector P_K has trace dim Fix(K). Require this dimension positive and K contained in the sign kernel. If some outside g fixes Fix(K) pointwise, K cannot be the exact stabilizer of a point. This is tested without floating point by sum_{x in K} tr(gx)=|K| dim Fix(K): each diagonal contribution on an orthonormal basis of Fix(K) is <=1, with equality only on fixed vectors. Conversely, if no outside g fixes the whole fixed subspace, a finite union of proper linear subspaces cannot cover it. The test thus enumerates exactly the possible stabilizers (and it would suffice to enumerate a superset).

Two sufficient subgroup-grid tests are used, with K < M < H:
1. A subgroup L with |M||L|=|H| and M intersect L=1. The H-invariant partition into translates of M/K is equitable (transitivity on each block via its stabilizer). L acts regularly on the block set H/M, so each orbit of L on H/K has precisely one vertex in each block. Its orbit partition is equitable and nontrivial.
2. A subgroup L containing K with |M||L|=|H||K| and M intersect L=K. Then H=ML, and the two invariant partitions into M/K and L/K translates have exactly one vertex in each cross intersection. The strict bounds on M imply the corresponding strict bounds on L.

The finite result is: every retained case satisfies one of these tests or has index [H:K] equal to 6 or 8. The assertion in the scanner is made for **every** uncovered case. No graph enumeration, numerical search, or rounding is used.

| Ambient | all subgroups | classes | real irreducible classes | nonsplit characters | cancellations | remaining (H,chi,K) | grid | residual |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| W(F4) | 5191 | 246 | 48 | 18 | 3 | 161 | 139 | 22 |
| D12 wr C2 | 1336 | 224 | 30 | 11 | 1 | 274 | 262 | 12 |
| C2 x S5 | 535 | 57 | 8 | 3 | 0 | 23 | 23 | 0 |

All 22 W(F4) residuals have index eight, and all 12 wreath residuals index six. The residual output lists complete element sets; class and character counts refer to ambient conjugacy representatives, while stabilizers are not quotiented by conjugacy inside H.

## 4. Small orders close the proof

At n=6 and first multiplicity five, connected regularity forces the graph to be complete (only two eigenvalues). At n=8 there are at most three nonprincipal eigenvalues, since 1+5+1+1=8. If there are two nonprincipal eigenvalues the graph is strongly regular and its adjacency algebra is Schur closed (the algebra is span{I,A,J}). The only other case is d=3, with two remaining eigenlines of dimensions one each.

Let their normalized sign functions be t,u. A real sign character occurs at most once in a transitive permutation module: its function values are determined by the value at a single base point. The sign characters occurring are exactly 1,s,t,u because U is real irreducible of dimension four. They form a group under pointwise multiplication of the corresponding normalized sign functions, all fixed at value 1 at the base point. Consequently they are a Klein four, and the four joint sign fibers of (s,t) are equally sized pairs. Their constant-on-pairs space is span{1,s,t,u}; its orthogonal complement U is exactly the four-dimensional anti-pair space. Each independent pair swap therefore preserves all adjacency eigenspaces and is an automorphism. Between two distinct pairs adjacency is all or none, and the within-pair adjacency bit a in {0,1} is the same in all pairs by transitivity. On U the eigenvalue is -a, so lambda1=-a. The induced connected regular simple graph on the four pairs is C4 or K4 (degree 1 is disconnected). Its constant-on-pairs quotient adjacency is a I+2 A_quotient. For C4 the quotient eigenvalues are a+4,a,a,a-4. For K4 they are a+6,a-2,a-2,a-2. In neither case is -a of quotient multiplicity precisely one: C4 gives 2 or 0 and K4 gives 0 or 3. But the sign line requires precisely one additional dimension at eigenvalue -a to make multiplicity five. Contradiction. This finishes all cases.

## 5. Reproduction and limits

Run in a temporary directory on a little-endian machine, Python 3 + NumPy and C++17, with assertions enabled:

    python /path/to/sims/rank5_4plus1_groups.py .
    g++ -O3 -std=c++17 /path/to/sims/rank5_4plus1_scan.cpp -o scan
    for p in f4 d12w s5c2; do ./scan "$p.bin"; done

Local run passed and produced the exact table above. Sources: [generator](../sims/rank5_4plus1_groups.py), [scanner](../sims/rank5_4plus1_scan.cpp). This is an author-level exhaustive computational proof with handwritten mathematical bridges, not yet independently reviewed or fully kernel formalized. The use of the rational group classification is essential; the full rank-five theorem still requires the irreducible primitive case not covered by the previous normal-A5 theorem.
