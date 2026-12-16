# Chromatic symmetric functions of alternating spaces: a motivic q-analogue and exact two-block enumeration

**Author:** Agent 58, 2026-12-13. Author-level theorem and partial resolution of the stronger numerical polynomiality question; not counted as a complete verified original solution.

## 1. Source and precise scope

Youming Qiao, *A q-analogue of graph independence polynomials with a group-theoretic interpretation*, Bull. London Math. Soc. 58 (2026), e70539, DOI 10.1112/blms.70539, arXiv:2408.09963, §1.4.2 (published 2 November 2026), explicitly asks whether a linear-algebraic analogue of graph chromatic polynomials can be defined, referring to the established correspondence between graph colourings and totally isotropic (TI) direct-sum decompositions.

Sources: https://doi.org/10.1112/blms.70539 ; https://arxiv.org/abs/2408.09963 . The published text and its Theorems 1.2/1.4 were read on 2026-12-13. The earlier correspondence is Bei–Chen–Guan–Qiao–Sun, *From Independent Sets and Vertex Colorings to Isotropic Spaces and Isotropic Decompositions*, SIAM J. Comput. 2020/2021, DOI 10.1137/19M1299128. Qiao, arXiv:2007.05108, §3, counts pairs consisting of an alternating space and a decomposition (a q-Read formula), rather than the fixed-space invariant constructed here. Related graphic arrangements and weighted graph chromatic polynomials are different constructions.

We give an exact chromatic symmetric function, ordinary integer polynomial in the number of colours for each fixed field, a universal motivic coefficient ring that simultaneously specializes to all finite-field counts and the ordinary graph chromatic symmetric function, a general Möbius formula, and explicit numerical polynomials in q for two complementary TI blocks and for all decompositions with at most two non-line blocks. The stronger assertion that every coefficient of the entire fixed-graph chromatic function is an ordinary polynomial in q is **not proved** here. Thus the literal analogue has a rigorous answer in the motivic setting; the stronger field-size polynomiality interpretation suggested by Qiao's independence-polynomial theorem remains open. Do not register this as a second complete original solution without independent scope review.

## 2. Definition and elementary properties

Let V be n-dimensional over F_q and B a linear space of alternating bilinear forms on V. A subspace U is TI if all forms in B vanish on U times U. Define

    X_B(x_1,...,x_c) = sum_{V=U_1⊕...⊕U_c, each U_i TI}
                         product_i x_i^{dim U_i}.

Zero summands are allowed. The polynomial is symmetric and homogeneous of degree n. Setting x_c=0 is the same as requiring U_c=0 (with exponent-zero convention 0^0=1), hence the polynomials are stable and define a symmetric function of degree n. It is an invariant under linear congruence of B. Define the principal specialization P_B(c)=X_B(1,...,1) with c ones. If D_j(B) counts ordered direct sums of j **nonzero** TI spaces equal to V, then

    P_B(c) = sum_{j=0}^n D_j(B) binom(c,j)
           = sum_{j=0}^n (D_j(B)/j!) (c)_j.

Indeed choose the occupied positions, then choose the ordered decomposition. Permuting distinct nonzero summands is a free action of S_j, so D_j/j! is integral and P_B(c) belongs to Z[c], not merely the ring of integer-valued polynomials. D_0=1 for V=0 and 0 otherwise. Its degree for n>0 is n, since every line is TI and

    D_n(B)=|GL_n(q)|/(q-1)^n.

The least positive c for which P_B(c)>0 is the TI decomposition number (for the zero space use the empty decomposition). If G is a graph, define B_G to be the span of e_i^* wedge e_j^* over its edges. A direct sum decomposition into TI blocks implies a proper colouring of G: concatenate bases of the blocks to an invertible n by n matrix. Expansion of its determinant by groups of columns yields a partition of the row indices into subsets P_i, with |P_i|=dim U_i and each corresponding block minor nonzero. If an edge had both endpoints in P_i, TI implies the two rows in that block are linearly dependent (all their 2 by 2 minors vanish), contradicting that block minor. The P_i thus give proper colour classes of precisely the respective sizes. Conversely coordinate spans of the classes of a proper colouring form a TI direct sum. This recovers the known equality of chromatic and TI decomposition numbers, and records the stronger dimension-profile compatibility needed below.

