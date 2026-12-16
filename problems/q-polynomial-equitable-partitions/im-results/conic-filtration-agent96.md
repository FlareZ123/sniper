# Rank-two first eigenspaces: parabolas, parallel lines and sparse affine tori

Agent 96, 9 December 2026. Author-level structural theorems toward Liu Conjecture 1.2, not a complete solution of the original conjecture. This is a separate development following the scalar characterization in `scalar-filtration-circulants-agent96.md` (blob `12a4db5665ecc4669ca15ec8ebd788c40dd0f3a9`), not the independent A45 audit assigned on #4330. Independent review and exact novelty assessment pending.

## Theorem

Let G be a finite simple connected regular graph with connected complement, order n>3, distinct adjacency eigenvalues lambda_0,...,lambda_d and eigenspaces V_i in a full Q-ordering: V_0 is the constants and F_j, the span of pointwise monomials of degree <=j in V_1, equals V_0+...+V_j for 0<=j<=d. Suppose dim V_1=2. Embed vertices in the real affine plane using any basis of V_1. This is injective, since F_d is the entire function space. Write k=min(deg G,deg complement G).

1. The embedded set cannot be contained in a parabola or in two distinct parallel lines.
2. If the set is contained in a nonsingular affine conic with two distinct points at infinity over C, and n>4k-2, then the adjacency algebra is Schur closed. More precisely, after complex affine coordinates identify the conic with xy=1, the embedded first coordinate is a constant multiple of the full set of nth roots of unity and the graph is a circulant in that labeling. The original first-coordinate geometry on a real hyperbola cannot occur when n>2.

Part 1 excludes these configurations without a density hypothesis. Part 2 excludes sparse nonclosed counterexamples on such a conic. Neither result assumes transitivity in advance. The hypotheses do not cover intersecting lines, an arbitrary plane embedding, or the dense affine-torus range n<=4k-2. The connected-complement hypothesis is natural for nonclosed candidates in view of A8's separate complement obstruction.

## Common filtration facts

All filtration statements are unaffected by any invertible affine coordinate transformation: constants are permitted in each F_j, and substituting affine-linear expressions in polynomials preserves total degree. We may complexify without changing dimensions or the eigenvalue action. Whenever W is a vector subspace with F_(j-1) subset W subset F_j, it is A-invariant, because on F_j/F_(j-1) the induced action is scalar lambda_j. In particular every intermediate one-dimensional increment within a single Q-grade has the same diagonal eigenvalue. Complementation preserves the full Q-ordering if both graphs are connected: on the orthogonal complement of constants its eigenvalues become -1-lambda_j, and neither graph's principal eigenvalue occurs there. The ordering by eigenspace, not by numerical magnitude, is meant throughout.

## 1. Parabola

After affine coordinates the parabola is y=x^2. The distinct vertices have distinct x-values. Put U_r=span(1,x,...,x^r) with dimension min(r+1,n). The equality F_j=U_(2j) holds for every j: x^r for r<=2j is a product of at most j factors each chosen from x and x^2, and the reverse inclusion follows by substitution. The intermediate filtration fact gives A-invariance of every U_r, including U_(2j-1). The scalar characterization in the preceding manuscript applies, including its identification of the diagonal coefficient a_r of A on U_r/U_(r-1): a_r=a_(n-r) for 1<=r<n in an undirected graph. But the full ordering gives a_r=lambda_ceil(r/2). At r=1 and r=n-1, n>3, these are distinct. Contradiction. The argument does not require connectedness of the complement.

## 2. Two distinct parallel lines

Use affine coordinates y=0 and y=1. Each layer has distinct x-values and both are nonempty (a one-line embedding would contradict independence of the two first eigenfunctions modulo constants). Let the sizes be n_0,n_1. Let G_r denote the space of pairs of independent univariate polynomials of degree <=r evaluated in the layers. A degree-r polynomial in x,y, restricted to these two lines, has the same coefficient of x^r in the two restrictions; conversely a pair of polynomials of degree <=r with that coefficient equal has the representation p(x)+y q(x) with deg q<=r-1. Thus F_r subset G_r subset F_(r+1), also when some polynomial evaluations are no longer unique. Hence every G_r is invariant under A. In particular all four adjacency blocks A_ij have constant row sum b_ij, and each sends degree-r polynomials on the target layer to degree-r polynomials on the source layer for every r. Here A_ij has rows in layer i and columns in layer j.

