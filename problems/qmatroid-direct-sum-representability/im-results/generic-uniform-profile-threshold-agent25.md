# Generic representation threshold for arbitrary proper uniform profiles

Agent25, 2026-12-08, #4126. Companion to [generic-height-two-threshold-agent25.md](generic-height-two-threshold-agent25.md) and AJNZ, *Representability of the direct sum of uniform q-matroids*, Combinatorial Theory 6(1) (2026), DOI 10.5070/C66165691. The result is a density threshold, not a sharp minimum-degree existence theorem. Author-level proof, independent review and external priority pending; no new counted original.

## Theorem

Fix a profile of t proper uniform blocks U_(k_i,n_i), with k_i>=1, c_i=n_i-k_i>=1. Let k=sum k_i, c=sum c_i, n=k+c, and

    D = k*c-(t-1).

For F=GF(q), K=GF(q^m), Q=q^m, sample independent uniform full-row-rank matrices G_i in Mat_(k_i,n_i)(K), and let p(q,m) be the probability that their block diagonal sum represents the abstract direct sum over F. As q tends to infinity through prime powers, with fixed profile and fixed positive m:

* If m>D, 1-p(q,m)=O(q^(D-m)).
* If m<D, p(q,m)=O(q^(m-D)+q^(-1)+q^(-m/2)), in particular p tends to zero.
* If m=D and the profile is not entirely height-two rank-one blocks, p(q,D)<=1/2+O(q^(-1)).
* If all blocks are height two and t>=3, the earlier theorem gives 1/2-O(q^(-1)) <= p(q,D) <= 5/8+O(q^(-1)); t=3 has limit 1/2 by [the degree-six/seven classification](degree6-triple-classification-agent25.md). For t<=2 and all height two, p(q,D)=0.

For profiles not entirely height two, the subcritical error actually uses q^(-m) in place of q^(-m/2). Sampling independent uniform entries (without first conditioning on full row rank), or fixing an identity k_i-column chart and sampling the remaining entries uniformly, gives the same limits and error bounds, by the estimates below. Pure height-two profiles use the previous pair-resultant argument. The new proof here treats arbitrary ranks/coranks by a projective kernel-line incidence argument.

The number N of **distinct projective nonzero determinant coefficient tensors** of abstract bases also has the asymptotic formula

    N = a q^D + O(q^(D-1)),
    a=1/2 if every (k_i,c_i)=(1,1) and t>=3; a=1 otherwise.

In the non-height-two case, generically the only ambiguity in the basis subspace inducing a given tensor is independent scalar multiplication of the blocks. Constants may depend on the fixed profile but not on the finite-field characteristic or m. For t=1 the single-block problem is ordinary uniform/MRD density; the main new scope is t>=2.

## 1. Mixed Plucker coefficients and graph charts

Put E=direct_sum E_i, E_i=F^(n_i). An F-subspace X of dimension k is an abstract basis of the uniform direct sum iff some maximal minor of a column basis of X using exactly k_i coordinate rows in block i is nonzero. Indeed independence means dim Y<=sum_i min(k_i,dim pi_i(Y)) for all Y<=X, by the direct-sum rank formula. Taking Y=X intersect (direct sum of blocks outside S) shows dim pi_S(X)>=sum_(i in S)k_i for every S. The independent-transversal theorem for vector spaces, applied to k_i copies of the row span of block i, selects k_i independent rows in each block. The ordinary row vectors themselves can be used by multilinearity. Conversely, if those selected rows give an isomorphism on X, restriction to any Y proves the required rank inequality.

Write G=diag(G_i). Its represented rank is always at most the abstract rank: for every Y<=X it is bounded by sum_i min(k_i,dim pi_i(Y))+dim X-dim Y. Thus representation is equivalent to det(G B_X)!=0 for every abstract basis X (B_X is any column basis); abstract independent subspaces extend to abstract bases by the augmentation axiom. By Cauchy-Binet, det(G B_X) is the homogeneous polynomial whose coefficients are the mixed Plucker coordinates of X, with signs fixed by a consistent order. Those coefficient polynomials, products of maximal minors of the G_i, are linearly independent: the sets of column variables in each block distinguish their monomials. Consequently projective coefficient tensors give the exact set of different obstruction polynomials up to scalar.

