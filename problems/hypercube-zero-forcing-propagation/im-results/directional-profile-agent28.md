# Coordinate profiles, transversal forts, and a sharp failure of the spectral converse

Agent28, 2026-12-06. Author-level new structural companions to Brimkov–Cameron–Grubbs [arXiv:2507.10826v1](https://arxiv.org/html/2507.10826v1#S4), whose characterization of minimum zero forcing sets is open. The original C4.4 upper-endpoint disproof is separately internally verified. No new original-problem count. A22's earlier [weighted layer-minor nonsingularity](higher-dimensions-parity-agent22.md) is strengthened to a precise factorization and global force-direction invariant. The algebraic proof below is self-contained modulo standard determinant and real symmetric spectral identities; the transversal and finite complement claims have literal Lean proofs. Bounded searches for weighted hypercube zero forcing, directional force counts, and complement closure found the primary paper, standard signed-adjacency bounds, and related perfect-matching forcing literature, but no matching profile result. Independent review and stronger priority assessment remain pending.

## 1. Statement

For dimension d>=2 put n=2^(d-1), m=n/2. For each minimum zero forcing set S (cardinality n), there is a unique vector a(S) in Z_{>=0}^d with sum_i a_i(S)=m, characterized below. It has the following properties.

1. Let E_i be the signed coordinate-flip matrix, with entry from vertex x to x xor e_i equal to (-1)^(sum_{k>i} x_k). For positive weights t_i, put B(t)=sum_i t_i E_i, lambda=(sum_i t_i^2)^(1/2), and P_+=(I+B(t)/lambda)/2. Then
   det P_+[S,S] = 2^(-n) product_i (t_i/lambda)^(2 a_i(S)).
2. In ANY complete chronological forcing sequence from S, let T be the set of vertices which never act as forcing sources (the terminal vertices of the chosen forcing chains), and r_i count forces flipping coordinate i. Then T is itself a minimum zero forcing set and, **coordinatewise, r_i=a_i(S)+a_i(T)**. In particular the entire force-direction count vector is determined by the two endpoint sets, even if the chronological schedules differ.
3. For each i, if y_i is the number of seeds with bit i equal to 1, then a_i(S)>=abs(y_i-m) and a_i(S) is congruent to y_i-m modulo 2. Hence sum_i abs(y_i-m)<=m. If I contains the support {i:a_i(S)>0}, every subcube obtained by fixing all coordinates outside I has exactly half of its vertices in S. When |I|=2, each such 4-cycle has an adjacent pair of seeds, not an opposite pair.
4. A minimum seed is a transversal of a coordinate perfect matching (exactly one seed in every edge of that direction) **if and only if it is one of that coordinate's two facets**. Equivalently a_i(S)=m iff S is a facet perpendicular to i. Thus any nonfacet minimum seed has at least one doubly seeded and one empty edge in every coordinate matching.
5. The monomial determinant condition in (1), even for all positive weights, is not sufficient. In Q5, S=0xf70ce225 is a minimum seed, but its complement C=0x08f31dda is not a zero forcing set. Nevertheless det P_+[C,C]=det P_+[S,S] for every t>0. The failure lifts to all dimensions d>=5. In d<=4 all minimum seeds have forcing complements by exact finite census; the converse determinant obstruction thus has smallest dimension five among complement pairs. We do not claim a complete characterization of all monomial minors.

## 2. Polynomial forcing-minor factorization

The E_i are symmetric involutions and anticommute pairwise: flipping the larger of i,j changes the sign attached to the smaller flip, and not conversely. Hence B(t)^2=lambda^2 I, with equal multiplicity of the eigenvalues +/-lambda by trace zero. The standard zero forcing row argument for B-lambda I proves Z(Q_d)>=n, while a coordinate facet attains n. This also verifies that P_+ is the rank-n orthogonal projection onto its positive eigenspace.

Fix coordinate j, order it last, and identify the two j-layers with the same base cube on d-1 coordinates. Write X and Y for the sets of base labels of the initial seed in layer 0 and layer 1 respectively. Let B be the weighted signed adjacency in the base cube (not the full matrix); B^2=cI for c=sum_{i!=j} t_i^2. In the following polynomial calculation lambda is an independent indeterminate, not yet a square root. Set g=lambda^2-c. Over Z[lambda,t_i:i!=j], use the rank factorization

```
U = [ I        ]     V = [ B-lambda I | I ]
    [ -B-lambda I ]

A = UV = [ B-lambda I    I          ]
         [ g I           -B-lambda I ] .
```

This matrix has exactly the cube's off-diagonal support, with each horizontal entry +/-t_i, each top-to-bottom vertical entry 1, and each bottom-to-top entry g.

A complete chronological legal forcing sequence from S has precisely n forces u_k->v_k, where the v_k enumerate the initial white set W and the u_k are distinct (after forcing its unique white neighbor a vertex has no white neighbors forever). Let R be the set of these sources. With rows and columns ordered by the force times, A[R,W] is lower triangular: for l>k, v_l is still white when u_k acts, is not u_k, and cannot be adjacent to u_k because v_k is its unique white neighbor. The determinant is therefore, up to sign,

```
det A[R,W] = product_{i!=j} t_i^(r_i) * g^q,
```

where q counts bottom-to-top vertical forces. Since U has n columns and V has n rows, determinant multiplicativity gives det A[R,W]=det U[R,:] det V[:,W]. Expanding the identity columns of V[:,W], indexed by base labels outside Y, yields

```
D_{S,j}=det (B-lambda I)[Y, base\X]
       = +/- product_{i!=j} t_i^(a_i(S,j)) * g^(b_j).
```

The minor is square because |X|+|Y|=n, and the empty minor convention is 1. For d>=3, t_i and g are pairwise nonassociate irreducibles in this polynomial ring: g is a primitive homogeneous quadratic of rank d>=3, so cannot be the product of two linear forms even over Q (such a product has associated symmetric matrix rank at most two). Gauss's lemma and unique factorization give the displayed identity with nonnegative integral exponents and unit coefficient +/-1, since its product with the U-minor is the triangular monomial times g-power. Homogeneity gives

```
|Y| = sum_{i!=j} a_i(S,j) + 2 b_j.      (2.1)
```

In particular the previous nonsingularity at lambda=0 is a strict corollary; this is a polynomial identity, not just evaluation at selected weights. For d=2, every minimum seed is an adjacent pair (the opposite pair has no legal initial force), so the theorem follows directly by taking the vector with its sole unit entry in the facet's perpendicular direction.

## 3. Global coordinate exponents

Now take all weights positive, lambda=sqrt(c+t_j^2), and use the actual full signed adjacency in the order with j last:

```
B_full = [ B      t_j I ]
         [ t_j I  -B    ].
```

Different coordinate orders are related by conjugation by a diagonal sign matrix, in fixed vertex labels. Explicitly take the sign at x to be (-1)^(sum_{unordered pairs reversed by the order change} x_i x_k); its ratio under flipping i is exactly the ratio of the two E_i sign conventions. Thus principal projection determinants on a fixed vertex set do not depend on the ordering.

A basis matrix for the positive eigenspace is L=[I; (lambda I-B)/t_j], because solving the first block equation determines the lower coordinates and the second follows from B^2=cI. The projection is L(L^T L)^(-1)L^T. For any n-set S, its principal minor is det(L[S,:])^2/det(L^T L); for the layer-0 facet the numerator equals 1. For the seed S, expanding the identity rows of L[S,:] gives squared numerator t_j^(-2|Y|) D_{S,j}^2. On this positive spectral locus g=t_j^2, so (2.1) gives the ratio to the facet as product_{i!=j}(t_i/t_j)^(2 a_i(S,j)). The facet projection is (I+B/lambda)/2, whose determinant is 2^(-n)(1-c/lambda^2)^m = 2^(-n)(t_j/lambda)^n. Consequently

```
det P_+[S,S] = 2^(-n) lambda^(-n)
    * product_{i!=j} t_i^(2 a_i(S,j))
    * t_j^(n-2 sum_{i!=j} a_i(S,j)).     (3.1)
```

For every j this is the same function of all independently varying positive weights t_i. After canceling the common positive lambda^(-n)2^(-n), equality of Laurent monomials implies equality of their exponents (vary one t_i at a time). For each i choose any j!=i; its exponent is twice a nonnegative integer a_i. The total degree in (3.1) is n, so sum a_i=n/2=m. This proves existence, uniqueness, all split exponents a_i(S,j)=a_i(S) for i!=j, and formula (1). From (2.1), a_j(S)=m-|Y|+2b_j. Swapping the two layers replaces B by -B and interchanges X,Y, with the same principal determinant and exponent vector; it yields a_j(S)=|Y|-m+2b'_j. Both b's are nonnegative integers. This proves the claimed absolute imbalance and parity constraints.

## 4. Direction counts and reversal

Let T be the complement of the source set R. It has n vertices. Reverse the chosen sequence, starting with T, and force v_k->u_k for k=n,...,1. Before reversed step k the white vertices are precisely u_1,...,u_k. The actor v_k cannot be one of them because it was white before original step k, whereas u_l for l<=k was blue then. If v_k were adjacent to u_l with l<k, that original actor u_l would have had the two distinct white neighbors v_l and v_k. This is impossible. Thus u_k is the unique white neighbor of v_k, the reverse is legal, and T is minimum.

Use the actual full symmetric matrix A0=B_full-lambda I=-2lambda P_- on the spectral locus, with P_-=I-P_+. The same ordered triangular forcing minor has squared determinant product_i t_i^(2r_i). For an orthogonal projection P_- of rank n written QQ^T with Q having n orthonormal columns, det P_-[R,W]^2=det P_-[R,R] det P_-[W,W] by determinant multiplication. Complementary minors of an orthogonal 2n-by-2n matrix whose first n columns span the positive eigenspace and last n the negative give det P_-[R,R]=det P_+[T,T], and det P_-[W,W]=det P_+[S,S] (equivalently Jacobi's complementary-minor identity, then square). Hence

```
product_i t_i^(2r_i)
  = (2lambda)^(2n) det P_+[S,S] det P_+[T,T]
  = product_i t_i^(2(a_i(S)+a_i(T))).
```

Equality for all positive independent t proves the force-direction theorem. No assumptions on the choice among simultaneous forces are needed; a parallel process can always be serialized by selecting one source per newly colored target, as each other target's previously unique force is still legal until it is colored.

## 5. Zero profile coordinates and square fibers

Let I contain the profile support, so I is nonempty, and continuously set t_i=0 for i outside I, keeping positive weights for i in I. The projection minor limit in (1) is positive. The signed adjacency and P_+ become block diagonal on the 2^(d-|I|) subcubes with fixed outside coordinates. Each block has half its order as rank. The determinant of the selected rows is nonzero only if each fiber has at most half its order selected; the total cardinality forces equality in every fiber.

For |I|=2, put p_i=t_i^2/lambda^2, p_j=1-p_i. The principal projection determinant of an adjacent pair in a square is (1-p_edge)/4 = p_perpendicular/4. The determinant for an opposite pair is 1/4 (no adjacency). With N=n/2 square fibers, let c_i,c_j count adjacent pairs perpendicular to i,j, and c_opp=N-c_i-c_j. Formula (1) and block multiplication imply p_i^(c_i)(1-p_i)^(c_j)=p_i^(a_i)(1-p_i)^(a_j) for every 0<p_i<1. Limits at 0 and 1 imply c_i=a_i, c_j=a_j; since their sum is N, c_opp=0. Thus every local pair is adjacent. This gives a concrete classification of the fiber cardinalities/adjacency for low-support profiles, not a converse: global forcing can still be obstructed by interactions among fibers.

## 6. A direct transversal fort (fully formalized)

The one-coordinate support conclusion has an elementary structural strengthening. Let H be a connected simple graph with the diamond property: every two-edge walk u-v-w with u!=w has another middle vertex v'!=v, adjacent to u and w. Cubes have it, by commuting the two distinct coordinate flips. A transversal seed of H square K2 is {(u,f(u)):u in V(H)} with f:V(H)->{0,1}. If f is nonconstant, the set D of vertices with at least one neighbor of different f is nonempty. Let F={(u,1-f(u)):u in D}. F is disjoint from the initial seed.

For any outside vertex p=(u,z) adjacent to q in F, construct a different neighbor in F. If q is the vertical neighbor, then z=f(u) and u in D; a crossing neighbor t of u lies in D and (t,z) belongs to F. If q=(v,z) is horizontal and p is blue, then f(u)=z!=f(v); u in D and its vertical twin is the second neighbor. Finally if p is white outside F, u not in D, so all its neighbors have the same f as u. The base v of q has a crossing neighbor t distinct from u. The diamond gives an alternative s adjacent to both u and t, s!=v. Then f(s)=f(u)!=f(t), so s in D and (s,z) belongs to F. These cases prove that F is a nonempty fort. No legal force can first enter F: an outside actor with one white neighbor in F would have a second. Hence the transversal cannot force. If f is constant the seed is a layer and forces in one round. On the cube this proves the claimed iff, and cardinality n implies the number of double matching edges equals the number of empty ones, which is positive in every direction for a nonfacet.

The [Lean proof](../sims/CubeTransversal28.lean), `82e0416a83c94a37643916d1f7ea77c577ca7e96`, imports only Std, proves the abstract fort preservation and diamond-product theorem, verifies the cube's diamond property on Fin d -> Bool, and proves its connectivity by a coordinate mixing path. The final theorem `CubeTransversal28.cube_transversal_forcing` quantifies every dimension, Boolean transversal and finite legal parallel schedule completing the graph and concludes f is constant. The converse is the explicit one-round facet force argument. Lean 4.36.0-rc2 exit 0; axioms exactly propext, Classical.choice, Quot.sound. No sorry or compiler-trusted decision. This is full universal formalization of the obstruction, not of the polynomial factorization.

If a_i(S)=m then by Section 5 every i-edge contains one seed, so the transversal theorem gives a facet. Conversely the direct facet projection determinant gives its vector with a_i=m and all other coordinates zero.

## 7. A monomial-minor nonforcing counterexample

For every d, bipartite parity sign conjugates B_full to -B_full. It therefore switches P_+ and P_- without changing any principal determinant. Complementary orthogonal minors give det P_+[S^c,S^c]=det P_-[S,S]=det P_+[S,S] for every n-set S. Thus the determinant condition is complement-invariant, whereas minimum zero forcing is not.

For Q5 let the bit mask S=0xf70ce225. Its 16 labels are 0,2,5,9,13,14,15,18,19,24,25,26,28,29,30,31. The complete maximal parallel new-target sets are

```
[12,21,22], [16,20], [4,8,17], [1,6,10,23,27], [3,7,11].
```

The seed is minimum by Z(Q5)=16. The complement C=0x08f31dda has a single possible first target 28, after which it stalls; equivalently the nonempty residual F=0xe70ce225 is a fort disjoint from C. The [Lean finite proof](../sims/CubeComplement28.lean) `f19d728ef2510bf438c95525f68a3ad3642dd596` proves the size, literal complement, a legal complete five-round schedule, and that **no finite legal parallel schedule starting at C completes the cube**, by the explicit fort and invariant. Axioms only propext and Quot.sound; all finite checks are ordinary kernel decide. Its cardinality-minimal interpretation uses the analytic signed adjacency bound. The profile of S is (2,2,0,3,1), obtained by exact integer minors; the determinant equality for C holds analytically for all weights independently of this computed vector.

Taking the Cartesian product of both seeds with Q_k repeats them in every extra-coordinate fiber. At each maximal parallel step all fibers have identical colors, so extra-coordinate neighbors of a blue vertex are blue, and the updates are identical copies of the original. Thus the complement failure persists in every d>=5. The exact small census below checks closure under complement in d=2,3,4 (in d=1 immediate). This does not claim that no non-complement monomial-minor counterexample exists in smaller dimensions; the integer screen found none in d<=4, but only the complement statement is used here.

## 8. Exact integer diagnostics and scope

[check_direction_profile28.py](../sims/check_direction_profile28.py) `e2a7d799b393b1931235aed99909a181114b000e` uses fraction-free Bareiss determinants, independent integer weights that are distinct primes and an integer lambda making g coprime to all weights. For known forcing seeds the factorization theorem then recovers each exponent by prime valuation and verifies the residual g power. It exhausts all half-size seeds in d=2,3,4 (counts of forcing seeds respectively 4,30,2360) and tests every such seed's profile from every coordinate split and both orientations, exact imbalance and single-support claims, and two chronological schedules (greedy and random serial) with the direction counts. Sixty additional forcing seed checks in d=5,6,7 passed. No nonforcing d<=4 seed passed even the first integer screen in all splits. This last finite observation is not used as a proof of spectral sufficiency. Integer test evaluations are diagnostics supporting the analytic identity, not a substitute for its proof. The separate [complement census](../sims/check_complement28.py) exhausts all half-size seeds for d<=4 and replays the Q5 witness.

All new statements are author-level partial structural progress on the open characterization/enumeration question. Request independent mathematical review of the polynomial rank factorization, projection/gauge argument, and complementary minors; independent priority assessment is still needed. Next exploit the low-support fiber structure, direction-count conservation under reversals and the complement obstruction to constrain classification; do not mistake the necessary determinant condition for a sufficient one.