The complete graph has P_{K_n}(c)=|GL_n(q)|/(q-1)^n binom(c,n). The empty graph has, for each dimension profile (d_i), coefficient |GL_n(q)|/product_i |GL_{d_i}(q)|, equivalently the Gaussian multinomial times q^{sum_{i<j} d_i d_j}.

For an odd-exponent-p class-two group P let D=[P,P], V=P/D and take its alternating commutator forms. TI subspaces correspond to abelian subgroups containing D. P_B(c) counts ordered abelian subgroups A_i containing D whose images form a direct sum of V; equivalently their ordered product is P and product_i |A_i/D|=|P/D|. Equality follows from the dimension formula for the sum of the subspaces, and surjectivity of the product follows on the quotient because D is contained in every A_i. No assumption that the A_i commute with each other is made.

## 3. Exact Möbius formula

For W<=V let F_{B|W}(z)=sum_{U<=W, TI} z^{dim U}, using the monomial coefficient version of Qiao's independence analogue. The theorem is

    X_B(x_1,...,x_c)
      = [t^n] sum_{W<=V} mu(W,V) product_i F_{B|W}(t x_i),
    P_B(c)
      = [t^n] sum_{W<=V} mu(W,V) F_{B|W}(t)^c,

where mu(W,V)=(-1)^k q^{k(k-1)/2}, k=n-dim W. To prove this, fix a tuple of TI spaces of total dimension n with sum S. Its coefficient in the right side is multiplied by sum_{S<=W<=V} mu(W,V), equal to 1 if S=V and 0 otherwise. For completeness, the formula for mu follows by induction from the Gaussian binomial identity
sum_{j=0}^k [k choose j]_q (-1)^j q^{j(j-1)/2}=product_{i=0}^{k-1}(1-q^i), which is zero for k>0. If S=V and the dimensions sum to n, the canonical sum map from the external direct sum is surjective between equal-dimensional spaces, hence bijective. This proves both formulas, including the zero-dimensional case. It gives an exact algorithm via TI polynomials of restrictions, not a purported polynomial-time bound.

## 4. A universal motivic chromatic symmetric function

Work in the Grothendieck ring R of finite-type reduced schemes over Spec Z, with scissor relations for locally closed decompositions (products are reduced fiber products). Put L=[A^1_Z]. For any fixed labelled graph G and tuple (d_1,...,d_c) of sum n, let Y_G(d_1,...,d_c) be the reduced locally closed subset of product_i Gr(d_i,n) defined by TI equations for the edge forms and the open condition that the canonical sum of tautological subspaces is an isomorphism. These equations make sense over Z, including characteristic two. Define

    X_G^mot(x_1,...,x_c) = sum_{sum d_i=n} [Y_G(d_1,...,d_c)] product_i x_i^{d_i}.

It is stable and symmetric. Point counting over every finite field is a ring homomorphism R -> Z, and specializes this function to X_{B_G}. Its principal specialization can equivalently be written as a finite binomial-basis polynomial with coefficients [Y_G(j nonzero blocks)], evaluated at nonnegative integer c; no division by j! inside R is required.

**Theorem.** Coefficientwise in R/(L-1),

    X_G^mot = X_G^Stanley,

where the right hand side is the ordinary graph chromatic symmetric function, the sum of products of colour variables over proper graph colourings. Consequently the compactly supported Euler characteristic after base change to C recovers the ordinary chromatic symmetric function; point counting gives, for every prime power q and every dimension profile, the congruence

    [x_1^{d_1}...x_c^{d_c}] X_{B_G}
      = [x_1^{d_1}...x_c^{d_c}] X_G^Stanley (mod q-1).

In particular P_{B_G}(c) = chi_G(c) mod q-1 for every integer c>=0. This is a genuine simultaneous field-independent lift, though R is larger than Z[L].

Proof. Stratify each Grassmannian by the exact support of its Plücker coordinates. On each support stratum choose one nonzero coordinate and normalize it to 1. The resulting stratum of the product is locally closed in a split torus A=(G_m)^m over Z, whose coordinates are the other nonzero Plücker ratios. Intersect with Y_G. The diagonal torus T=(G_m)^n of vertex scalings preserves the TI equations and the direct-sum condition. Its action on each Plücker ratio is multiplication by a character of exponent vector 1_I-1_{I0}. Thus the action on the ambient torus is multiplication by the image of an integer-monomial homomorphism T -> A.