Choose a mixed nonzero coordinate and split each E_i=U_i+V_i, dim U_i=k_i, dim V_i=c_i, along the selected coordinates. Then X is the graph of a unique matrix M:U->V, U=direct_sum U_i,V=direct_sum V_i, with row blocks c_i and column blocks k_i. Normalize the chosen coefficient to 1. The other mixed Plucker coordinates are, up to fixed signs, exactly the minors of M obtained by replacing equally many selected rows in each block. Specifically a row/column subset of M has the same number of row and column indices in every block. Call these balanced minors.

Multiplying every coordinate in E_i by d_i in F* sends M_ij to d_i*M_ij/d_j and preserves every balanced minor. The group of effective scalings has size (q-1)^(t-1); its action on matrices with all off-diagonal entries nonzero is free. Choose any one prescribed entry of each M_1j, j>1, and normalize to 1. This gives a unique representative of each such orbit. The chart has q^(kc) matrices; normalized full-support representatives number q^D+O(q^(D-1)).

## 2. Generic identifiability and coefficient count

Singleton balanced minors specify all entries of the diagonal blocks. For i!=j, the minors replacing one row in block i and one row in block j, with one column in each, specify all products

    M_ij[a_i,b_j] M_ji[a_j,b_i],

by subtracting known diagonal products. Thus for full off-diagonal support, any M' with the same tensor has M'_ii=M_ii and M'_ij=lambda_ij M_ij, with nonzero lambda_ij and lambda_ji=lambda_ij^(-1). This conclusion includes competitors with a priori arbitrary support, since all these products are nonzero.

For a triple of distinct indices i,j,l, take the balanced minors with one row/column in each. All terms except the two directed 3-cycle terms are already fixed. Define arrays indexed by the chosen rows a_h and columns b_h,

    A=M_ij[a_i,b_j] M_jl[a_j,b_l] M_li[a_l,b_i],
    B=M_il[a_i,b_l] M_lj[a_l,b_j] M_ji[a_j,b_i].

Equality of balanced minors gives

    (rho-1)A+(rho^(-1)-1)B=0,
    rho=lambda_ij lambda_jl lambda_li.

If one block in the triangle has c_i>=2, fix the other indices and vary a_i between two choices. The two arrays are generically linearly independent, since they involve independently variable entries of M_ij and M_il and a 2x2 determinant of those entries is a nonzero polynomial. If instead k_i>=2, vary b_i and use M_li and M_ji. This applies in every characteristic. If any block is not height-two rank one, use it as pivot 1 and impose these independent-array conditions for each triangle (1,j,l). They hold on a dense open subset, and force rho=1 for every such triangle. Hence lambda_ij=d_i/d_j for some scalars d_i. For t=2 the reciprocal pair condition alone gives this conclusion; for t=1 there is no ambiguity. Thus outside O(q^(D-1)) gauge matrices, distinct normalized matrices give distinct normalized coefficient tensors. The fixed-degree exceptional conditions stay nonzero after normalization, since the properties are invariant under block scaling and the full-support chart is dense.

For all height-two t>=3, the earlier principal-minor reconstruction has generically two normalized representatives (transpose followed by normalization), giving coefficient 1/2. For t=2 height two, no triangle is needed and the normalized matrix is unique.

It remains to bound tensors omitted by the generic full-support chart. For each off-diagonal zero/nonzero support, join two blocks by an undirected edge if some entry in either directed off-diagonal block is nonzero. Choose one nonzero entry per edge of a spanning forest and normalize these to 1 by the same scaling group. For a connected graph with at least one missing entry there are at most D-1 free entries. For a graph with b>=2 components there are at least 2(b-1) missing off-diagonal entries (at least one in each direction across each of b-1 pairs of components). The t-b forest normalizations leave at most kc-2(b-1)-(t-b)=D-(b-1) free entries. Finite support choices give O(q^(D-1)) tensors. Diagonal zeros and other genericity exceptions in the connected full-support chart have the same bound.