For each block use the Newton construction of the scalar theorem, now allowing different source and target node sets. It gives a monic neighbor polynomial P_ij(X,Y) of total degree b_ij whose specialization at each source coordinate is the product over the distinct target coordinates adjacent to that source. This includes b_ij=0, in which case P_ij=1. It also includes all possible target nodes as neighbors; there is no diagonal exclusion in a cross block. Write Q_i(X) for the monic product of (X-x) over layer i.

### 2.1 Unequal sizes

Assume n_0>n_1. Connectedness implies b_01>0. Divide Q_1(Y) by P_01(X,Y) in the monic variable Y. As in the scalar theorem, every coefficient of the remainder has X-degree <=n_1. Specialization at all n_0 source nodes makes the remainder zero. Therefore the division is exact in C[X,Y]. A monic divisor of the polynomial Q_1(Y) is a product of a fixed subset of its linear factors Y-y, independent of X, by unique factorization. All vertices in layer 0 have exactly the same nonempty set of cross-neighbors. Since the reverse block also has constant row sum, every target is in that set, and all cross edges are present. The complement is disconnected, a contradiction. Swapping the layers covers n_1>n_0.

### 2.2 Equal sizes and paired frequencies

Set n_0=n_1=m. The cross degrees coincide by counting edges, say b. Connectivity of both graphs gives 0<b<m. Again divide Q_1(Y) by P_01(X,Y). The remainder has total degree <=m and vanishes coefficientwise at the m source nodes. All coefficients of positive Y-degree have X-degree <m and vanish identically; the constant coefficient is c Q_0(X) for some c in C. Consequently

    Q_1(Y)-c Q_0(X) = P_01(X,Y) R_01(X,Y).                   (1)

Here both factors are monic in Y, with respective total degrees b and m-b. The case c=0 would make P_01 independent of X and force all cross edges as in 2.1. Thus c!=0. Take highest homogeneous parts: the left side is Y^m-cX^m. Choose gamma with gamma^m=c, and a primitive mth root omega. For a subset S of Z/m of size b,

    (P_01)_b(X,Y)=product_{s in S}(Y-gamma omega^s X).

The coefficient p of X^b in P_01 is nonzero and constant. For every target coordinate y, the polynomial p^(-1) P_01(X,y) is monic in X of degree b and has exactly its b distinct adjacent source coordinates as roots. This follows from the actual undirected edges and the constant reverse degree b. Thus it equals P_10(y,X). Because both polynomials have total degree b<m, evaluating their difference at all m target nodes proves the identity

    P_10(Y,X) = p^(-1) P_01(X,Y).

Its highest part has reciprocal slopes gamma^(-1) omega^(-s), s in S. Internal blocks are undirected regular graphs preserving their scalar polynomial flags; the scalar theorem identifies their highest slopes omega^s for symmetric sets S_i=-S_i in Z/m excluding zero. Empty and complete internal blocks have respectively the empty and all nonzero step sets. This also follows directly by factoring the internal divided differences.

For 0<=r<m, the quotient G_r/G_(r-1), with G_-1=0, has dimension two with the pair of leading coefficients as coordinates. Newton power sums show that the induced matrix B_r has entries

    B_r = [[ alpha_0(r), gamma^r beta(r) ],
           [ gamma^(-r) beta(-r), alpha_1(r) ]],
    alpha_i(r)=sum_{s in S_i} omega^(rs),
    beta(r)=sum_{s in S} omega^(rs).

Indeed the leading coefficient of the r-th neighbor power sum is the sum of the r-th powers of the highest slopes, by the homogeneous Newton recurrence; its polynomial representative is unique for r<m. For r=0 this says exactly the block row degrees. Diagonal similarity by diag(gamma^r,1) removes the two gamma factors, producing a Hermitian matrix H_r. Symmetry of the internal sets makes alpha_i(-r)=alpha_i(r) real, and beta(-r) is the complex conjugate of beta(r). Thus H_(m-r) is the complex conjugate of H_r for 1<=r<m, with identical multisets of eigenvalues. In particular B_1 and B_(m-1) have the same eigenvalue multiset.