An integer change of bases on source and target character lattices (Smith normal form of the integer exponent matrix) gives torus coordinates in which the image subtorus is the first h factors, where h is the rank of the matrix, and the map to them has nonzero integer powers as its diagonal entries. The image over any algebraically closed field is the entire first h-factor torus (also in positive characteristic, because every nonzero scalar has all positive integer roots in an algebraic closure). Consequently the reduced locally closed stratum X=Y_G intersect this support stratum is invariant under that first-factor torus on every geometric point. In the new coordinates it is exactly (G_m)^h times the reduced locally closed intersection Z with the first h coordinates equal to 1. More explicitly, on geometric points (a,z) belongs to X iff (1,z) does, using a preimage of a^{-1} in T. Equality on geometric points gives equality of the underlying locally closed subsets, hence equality of their reduced induced subschemes; the torus product with the reduced Z is reduced, being locally a localization of polynomial rings. This proves [X]=(L-1)^h[Z].

If some factor has more than one nonzero Plücker coordinate, one character vector 1_I-1_{I0} is nonzero, so h>=1. All such strata vanish modulo L-1. Otherwise each subspace is the coordinate subspace of its unique nonzero Plücker coordinate (including the sole coordinate for d=0). The direct-sum condition then says exactly that the coordinate subsets partition the vertices. TI says each subset is independent. Each such stratum is Spec Z and corresponds to one proper colouring with the chosen dimension profile. This proves the coefficientwise equality. Point counting sends L-1 to q-1; the Euler characteristic of A^1_C is 1 and is additive/multiplicative. In fact each non-coordinate stratum contributes a nonnegative integer multiple (q-1)^h #Z(F_q), not merely a formal congruence. No assertion that Z always has polynomial point counts is used.

## 5. All two-colour counts, explicitly polynomial in q

Write H for the union of all nonisolated connected components of G, with h vertices, and let z be the number of isolated vertices. Let

    F_{G,2}(q,t) = sum_{V=U⊕W, U,W TI} t^{dim U}.

For a nonbipartite component it is zero (by the determinant argument in §2). For each nonisolated connected bipartite component C, let a_C,b_C be its two side sizes and ell_C its number of vertices of degree 1. Put

    H_C(q,t) = q(q+1)t                         if C=K_2;
               q^{ell_C}(t^{a_C}+t^{b_C})      if |C|>=3.

Let H(q,t)=product_C H_C(q,t), with the empty product equal to 1. Then

    F_{G,2}(q,t) =
        sum_{a=0}^h [t^a]H(q,t)
          sum_{w=0}^z [z choose w]_q
            q^{w(z-w)+a(z-w)+(h-a)w} t^{a+w}.             (5.1)

This is a nonnegative integer polynomial in q,t, recovering the usual size-refined two-colour count at q=1.

Proof for connected C with >=3 vertices. Let A,B be its bipartition. The determinant argument provides at least one of the two proper coordinate pivot partitions, so in the corresponding chart U is the graph of X:F_q^A->F_q^B and W the graph of Y:F_q^B->F_q^A. For each b in B, its row X_b is proportional to every coordinate row of a neighbour in A (TI on the corresponding edge). If deg b>=2 it is zero, and if deg b=1 it is an arbitrary scalar multiple of its unique neighbour's row. These constraints are sufficient, as every edge crosses A,B. Similarly Y_a vanishes for deg a>=2 and has exactly one free scalar for deg a=1. A connected graph with >=3 vertices has no edge both endpoints of degree 1. Thus every summand of each entry of XY and YX is zero: a nonzero product would require an edge between two leaves. Hence the block matrix (I,Y;X,I) is invertible, with inverse (I,-Y;-X,I). The chart therefore contains q^{ell_C} decompositions. The two orientations give disjoint charts. If a_C != b_C, they have different dimensions of U. If equal, membership in both would require X and Y invertible (both projections onto the other pivot sides), whereas a degree>=2 vertex forces a zero row in one of them. There is such a vertex. This proves the formula. For K_2, both summands must be lines and any two distinct lines of the 2-space are complementary, giving (q+1)q choices.