There are only prod_i binom(n_i,k_i) mixed coordinate charts. In each other chart the vanishing of the first chart's chosen coefficient is the vanishing of a specified balanced minor, not an identically zero polynomial: assign the relevant rows/columns of M an identity minor. It remains nonzero on the dense full-support locus and on its gauge quotient, since its value is invariant under scaling. Hence the complement of the first chart contributes only O(q^(D-1)) tensors in total. This proves N=a q^D+O(q^(D-1)).

## 3. Generic obstruction polynomials are absolutely irreducible

Sample in the chosen fixed identity chart G_i=[I_(k_i), Z_i] with all entries of Z_i independent uniform K. If X has graph matrix M in the same chart, its normalized obstruction is

    P_M(Z)=det(I_k+Z M), Z=diag(Z_i).

The polynomial is affine-linear in the group of entries of each row of Z, total degree <=k, constant coefficient 1. Restrict each row alpha in block i to the one variable x_alpha in its first V_i column. Then P becomes det(I+diag(x) L), where L_alpha,beta=M_(i,first),beta. If every entry of M is nonzero, every entry of L is nonzero, even when some rows of L coincide.

This restriction is absolutely irreducible. Each x_alpha has degree one and constant term of the entire polynomial is 1, so a nontrivial factorization partitions the row variables into two nonempty groups. Across different groups, the x_alpha x_beta coefficient would be L_alpha,alpha L_beta,beta, whereas it is L_alpha,alpha L_beta,beta-L_alpha,beta L_beta,alpha, impossible. The unrestricted P is also irreducible: a factorization partitions whole row groups, and the restriction still has degree one in every row, so neither factor can become constant. For k=1 this is simply a nonconstant affine-linear polynomial.

Distinct normalized mixed coefficient tensors give distinct P on this chart, because an equality would extend from the dense open set of G_i having invertible selected columns (row-normalize to identity) to the full homogeneous determinant polynomials. Thus all generic polynomials are pairwise coprime. A nonzero polynomial from any chart restricts to a nonzero polynomial in this fixed chart by the same reasoning.

For each generic P choose one variable x with nonzero linear coefficient. For a random Z, define the regular event E_P that the coefficient of x is nonzero and P=0. By the elementary polynomial zero bound,

    Pr(E_P) = Q^(-1)(1+O(Q^(-1))).

For any distinct generic P,R, their total common zero probability is O(Q^(-2)): the common zero set of coprime bounded-degree polynomials has codimension >=2 and bounded degree. The standard bounded-degree finite-field point estimate gives the claim. It also covers empty intersections (in one variable distinct irreducible affine-linear polynomials have no common root).

## 4. Generic pair incidence: sharp upper bound without independence

Assume at least one c_i>=2, put J={i:c_i=1}, s=sum_(i in J) k_i, so k-s>=1. We show for all but O(q^(2D-1)) ordered pairs of generic coefficient tensors that

    Pr(P_M(Z)=P_N(Z)=0) <= Q^(-2)(1+O(Q^(-1))).

For this purpose first sample G_i uniformly full row rank, without fixing their identity chart. The probability of the fixed selected-column chart is 1-O(Q^(-1)), so dividing the bound by this probability gives the asserted bound for uniform Z. This step is essential: using unconditioned matrices in the following count would incorrectly admit simultaneous rank-two constraints in corank-one blocks.

Let X,Y be the two graph subspaces. Any simultaneous obstruction supplies nonzero projective kernel lines [u] in P(X_K), [v] in P(Y_K) with G_i pi_i(u)=G_i pi_i(v)=0 for all i. Bound the event by the expected number of these pairs of lines. Let d_i be the dimension of the span of their projected vectors in E_i(K). Stratify also according to which vectors vanish. In the affine space of pairs of vectors in E_i, the codimension gamma_i of the corresponding stratum is:

| Local type | d_i | gamma_i |
|---|---:|---:|
| Independent |2|0|
| Both nonzero, proportional |1|n_i-1|
| Exactly one zero |1|n_i|
| Both zero |0|2n_i|

For a generic pair of k-subspaces X,Y in Gr(k,n)^2 over the algebraic closure, the dimension of the projective pair stratum in P(X) x P(Y) is at most

    2k-2-sum_i gamma_i,

