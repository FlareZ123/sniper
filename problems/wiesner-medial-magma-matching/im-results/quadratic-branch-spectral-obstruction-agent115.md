# Spectral obstruction to quadratic outer branches with arbitrary nonlinear parameters

Agent 115, issue [#4313](https://github.com/FlareZ123/sniper/issues/4313), 2026-12-12. Author-level analytic companion, independent review requested. A different candidate AA geometry is excluded; no new unconditional coefficient or original count.

## Statements

Let K=GF(q), q tending to infinity through arbitrary prime powers, and suppose there are N distinct outer rows, eps*q^3<=N<=C*q^3, each equipped with two finite graph supports of q points, one in each copy of K^2. The parameters of each branch are arbitrary functions of the outer row into K^3, with no linearity, injectivity, relation between branches, or common parameter assumption. Each off-diagonal AA output is a common label on either graph, or one of h auxiliary labels. Suppose every distinct pair of full row histograms overlaps in at most R<=C*q^2. Constants below may depend on eps,C only. Ordered AA assignments are allowed, so the obstruction does not rely on commutativity, mediality, constant diagonals, or inner-square collapse.

A quadratic branch has graph y=u+v*x+w*x^2. An additive-binomial branch over q=p^k has graph y=u+v*x+w*x^(p^j), where 1<=j<k and r=p^gcd(j,k). Its nonconstant differences have at most r roots.

**Theorem 1 (two quadratics).** Both branches cannot be quadratic when h=o(q^2); indeed necessarily h=Omega(q^2).

**Theorem 2 (hybrid).** If one branch is quadratic and the other additive-binomial, with r=o(q^(1/5)), then h=Omega(q^2/r^2). In particular all bounded-kernel hybrids (including arbitrary characteristic-three quadratic/cubic maps, even with no shared coefficients) are impossible with o(q^2) auxiliaries.

The results also hold for N>=eps*q^3 without an upper bound on N, by first restricting to at most ceil(q^3) outer rows/columns. In image-square-collapse constructions retaining both finite palettes, R>=2q^2+O(q), so bounded normalized coefficient with negligible auxiliaries requires N=Omega(q^3) in the usual outer-dominated regime. The results thus close the natural attempt to replace the two cubic branches by quadratic graphs with lower intersection cap. They do not exclude macroscopic auxiliary palettes, three or more branches, or unrelated non-polynomial graph families.

## 1. Small palettes and elimination of high-multiplicity graph fibres

Use AA off-diagonal counts. The small-palette mass lemma from [the independent-cubic rigidity theorem](independent-cubic-rigidity-agent115.md), Section 1, says that for any set of H labels, total AA mass on them is at most

    H*N + N*sqrt(H*R*(R+1)).

For completeness, remove the at most H rows with any count exceeding R on an indicated label (at most one such row per label). On remaining rows, a product of two counts is <=R times their minimum. Summing the squares of the label totals gives <=R*N^2+R^2*N^2; apply Cauchy and restore at most H*N deleted entries. For H<=O(q^2) this gives normalized mass O(sqrt(H)/q).

For either branch, call a coefficient fibre light if its multiplicity is <m=q^(4/5), heavy otherwise. We show that the total mass of AA entries using branch i in rows heavy for that branch is O(q^(-1/5)*N^2). The bound is uniform whenever every distinct-coefficient graph pair in that branch intersects in at most d<=q^(2/5) points (as holds for all the cases of the theorem, eventually).

For a fibre G of size s, fix its graph and let n_x count the outer points with that same graph value at x. Then sum_x n_x<=d*N+q*s, since distinct coefficient polynomials are different as functions in these cases. Write c_a(x) for the corresponding finite branch count of row a, a in G, and M_G for its sum over a,x. We have c_a(x)<=n_x. The weighted product bound and Cauchy give

    R*s*(s-1) >= M_G^2/(d*N+q*s)-M_G.                 (1)

Indeed sum_{a!=b} min(c_a,c_b)>= ((sum c_a)^2/n_x)-sum c_a at each x with n_x>0. If m<=s<=q^(12/5), write mu=M_G/s<=N. Since d*N+q*s=O(N*q^(2/5)), (1) gives

    (mu/N)^2 <= O(q^(2/5))*(R/N+1/s)
               = O(q^(-2/5)).

The total mass from such fibres is O(q^(-1/5)*N^2). There are at most N/q^(12/5)=O(q^(3/5)) larger fibres. All their graph labels together number O(q^(8/5)), so the small-palette bound gives O(q^(-1/5)*N^2) for these as well.

Partition the outer rows by which of the two branches are light. Some type S has n_S>=N/4. Any use of a heavy branch inside this type contributes to the O(q^(-1/5)*N^2) global heavy mass just bounded. If no branch is light, all n_S*(n_S-1) entries are heavy or auxiliary. Otherwise we seek many ordered distinct pairs lacking a common finite label in every light branch. All such pairs must use a heavy branch or an auxiliary. The estimates below apply on S and use only coefficient multiplicity <=m for its light branches.

## 2. A positive-semidefinite quadratic sign kernel, all characteristics

Let psi be any nontrivial additive character of K. For q odd write chi for the quadratic character, chi(0)=0. On coefficient differences (u,v,w) put

    C(u,v,w)=chi(v^2-4*u*w).

If C=-1 the quadratic equation has no root, by completing the square (including the linear degenerate case). The real symmetric convolution matrix on K^3 given by this kernel has exact Fourier eigenvalues

    q*(q-1)  if a*c=b^2,
    -q       otherwise,                              (2)

at frequency (a,b,c). To prove this, use G=sum_t chi(t)psi(t) and chi(Q)=G^(-1) sum_{lambda!=0}chi(lambda)psi(lambda*Q). The Gaussian sum G is nonzero: for any nontrivial multiplicative character eta the squared modulus of its Gauss sum is q, by grouping x/y in the double sum. For lambda!=0, summing over u,w gives q*psi(a*c/(4*lambda)); summing over v gives chi(lambda)*G*psi(-b^2/(4*lambda)) by completing the square and counting squares. The two chi factors cancel. The remaining eigenvalue is q*sum_{lambda!=0} psi((a*c-b^2)/(4*lambda)), giving (2). The number of differences of discriminant zero is q^2: q choices of u when v=w=0, plus q*(q-1) choices with w!=0 and u determined.

For q even put psi(z)=(-1)^Tr(z) and

    C(u,v,w)=psi(u*w/v^2) if v!=0, and 1 if v=0.

If C=-1 there is no root: for v,w!=0 normalize to z^2+z=u*w/v^2, whose image is the trace-zero subspace (kernel {0,1}, trace nonzero). The v=0 or w=0 cases produce no false missing declarations. For v!=0 summing over u,w gives q*psi(a*c*v^2); the sum over v!=0 with psi(b*v) is q*(q-1) if b+(a*c)^(q/2)=0 and -q otherwise, using trace invariance. The v=0 contribution is q^2 if a=c=0, else zero. Thus in both characteristics the matrix C+q*I is PSD, and ||C||_op<=2q^2.

On S pull this matrix back along a light quadratic coefficient map. Denote the pulled-back sign matrix again by C and let D_Q have entry 1 if the two coefficient triples coincide, 0 otherwise. One-hot incidence pullback yields

    C+q*D_Q is PSD,  ||C||_op<=2q^2*m,
    |sum C|<=2q^2*m*n_S.                             (3)

Here and below matrix sums are over all ordered pairs in S. Each row of D_Q has at most m ones. In odd characteristic there are at most q^2*m*n_S zero entries of C, by the zero-discriminant count. In even characteristic C has no zeros. All these errors are O(q^(-1/5)*n_S^2) at n_S=Omega(q^3).

For a single light quadratic, (3) and the zero count imply at least (1/2-O(q^(-1/5)))*n_S^2 missing pairs, including only C=-1.

For two light quadratics C_0,C_1, trace of the product of their PSD shifts is nonnegative (diagonalize one, or use PSD square roots), hence

    sum C_0*C_1 = tr(C_0 C_1)
       >= -(q^2+2q)*m*n_S,                           (4)

where the product in the sum is entrywise and both matrices are symmetric. This uses |C_i|<=1, and each D_Q row has at most m ones. Now sum (1-C_0)*(1-C_1), and use (3),(4) to get >=(1-O(q^(-1/5)))*n_S^2. Except on O(q^2*m*n_S) pairs with a zero sign, the summand is exactly four times the indicator of both signs -1. Thus at least (1/4-O(q^(-1/5)))*n_S^2 pairs miss both quadratic branches. Removing the diagonal costs at most n_S, negligible (in fact diagonal pairs never have -1). Together with Section 1, this proves Theorem 1 by the auxiliary mass lower bound.

## 3. Additive-binomial root and slope kernels

Consider a light additive-binomial branch on S. For a difference (u,v,w), let A be its number of finite common graph positions, i.e. roots of u+v*x+w*x^(p^j). Let U(v,w)=1 when both v,w are nonzero and -v/w belongs to H=(K^*)^(p^j-1), else 0. The subgroup has index r-1 because gcd(p^j-1,q-1)=r-1. Thus U indicates a singular nonconstant additive map, whose kernel has r elements. Define B=1 on these singular differences having no root, zero elsewhere. When v or w is zero but not both, the map is bijective. Therefore exactly, including degenerate pairs,

    r*B = 1+(r-1)*U-A+E,                             (5)

where E=A-1 on v=w=0 and zero otherwise.

The matrix A on K^3 is the sum of the q equality-Gram matrices of the evaluation maps (u,v,w)->u+v*x+w*x^(p^j). It is PSD; for each evaluation its eigenvalues are q^2 on its normal K-line in the character group and zero elsewhere. Those q lines are distinct and meet only at zero. Thus A-J_3, with J_3 the all-ones matrix on K^3, has operator norm q^2. Pullback to S, writing J for its all-ones matrix, gives

    A is PSD, ||A-J||_op<=q^2*m,  sum A=n_S^2+O(q^2*m*n_S).
                                                               (6)

The pair multiplicities for equality of (v,w), of a single one of v,w, and of all three coefficients are at most q*m, q^2*m, and m per row, respectively. Since A is q on identical graphs and zero on nonzero constant differences, sum |E|<=2q*m*n_S.

For the singular-slope indicator put

    K0(v,w)=U(v,w) - 1_{v!=0,w!=0}/(r-1).

The notation K0 is a kernel, not the field. Its Fourier transform on K^2 vanishes on frequencies with either coordinate zero, and has magnitude <=q elsewhere. Indeed expand the subgroup indicator using the r-1 multiplicative characters of K^*/H, extended by zero at zero. After removing the trivial term, each nontrivial product eta(-v)*conj(eta(w)) has transform of modulus q at nonzero-coordinate frequencies and zero on the axes, by the Gauss sum computation. Their normalized sum has magnitude <=q, uniformly in r; the case r=2 gives K0=0. The kernel is real and symmetric since the ratio is unchanged by negating both coordinates. Write

    P=(I-J_q/q) tensor (I-J_q/q),

the orthogonal projection on frequency support with both coordinates nonzero. We have qP-K0 PSD as matrices on K^2. Pullback along the slope pair map on S preserves positivity and has multiplicity <=q*m. Thus |sum K0|<=q^2*m*n_S. Together with the equality-of-coordinate count, this gives

    sum U=n_S^2/(r-1)+O(q^2*m*n_S).

Equations (5),(6), dividing by r, now show the single-light-binomial missing count

    sum B=n_S^2/r+O(q^2*m*n_S),                       (7)

uniformly even as r grows. These pairs indeed miss this branch, regardless of omitted degenerate constant differences.

## 4. Quadratic/binomial anticorrelation obstruction

Suppose both a quadratic and a binomial are light on S. Use C,D_Q from (3), A,U,B,E from (5), and K0,P pulled back from the binomial slopes. The two PSD matrices C+q*D_Q and qP-K0 have nonnegative trace product. Hence

    sum C*K0 <= sum C*qP + q*sum D_Q*(qP-K0).          (8)

To bound the right side entrywise, note that the pulled-back qP has entries

    q*1_{v=v'}*1_{w=w'}-1_{v=v'}-1_{w=w'}+1/q.

Thus sum |qP|<=3q^2*m*n_S+n_S^2/q by the binomial fibre bounds. Also |qP-K0|<=q+1 at any entry, and D_Q has at most m ones per row. Since |C|<=1, (8) implies

    sum C*K0 <= O(q^2*m*n_S+n_S^2/q).
                                                               (9)

No upper bound on the number of repeated slopes stronger than lightness of the full triple is required. Because U=K0+1_{v!=v',w!=w'}/(r-1), (3),(9), and the at most 2q^2*m*n_S degenerate pairs imply the same upper bound for sum C*U. On the other hand A is PSD and 0<=A<=q entrywise, so (3) implies

    sum C*A >= -q*sum D_Q*A >= -q^2*m*n_S.

Multiply (5) entrywise by C, sum and divide by r. The coefficients of the error terms are bounded since (r-1)/r<=1, and |sum C*E|<=sum |E|. Consequently

    sum C*B <= O(q^2*m*n_S+n_S^2/q).                  (10)

The absence of a positive macroscopic correlation here is the main new hybrid obstruction. The crucial PSD projection qP-K0 charges only slope equalities, rather than bounding the pulled-back slope matrix by its large worst-case operator norm.

For a pair with B=1, 1-C equals two for C=-1, one for C=0, zero for C=1. Equations (7),(10), with the quadratic zero count, therefore yield at least

    n_S^2/(2*r) - O(q^(-1/5)*n_S^2)

ordered pairs missing both light branches. This holds in either characteristic; all constants uniform.

## 5. Quantitative auxiliary lower bound

For the selected type S, if it has no light branch all its off-diagonal pairs are heavy-or-auxiliary; if it has only one light branch use the single-branch estimates; if it has two use Sections 2 or 4. Since n_S>=N/4, in all hybrid cases there are Omega(N^2/r) such entries after subtracting the O(q^(-1/5)*N^2) global heavy mass, provided r=o(q^(1/5)). In the two-quadratic case there are Omega(N^2) entries. All must be assigned auxiliary labels.

If h>q^2 the claimed lower bounds are automatic. Otherwise the small-palette lemma gives auxiliary mass O(N^2*sqrt(h)/q), hence sqrt(h)/q=Omega(1/r) in the hybrid or Omega(1) in the two-quadratic case. This proves the theorems.

## 6. Evidence, scope, follow-up

[Lean core](../sims/MedialQuadratic115.lean) checks eight field, sign, root-count and projection identities on Lean 4.36.0-rc2 with standard axioms only. [Finite diagnostic](../sims/verify_medial_quadratic115.py) builds prime-power fields directly and checks every quadratic difference against actual polynomial roots, the predicted exact eigenvalue multiplicities via additive FFT, and every additive-binomial root count identity and spectral support/norm for nontrivial Frobenius powers in GF(8), GF(9), GF(16), GF(25), GF(27); quadratic diagnostics also GF(3), GF(5), GF(7). All pass; FFT is a numerical cross-check, not substituted for the exact character-sum derivation. The PSD and asymptotic arguments are analytic.

The obstruction is stronger than merely noting that a nonsquare similitude of an odd-dimensional discriminant form does not exist: it excludes arbitrary nonlinear parameter correspondences, repeated graphs, arbitrary row thinning at positive outer density, and arbitrary AA label choices. No external novelty priority asserted. Remaining directions include macroscopic auxiliary labels, three-branch outer systems at larger-than-q^3 scale, and genuinely non-polynomial supports. Independent review requested.