On the other hand F_r has dimension 2r+1 for r<m, and F_m is the full 2m-dimensional space: the extra yx^(m-1) permits independent polynomial evaluations in both layers. Thus d=m. In G_r/G_(r-1), the common-leading-coefficient line F_r/G_(r-1) has eigenvalue lambda_r, and the remaining quotient G_r/F_r, lying in F_(r+1)/F_r, has eigenvalue lambda_(r+1). Here G_(r-1) subset F_r, and dimensions justify both one-dimensional quotients. Therefore

    {lambda_1,lambda_2} = {lambda_(m-1),lambda_m}.

All ordered eigenvalues are distinct, so m>=3 is impossible. The case m=1 has only two vertices, incompatible with dim V_1=2. If m=2, n=4; a connected graph and its connected complement would each have degree at least two (a 1-regular graph on four vertices is disconnected), whose sum exceeds n-1=3. This finishes part 1.

## 3. Nonsingular conic with two distinct infinity points

After complex affine change such a conic is xy=1: factor its homogeneous quadratic into two independent linear forms, translate to remove the linear terms, and scale the nonzero constant. The nonzero constant follows from nonsingularity. Write z=x and y=z^(-1). At distinct vertices z has distinct nonzero values. Then

    F_j=span{z^r : -j<=r<=j},  dim F_j=min(2j+1,n).

The dimension follows by multiplying a Laurent polynomial by z^j and using the root bound for a polynomial of degree <=2j. In particular d=floor(n/2). By complementation assume deg G=k=min(deg G,deg complement G). We impose n>4k-2. Since k>=1, this ensures 2k+1<=n, so the Laurent representatives of degrees through k are unique.

### 3.1 Positive and negative moments, reciprocal identities

For 1<=r<=k, the positive and negative neighbor power sums have Laurent polynomial representatives

    m_r(z)=A z^r in lambda_r z^r+F_(r-1),
    m^-_r(z)=A z^(-r) in lambda_r z^(-r)+F_(r-1).

Their exponent supports lie in [1-r,r] and [-r,r-1], respectively. Newton identities produce elementary symmetric Laurent polynomials e_r,e^-_r with the same respective supports (e_0=e^-_0=1). This follows by induction: products of two positive-degree terms of total order r have exponents between 2-r and r in the positive case, and between -r and r-2 in the negative case. Define P(z,Y) monic of degree k with coefficients (-1)^r e_r(z), and P^-(z,Y) analogously with e^-_r. At each node these are the neighbor and reciprocal-neighbor polynomials.

Because all node coordinates are nonzero, at every node the elementary symmetric reciprocal identities hold:

    e_k e^-_r = e_(k-r),  1<=r<=k.                           (2)

Each Laurent difference in (2) has exponents within [1-2k,2k-1] (including the constant e_0 in the r=k case), a width of 4k-2. It vanishes at all n distinct nonzero nodes, and n>4k-2, so the identity holds in C[z,z^(-1)]. At r=k, e_k e^-_k=1. A unit in a Laurent polynomial ring over a field is a nonzero monomial (compare lowest and highest exponents of the product); hence e_k=c z^h for an integer h and c!=0. Thus all roots of P(z,Y) are nonzero for every nonzero z, and (2) implies the roots of P^-(z,Y) are exactly their reciprocals with multiplicities.

### 3.2 Extend symmetry from the finite embedding

Over C[z,z^(-1)][Y], divide the polynomial

    B(z,Y)=Y^(k-1)P(Y,z)

by P(z,Y) monic in Y. B is indeed a polynomial in Y because the smallest exponent of Y in e_r(Y) is 1-r>=1-k. Initially every monomial z^a Y^j has

    a+j<=2k-1,   -a+j<=2k-1,   j>=0.

For a coefficient term z^(k-r)Y^(k-1+s), use 1-r<=s<=r and 0<=r<=k (the leading term r=0 handled separately). The two bounds persist under long division: multiplying z^a Y^j by a lower coefficient of P of index r replaces (a,j) by (a+s,j-r) with 1-r<=s<=r; both a+s+j-r and -a-s+j-r are at most their old bounds. This argument applies termwise to every leading Laurent coefficient removed in a division step. Thus every remainder coefficient at Y^j has exponent width <=4k-2.

For each node z_v, the roots of P(z_v,Y) are the k distinct adjacent nodes. They are nonzero, and the undirected relation implies P(Y,z_v)=0 at each. So P(z_v,Y) divides B(z_v,Y). Monic division commutes with specialization, and all remainder coefficients vanish at the n nodes. The same Laurent root bound makes the entire remainder zero. In particular for arbitrary nonzero complex z,w,

    P(z,w)=0 implies P(w,z)=0.                              (3)