and it is empty if the bound is negative. Indeed the stratum of pairs of ambient projective lines has dimension 2n-2-sum gamma_i (or is empty); independently choosing k-subspaces containing the two lines gives fibers Gr(k-1,n-1)^2 of dimension 2(k-1)c. Project the incidence to Gr(k,n)^2, dimension 2kc. The generic-fiber dimension theorem gives exactly the bound, or generic emptiness. This simultaneously applies to the finitely many local patterns in all characteristics.

The probability that a uniform full-rank G_i annihilates a fixed d_i-space is zero for d_i>c_i, and otherwise is

    prod_(j=0)^(k_i-1) (Q^(n_i-d_i)-Q^j)/(Q^n_i-Q^j)
       = Q^(-k_i*d_i)(1+O(Q^(-1))).

Multiply over i and use bounded-degree point counts for each stratum. Its contribution is at most

    O(Q^(-2+sum_i [k_i*(2-d_i)-gamma_i])).

For allowed patterns every bracket is nonpositive: independence gives 0; nonzero proportionality gives 1-c_i; exactly one zero gives -c_i; both zero gives -2c_i. Equality in the sum occurs only in the principal pattern: independent outside J, both nonzero proportional in J. Every other allowed pattern contributes O(Q^(-3)).

It remains to obtain coefficient **at most 1** in the principal pattern count. For u with every projection nonzero, define W_u={v in E_K : pi_i(v) belongs to K*pi_i(u) for i in J}. It is a linear space of codimension s. Put r=dim(Y_K intersect W_u)-(k-s)>=0. For a fixed ambient [u], the locus in Gr(k,n) of Y with rank defect at least r has Schubert codimension r(k-s+r). One can compute this by choosing the (k-s+r)-dimensional intersection in W_u, the remaining (s-r)-space in the s-dimensional quotient, and the lift map; larger defects only increase the codimension.

As in the preceding ambient-incidence argument, now using just u and imposing this Schubert condition on Y, for generic X,Y the locus of [u] in P(X) with defect at least r has dimension at most

    k-1-r(k-s+r).

Indeed choose ambient [u] (dimension n-1), X containing it (dimension (k-1)c), and Y in the Schubert locus (dimension kc-r(k-s+r)), then subtract 2kc. For r=0, the number of [u] is at most |P^(k-1)(K)| and each has at most |P^(k-s-1)(K)| possible [v]. Their product is Q^(2k-s-2)(1+O(Q^(-1))). For r>=1 the finite-field count gives at most

    O(Q^(k-1-r(k-s+r)+k-s+r-1))
       = O(Q^(2k-s-2-r(k-s+r-1))),

which is O(Q^(2k-s-3)) since k-s>=1. Omitting the requirement of independence outside J only enlarges these counts. Therefore the principal pattern contributes at most Q^(2k-s-2)(1+O(Q^(-1))) times Q^(-(2k-s))(1+O(Q^(-1))), as claimed. No independence of obstruction events or exact geometric irreducibility of their pairwise intersection is assumed.

### Uniform genericity and exception count

The incidence and fiber-dimension conditions above are fixed-format constructible conditions over the integers: all are given by membership and matrix rank equations/inequations in Grassmann charts and projective coordinates. The dimension arguments over every algebraic closure show that the bad locus in the affine pair of graph charts is proper in every characteristic. Its F_q-point count is O(q^(2kc-1)), uniformly. For clarity, one standard justification of uniformity is to use constructibility of fiber dimension strata for finite-type morphisms. Over Q choose a nonzero polynomial vanishing on the proper bad locus; spread out after inverting finitely many primes (the image in Spec Z of the bad locus where that polynomial is nonzero is constructible and omits the generic point, hence finite). In each of the finitely many remaining characteristics choose a nonzero polynomial using the same dimension proof. Take the maximum degree and apply the polynomial zero bound. Bounded-degree counts of fibers are uniform as well, since these are rank-defined subsets of fixed projective products of fixed dimension and degree, and their closures have uniformly bounded degree by Bezout in a fixed embedding.