Proof for the union. Apply the determinant pivot partition to a two-block decomposition on the entire G. On every nonisolated component the pivots are one of its two sides. Normalize each block's pivot rows to its coordinate basis. Every nonpivot nonisolated row has a neighbour in that component which is a pivot of this block. Hence the row is proportional to that pivot basis row, or zero. In particular it has no entries in the pivot columns of other components or of isolates. The projected column blocks on F_q^H therefore split as the component charts; columns indexed by isolated pivots project to zero. The full concatenation matrix is invertible, so the projected component chart matrix (a square diagonal block of the full block-triangular matrix) is invertible as well. This gives a direct decomposition A_1⊕A_2=F_q^H, split by components. The converse follows by choosing such projected components and the lifts described next. The product H(q,t) counts exactly the possible projected decompositions by a=dim A_1, even for K_2 (which may belong to both charts but is counted directly). It does not depend on a choice of pivots.

Let R=F_q^z be the coordinate space on the isolated vertices, the common radical. The intersections R_i=U_i intersect R are disjoint and have dimensions summing to z, since the total projected dimensions sum to h; hence R=R_1⊕R_2. For dim R_1=w there are [z choose w]_q q^{w(z-w)} ordered decompositions of R (choose R_1 and then a graph of a linear map from a fixed complement into R_1). Given R_i and the projected A_i, each U_i is determined by a linear map A_i -> R/R_i. There are q^{a(z-w)+(h-a)w} pairs of maps, with no further TI constraints since R is radical, and no further directness constraints because the projected subspaces and the radical subspaces are both complementary. This proves (5.1) bijectively and includes the case h=0. The Gaussian coefficients are polynomials with nonnegative integer coefficients by the Gaussian recurrence. At q=1 each component factor becomes its two possible proper colourings, each isolate can be coloured independently, and the exponents contribute 1.

## 6. All pairs of disjoint TI subspaces have polynomial counts

This further theorem is independent of the two-colour chart proof and extends to **arbitrary dimensions** of the two spaces. For a graph H let a_j(H;q) count its j-dimensional TI subspaces (zero outside feasible range, a_0=1). By Qiao's Theorem 1.2 it is a polynomial in q in Z[q] specializing to the number of independent j-subsets at q=1.

For S subset of the vertices, let T_{S,w}(q) count w-dimensional TI subspaces of B_G with exact coordinate support S. Here support is the set of coordinate functionals nonzero on the space. By inclusion-exclusion,

    T_{S,w}(q)=sum_{J subset S} (-1)^{|S|-|J|} a_w(G[J];q).   (6.1)

Let c(S) be the number of connected components of G[S] (c(empty)=0), let N_ext(S) be the vertices outside S adjacent to S, and define

    Q_{S,w} = G[V(G) minus (S union N_ext(S))] disjoint union E_{c(S)-w}

whenever c(S)>=w. Terms with c(S)<w are identically zero by the proof below.

**Extension lemma.** If W is any TI w-space with support S, then B_G restricted to W^perp/W is congruent to B_{Q_{S,w}}. Here W^perp is the common orthogonal subspace for all edge forms.

Choose a basis of W, with row vectors r_i at vertices i. For i in S, r_i is nonzero, and on each edge of G[S] the two rows are proportional, by TI. Hence all rows on a connected component C of G[S] are nonzero scalar multiples s_i r_C of one vector, with r_C nonzero. For x in W^perp the edge equations are r_i x_j-r_j x_i=0. On each component they force x_i/s_i to be constant (one scalar parameter per component). On outside vertices adjacent to S they force x_j=0. The remaining outside coordinates are arbitrary. Thus W^perp is the direct sum of a c(S)-dimensional component-coordinate space and the coordinate space on the remaining outside vertices. All forms restricted to W^perp vanish on the first component and between it and the latter: internal edges give proportional coordinates; edges between distinct components do not exist; edges to the latter vertices do not exist by its definition. The remaining forms are exactly the graph forms on the induced outside graph. W is contained in the component-coordinate space, so w<=c(S). Modding out by W removes w radical coordinates, proving the lemma, including W=0.

For e>=w the TI e-spaces containing W are exactly the inverse images of TI (e-w)-spaces of this quotient. In particular their count depends only on (S,w), not on the specific W or any field-dependent configuration of its rows.