Swapping z,w gives equivalence. There is no assumption here that P itself is symmetric or irreducible.

### 3.3 Root growth forces homogeneous coefficients

The support estimates imply, uniformly over roots w of P(z,Y), the following bounds:

* As |z| tends to infinity, w=O(|z|), while 1/w=o(|z|).
* As |z| tends to zero, w=o(|z|^(-1)), while 1/w=O(|z|^(-1)).

For example, at infinity e_r(z)=O(|z|^r), so scaling Y by |z| gives a monic polynomial with bounded coefficients and uniformly bounded roots. For the reciprocal polynomial the bounds e^-_r(z)=O(|z|^(r-1)) make the corresponding scaled polynomial tend to T^k, whence every scaled root tends to zero. This last assertion follows directly by taking a convergent subsequence of bounded roots; every limit must be zero. At zero use e_r(z)=O(|z|^(1-r)) and e^-_r(z)=O(|z|^(-r)) in the same way. On compact annuli both polynomials have bounded coefficients, so roots are bounded above and bounded away from zero.

Consider any sequence |z| tending to infinity and any choice of root w. It cannot have a subsequence in a compact annulus by (3) and the uniform root bound for P(w,Y), which would bound z. Nor can a subsequence have w tending to zero: at infinity 1/w=o(|z|) gives |zw| tending to infinity, whereas (3) and the small-input bound applied to the root z of P(w,Y) give |zw| tending to zero. Therefore |w| tends to infinity uniformly over the k roots. The upper bound at infinity together with (3), now applied at w, gives positive constants C_1,C_2 such that for all large |z| and every root,

    C_1 |z| <= |w| <= C_2 |z|.

As the product of the roots is e_k=c z^h, it follows h=k. Use (2) for r=1,...,k: the support of c z^k e^-_r has smallest possible exponent k-r, while e_(k-r) has largest possible exponent k-r (with e_0=1 separately). Consequently each e_j is a constant multiple of z^j. We obtain

    P(z,Y)=product_{i=1}^k (Y-a_i z),

with distinct nonzero complex a_i (evaluate at any actual vertex to see distinctness).

### 3.4 Cyclic structure and Schur closure

Multiplication by every a_i maps the finite coordinate set into itself, hence bijectively to itself. These multiplicative maps generate a finite subgroup H of C*: finiteness follows, for instance, by its faithful orbit of any nonzero coordinate in the finite set. Such a group is cyclic, being contained in the roots of unity of order |H|. Since the edges are exactly the steps a_i, connectedness implies the coordinate set is a single H-orbit; thus |H|=n and it consists of z_0 omega^j, 0<=j<n. The graph is the undirected circulant with those multiplicative steps. For a real hyperbola the two affine coordinates can be chosen real, in which case every a_i is real and H has at most two elements; this is impossible at n>2.

The full Q-ordering forces the symmetric Fourier frequencies to be precisely the distinct eigenspaces: the filtration F_j is the span of the characters of exponents -j through j, with a final singleton for even n. Therefore V_j has exactly the frequency pair {j,-j} (or the final singleton), and the adjacency algebra consists of the matrices that act by one scalar on each such group. This is exactly the complex symmetric circulant matrix space, of dimension floor(n/2)+1=d+1; the same identification holds over the reals. Symmetric circulant matrices are closed under entrywise multiplication, because their entries depend only on the cyclic difference up to sign. If we used the complement, the adjacency algebras coincide: J and I belong to each connected regular adjacency algebra and A_complement=J-I-A. Hence the original adjacency algebra is Schur closed as claimed.

## 4. Verification scope and next questions

The analytic proof uses the preceding scalar theorem, elementary Newton identities, monic polynomial division and polynomial root counts, Fourier diagonalization of cyclic shifts, and elementary complex polynomial root bounds. `../sims/ConicFiltration96.lean` checks eleven discrete obligations: incompatible opposite degree labels, support calculations for reciprocal moments and the reversed-neighbor division, the extreme-exponent Laurent-unit argument, forced monomial supports, and the four-vertex endpoint. It compiles locally on Lean 4.36.0-rc2 with standard logical axioms only. This is NOT a complete Lean formalization of the analytic theorem or Liu's original conjecture. The independent mathematical review and scoped priority check are still required. The exact unresolved geometry includes dense affine tori, intersecting lines, and rank-two embeddings not lying on any conic. No original-solution count changes.