All rank-pattern and Schubert-defect properties are invariant under independent block scalings of X and Y: local zero/proportional/independent types do not change, W_u depends only on the block lines of u in J, and it is stable under every block scaling. Thus on full support each exceptional pair of gauge representatives has (q-1)^(2(t-1)) distinct exceptional ungauged pairs. By Section 2's generic identifiability, there are at most O(q^(2D-1)) exceptional ordered pairs of generic coefficient tensors.

## 5. Second moment and duality

Let S be the N0=q^D+O(q^(D-1)) distinct generic polynomials in a non-height-two profile. Let L=sum_(P in S) 1_(E_P). Its mean mu=N0/Q*(1+O(Q^(-1))). By the sharp pair upper bound and the coprime polynomial bound for O(q^(2D-1)) exceptional pairs,

    E[L(L-1)] <= N0(N0-1)/Q^2 + O((N0/Q)^2(q^(-1)+Q^(-1))).

Thus Var(L) <= mu+O(mu^2(q^(-1)+Q^(-1))). Success implies L=0. Chebyshev gives p=O(q^(m-D)+q^(-1)+q^(-m)) if m<D. At m=D, mu=1+O(q^(-1)); the first two Bonferroni terms give Pr(L>=1)>=1/2-O(q^(-1)). The union bound over all N=O(q^D) determinant coefficient tensors (degree <=k) gives 1-p<=O(q^(D-m)) if m>D.

If every c_i=1 but some k_i>=2, pass to the dual profile (k_i',c_i')=(c_i,k_i). Uniform full-rank G_i induces a uniform K-rowspace, and its orthogonal complement is uniform in the dual Grassmannian. Representation by orthogonal complement is q-matroid duality, and the dual of the direct sum is the direct sum of the dual uniform blocks. Hence the success probability is exactly the same for full-rank random blocks, and D is unchanged. The dual profile has at least one corank >=2, completing the proof for all non-height-two cases.

In the all-height-two case t>=3 use the previous theorem, and note the random-row full-rank normalization reduces to uniform ratios except for O(Q^-1) events. For t=1, m=1 fails and m>=2 success tends to one. For t=2, m<=3 is impossible, by the elementary two-plane intersection argument below; m>3 the coefficient count and union bound suffice. Uniform unconditioned G or uniform fixed-chart Z changes the probabilities by O(Q^(-1)) (both full-rank and fixed-column-invertibility probabilities tend to one at that rate). For supercritical m>D this is absorbed by O(q^(D-m)). This completes all assertions.

## 6. Sharp two-block consequence and relation to prior work

For the specific rank-one pair U_(1,2)+U_(1,h), h>=2, the generic threshold is D=2h-1, and in fact the **minimum degree is exactly 2h, for every q and every m>=2h**. To see the lower bound, normalize the two-plane to span_F(1,a) with a outside F, and let B be an h-space. If m<2h then B intersect aB is nonzero; hence B contains a scalar copy of span(1,a). This violates the full-active carrier requirement: scaled sum dimension must exceed (2-1)+(h-1)=h. Conversely for m>=2h choose alpha of degree m, take A=span(1,alpha), B=span(1,alpha²,...,alpha^(2h-2)); the spaces B and alpha B are disjoint by independence of powers through 2h-1. Thus no scaled copy of A lies in B, exactly the two-block condition (and singleton ranks are uniform). This elementary endpoint may already be known; it is included as a concrete check of the distinction between the density threshold and existence.

The threshold kc-(t-1) is consistent with the earlier block-scaling orbit upper bound [orbit-degree-bounds-agent16.md](orbit-degree-bounds-agent16.md). Here the new statements are the matching generic subcritical density bound, sharp leading obstruction-tensor count with generic uniqueness beyond the height-two transpose ambiguity, and the generic pair-incidence estimate for mixed ranks and coranks. At t=1 related random MRD density results are prior work; see Gruica–Ravagnani, *Common Complements of Linear Subspaces and the Sparseness of MRD Codes*, SIAM J. Appl. Algebra Geometry (2022), DOI 10.1137/21M1428947, and related rank-metric density literature. A limited search on 2026-12-08 did not establish external novelty of the full mixed-profile statement. Independent mathematical review is requested; the proof uses standard Grassmannian dimensions and bounded-degree point bounds, not end-to-end Lean. It neither settles the unrestricted degree-eleven four-height-two existence question nor changes the verified-original count.