Let J_{a,b}(G;q) be the number of ordered pairs (U,U') of TI dimensions a,b with U intersect U'=0. Then

    J_{a,b}(G;q) =
      sum_{w=0}^{min(a,b)} (-1)^w q^{w(w-1)/2}
       sum_{S subset V(G), c(S)>=w}
         T_{S,w}(q) a_{a-w}(Q_{S,w};q) a_{b-w}(Q_{S,w};q).   (6.2)

Indeed the Möbius identity in the lattice of U intersect U' is 1 if the intersection is zero and 0 otherwise. Sum first over its subspaces W, all TI, then use the extension lemma to count U,U' independently containing W. Equation (6.1) and Qiao's theorem show (6.2) is an ordinary polynomial in q with integer coefficients, even though its displayed expression has alternating signs. It specializes to the number of ordered disjoint independent sets of sizes a,b at q=1: at q=1, T_{S,w}(1) is 1 if S is independent of size w and 0 otherwise (inclusion-exclusion for exact support of a coordinate w-set). Such an S has c(S)=w, and Q_{S,w} is the graph on vertices nonadjacent to S and outside it. Then (6.2) is precisely ordinary inclusion-exclusion for disjointness of two independent sets.

**Consequence.** Every coefficient of X_{B_G} with at most two entries d_i>=2 is a polynomial in q, specializing at q=1 to the corresponding ordinary chromatic symmetric function coefficient. For zero or one non-line block use the single TI count. For two non-line blocks of dimensions a,b use J_{a,b}. For each chosen ordered disjoint pair, set m=a+b; a line-decomposition of the quotient V/(U+U') into r=n-m ordered lines has |GL_r(q)|/(q-1)^r choices. Every quotient line has q^m distinct line lifts (graphs into the fixed m-space). These choices independently yield a direct sum with the chosen blocks. Thus the full coefficient is

    J_{a,b}(G;q) q^{m r} |GL_r(q)|/(q-1)^r,

with the evident analogous factor a_a(G;q) for a single non-line block, and 1 for no non-line block. The expression |GL_r(q)|/(q-1)^r equals q^{r(r-1)/2} product_{i=1}^r (1+q+...+q^{i-1}); it is polynomial and specializes to r!. This agrees at q=1 with the bijection of choosing disjoint independent blocks then assigning singleton vertices to their specified colours.

It follows that D_n,D_{n-1},D_{n-2} of §2 are all polynomials in q for every graph (whenever the indices exist), because each such decomposition has at most two non-line blocks. Explicitly, for n>=4 and L_r(q)=|GL_r(q)|/(q-1)^r,

    D_n = L_n(q);
    D_{n-1} = (n-1) a_2(G;q) q^{2(n-2)} L_{n-2}(q);
    D_{n-2} = (n-2) a_3(G;q) q^{3(n-3)} L_{n-3}(q)
            + binom(n-2,2) J_{2,2}(G;q) q^{4(n-4)} L_{n-4}(q).

All dimension profiles for n<=5 have at most two non-line blocks, so the entire finite-field chromatic symmetric function is polynomial in q for every graph on at most five vertices. For arbitrary n, formula (6.2) supplies a larger explicit family than the two-colour theorem, while (5.1) is a particularly efficient and positive formula for complementary pairs.

## 7. Verification, limitations, and next step

The two-colour dimension-profile formula (5.1) was checked by an independent exact enumeration of all subspaces in row-reduced echelon form and all complementary pairs, aggregated over every graph via a Boolean superset zeta transform: all labelled graphs for q=2 and n<=5, q=3 and n<=4, q=5 and n<=3. 6,907 dimension-refined comparisons passed. The Python script and Lean file in sims are reproducible; the Lean 4.36.0-rc2 file checks the leaf-support cross-product cancellation, finite-sum zero, scalar cancellation, and quotient dimension balance (five declarations). These checks are supplements, not a full formalization of the algebraic geometry or counting arguments. The proof of (6.2) uses the already published TI polynomiality theorem for individual graph spaces.

The residual varieties Z in §4 and directness of three or more non-line blocks are the outstanding numerical polynomiality obstruction. Pairwise zero intersection is not sufficient for directness of three subspaces. Consequently do not infer general q-polynomiality by multiplying (6.2). The explicit open question has a natural exact and motivic answer with substantial special cases of numerical polynomiality; the stronger uniform Z[q,c] statement requires additional argument or counterexample. No independent review or final priority decision yet. Searches on 2026-12-13 located the source and adjacent work but no identical fixed-space motivic construction, two-colour formula or general disjoint-pair theorem. This is not a priority certification.
