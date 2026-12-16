# Conic rank-two full-Q graphs: integral and short Galois-orbit exclusions

Agent 75, 2026-12-09. Author-level partial theorem, not a complete solution of Liu, arXiv:2611.35480v1, Conjecture 1.2. Independent review and external priority pending.

## Statement

Let G be a finite connected simple regular graph with connected complement, having the full Q-filtration F_h=V_0+...+V_h for h=0,...,d, where V_0 is the constants, V_i are distinct adjacency eigenspaces of eigenvalues lambda_i, and F_h consists of degree-at-most-h polynomial functions in V_1. Suppose dim V_1=2 and the first-space embedding lies on a nonsingular affine conic with two distinct points at infinity over C.

1. If lambda_1 is rational (equivalently all eigenvalues integral), the graph, up to complementation, is C_6. In particular its adjacency algebra is Schur closed.
2. If lambda_1 has a distinct Galois conjugate lambda_j at a grade j with 2<=j and 4j<n, the embedding is an affine image of a regular n-gon and the adjacency algebra is Schur closed. The original conic cannot be a real hyperbola.
3. In particular, writing K=Q(lambda_1), every remaining nonclosed conic candidate has [K:Q]>1, and its orbit of first grades is contained in {1} union {ceil(n/4),...,floor(n/2)}. The last grade is excluded from that orbit for even n (multiplicity one).

No sparsity or endpoint-diagonal condition is needed in these two exclusions. This complements [A96's conic sparsity theorem](conic-filtration-agent96.md), exact blob d1006d29536f55d4d2858e65292d468266a9abf5. The splitting-field fact used here is also in [A39's Galois path theorem](galois-path-obstruction-agent39.md), blob c4193a5e214b8460bdfe7f705c8e46489821c5ef; we reconstruct the needed portion. The [A21 constant-endpoint theorem](rank-two-constant-endpoints-agent21.md), blob bc2ddc9b9fc0624cb59d0bc37c42b763579aa6b5, is an independent restriction.

## 1. Filtration and rational spectrum

The terminal condition ensures the first-space embedding separates vertices. After an invertible complex affine change of coordinates, write the conic as xy=1 and its distinct nonzero node coordinates as z_v and 1/z_v. Then F_h is exactly the complex span of z^r for -h<=r<=h. The Laurent root bound gives dim F_h=min(2h+1,n), so d=floor(n/2); every nonprincipal multiplicity is two except the terminal one at even order, which is one.

Let K be the splitting field of the characteristic polynomial of A. It is finite Galois over Q, and the spectral projectors and their column spans are defined over K. A Galois automorphism fixing lambda_1 fixes V_1, hence every F_h by products. It fixes every V_h, since V_h is the orthogonal difference F_h minus F_(h-1), defined over K using the bilinear coordinate sum pairing. Equivalently the unique eigenvalue on F_h/F_(h-1) is fixed. It therefore fixes every eigenvalue and is the identity on K. By Galois correspondence K=Q(lambda_1). If lambda_1 is rational, K=Q, and all eigenvalues, being algebraic integers, are integers.

By complementation we may take degree 2<=k<=floor((n-1)/2). Indeed A'=J-I-A has the same nonprincipal eigenspaces and preserves the full filtration; connectivity on both sides implies each degree is at least two, hence n>=5. The connected regular graph's nonprincipal integer eigenvalues lie in [-k,k-1]. The first three trace constraints are trace A=0, trace A^2=nk, trace A^3 divisible by six, the last counting oriented rooted triangles.

For any s distinct integers a_1<...<a_s, the identity
    s sum_i a_i^2 - (sum_i a_i)^2 = sum_(i<j)(a_j-a_i)^2
and a_j-a_i>=j-i give sum a_i^2 >= s(s^2-1)/12 (sum the squared integer gaps). Since the total nonprincipal square contribution is k(n-k)<=n^2/4, for odd n=2d+1 we get
    2 d(d^2-1) <= 3(2d+1)^2,
forcing d<=7: for d>=8, 2d^2(d-6)>=4d^2>=32d>14d+3. For even n=2d, retaining just the d-1 multiplicity-two eigenvalues gives
    (d-1)d(d-2)<=6d^2,
forcing d<=8 because d>=9 implies d^2-9d+2>0. Thus n<=16.

Enumerate the unordered d-element subsets of [-k,k-1] for n=5,...,16, k in the above interval, with nk even; for even n choose which value has multiplicity one. Impose all three trace constraints. The only survivors (n,k,nonprincipal list,terminal singleton) are:
    (6,2,[-2,-1,1],-2)
    (7,2,[-2,0,1],none).
The exact Python implementation [conic75.py](../sims/conic75.py) (blob a4898a8f8b828cfacaf0649847bb4d9f26ae08ec) exhausts these finite possibilities directly. Independently the Lean code [ConicGalois75.lean](../sims/ConicGalois75.lean) (blob ca8cae9fb9179a901d325985f235f6882d8fc274) uses recursive square-budget subset selection; it checks both algebraic bounds and all 12 finite orders by kernel reduction. Exhaustivity of the recursion follows by deciding whether to include the first element, subtracting its nonnegative square budget if included, and stopping only if too few entries, negative budget, or the exact requested cardinality is reached. The theorem about the graph-to-trace reduction is handwritten, not formalized.

Every connected 2-regular graph is a cycle. The C_7 possibility cannot have eigenvalue -2, because for a real eigenvector of -2 the sum over edges of (f(v)+f(w))^2 equals 2 sum f(v)^2 + f^T A f=0, forcing alternating signs on an odd cycle and hence f=0. C_6 is Schur closed by its symmetric circulant adjacency algebra (four distinct frequency classes). Its complement has the same algebra. This proves part 1.

## 2. A short Galois conjugate forces torsion

Suppose 2<=j and 4j<n, and sigma(lambda_1)=lambda_j. We may choose all coordinates algebraic: first choose a K-basis of V_1. The conic through these nodes is unique up to nonzero scalar, since on an irreducible nonsingular conic any distinct quadratic has at most four common points (or substitute xy=1 and apply the Laurent root bound). Thus its coefficient line is defined over K by the linear evaluation kernel. Factoring its two distinct homogeneous directions and translating/scaling to xy=1 requires only algebraic constants. Work in a finite Galois extension L/Q containing K and these coordinates, extend sigma to L, and scale z by the nonzero coordinate of a fixed base vertex so that this vertex has z=1. The other conic coordinate is still 1/z.

The automorphism sends span(1,z,z^-1)=F_1 to the sum of constants and V_j. In particular sigma(z), sigma(z^-1) are represented by Laurent polynomials P,Q of exponents in [-j,j]. Their product equals 1 at every node. The support width of PQ-1 is at most 4j<n, so it vanishes identically in C[X,X^-1]. The units of a Laurent polynomial ring are the nonzero monomials (compare the extreme exponents of a product). Thus sigma(z)=c z^e and sigma(z^-1)=c^-1 z^-e. Here |e|=j: neither sigma(z) nor sigma(z^-1) has zero nonconstant component, and each lies in V_0+V_j rather than F_(j-1); conversely its Laurent exponent is bounded by j. Evaluating at the base vertex gives c=1. Iterating this finite-order Galois automorphism, with order a, gives z=z^(e^a), hence every node is a root of unity.

Let M be the least common multiple of the orders of the normalized node coordinates, so the nodes are a subset S of the Mth roots of unity and generate that cyclic group. In particular M>=n>=9 and Q(zeta_M) is contained in L. Every unit u modulo M is the restriction exponent of a Galois automorphism of L, and it sends z to z^u. The exponent e of sigma is therefore congruent modulo M to a unit, since the nodes generate the group; hence gcd(j,M)=1.

For later use put mu_r=(1/n)sum_v z_v^r, with mu_-r=conj(mu_r). Since z^j-mu_j is in V_j and orthogonal to F_(j-1), for 1<=h<j we have
    mu_(j-h)=mu_j conj(mu_h),   mu_h=mu_j conj(mu_(j-h)).
Thus mu_h=0 for every such h: |mu_j|<1 because z^j is not constant on n>j distinct nodes. In particular mu_1=0, so z,z^-1 actually lie in V_1. For each unit u, its Galois image z^u has mean zero and is an eigenfunction for the corresponding conjugate eigenvalue of lambda_1.

## 3. Distinct unit exponents give distinct eigenvalues up to sign

If unit exponents u and v have the same eigenvalue, they give the same three-dimensional first filtration including constants, so z^u=P(z^v) with P(X)=aX+b+c/X. The arguments z^v are n distinct unit nodes and every value P(z^v) has modulus one. Define P*(X)=conj(a)/X+conj(b)+conj(c)X. The width-four Laurent polynomial PP*-1 has n>4 zeros, so PP*=1 and P is a monomial. It is nonconstant because u is a unit. Its coefficient is 1 at the base vertex. Since S generates the Mth roots, u=+v or -v modulo M. Conversely sign reversal preserves the two-dimensional span, hence the eigenvalue. This also proves K=Q(zeta_M+zeta_M^-1): on Gal(L/Q) the stabilizer of lambda_1 equals the preimage of the sign subgroup in Gal(Q(zeta_M)/Q), and its fixed field is K.

Consequently
    mu_(u-v)=0 whenever u,v are units and u is not congruent to v or -v modulo M,
by Hermitian orthogonality of distinct eigenvalues of real symmetric A.

## 4. All Fourier moments vanish, including for even M

For a residue m modulo M, the number of v such that v and v+m are units is
    N(m)= product_(p^b || M) p^(b-1) * (p-1 if p divides m, otherwise p-2).
This is immediate by excluding zero and -m modulo each prime and applying CRT. Assume m is nonzero modulo M.

If M is odd, N(m)>=2 because M>=9: a prime factor p>=5 contributes at least three, and if M is a power of three then its exponent is at least two. There is at most one v with v+m=-v, since 2 is invertible. Therefore every such m is a difference of nonopposite distinct units, giving mu_m=0.

If M is even, j is odd since it is a unit modulo M. Thus j>=3, n>4j>=12, and M>=14. For nonzero even m, N(m)>=3: otherwise the 2-adic factor would be at most two and any odd factor could only be 3^1 (a prime >=5 or exponent >=2 gives at least three), forcing M<=12. There are at most two solutions of 2v=-m modulo M, so every nonzero even m is a difference of distinct nonopposite units. All its moments vanish.

To handle odd m, first observe mu_1=mu_2=mu_3=0: mu_1,mu_2 vanish by the short-grade argument or the even moments, and mu_3 vanishes either because 3<j or because j=3 is a unit and Galois preserves the zero mean of z. Hence z^2 is orthogonal to 1,z,z^-1, and lies in F_2, so is an eigenfunction in V_2. For every unit v, z^(2v) is also an eigenfunction (Galois image). It cannot have the same eigenvalue as z^u for any unit u: that eigenspace has dimension two with basis z^u,z^-u, and the Laurent unit argument from section 3 applies even when the target exponent 2v is nonunit. Its target is nonconstant (otherwise M divides 2v, contrary to M>2). It would imply 2v=+u or -u modulo M, impossible by parity.

For each odd m choose a unit v for which u=m+2v is a unit. At the prime 2 take v odd, and at every odd prime p dividing M exclude at most the two residues 0 and -m/2; at least one choice remains. CRT supplies v. Orthogonality of z^u and z^(2v) gives mu_m=0. This exhausts both parities.

The discrete Fourier transform of the indicator of S on the cyclic group of order M thus vanishes away from frequency zero. Fourier inversion gives the constant indicator n/M, which must be 1 since S is nonempty. Therefore n=M and the normalized node set is the complete regular n-gon. In particular real hyperbolic coordinates would give only real roots of unity and at most two nodes, impossible: for a real hyperbola choose the affine split coordinates over the reals, and repeat the same algebraic argument (the split real linear factors and translations are algebraic). For an ellipse the resulting original embedding is an affine image of this regular polygon.

Finally the Laurent flags on the regular n-gon are sums of opposite Fourier-frequency spaces; the adjacency acts on each frequency pair by its corresponding distinct lambda_j, and on the terminal singleton for even n. Thus A is a symmetric circulant and its adjacency algebra has dimension floor(n/2)+1, equal to the full space of symmetric circulant matrices, which is Schur closed. This proves part 2 and hence part 3, since a Galois conjugate must have the same eigenvalue multiplicity.

## Verification and remaining frontier

The integral finite trace portion has exact independent implementations in Python 3 and Lean 4.36.0-rc2, both executed locally. The Lean top-level declarations oddOrderBound, evenOrderBound, finiteTraceCertificate (the latter using 12 separately kernel-checked trace declarations) depend only on propext, Classical.choice, Quot.sound. No native-decide or sorry axioms. The Galois/Laurent, moment orthogonality, CRT, and Fourier arguments are handwritten analytic proofs. This is not a full Lean formalization of the theorem or Liu's original question. No complete-original count. Source priority and independent mathematical review remain pending.

The remaining nonsingular conic cases are dense, nonintegral, with no distinct conjugate of the first eigenvalue below grade ceil(n/4). All irreducible nonprincipal-spectrum cases are also covered by A39's walk-regularity and A21's rank-two endpoint theorem if those results are independently accepted. A meaningful next step is to treat large-grade Galois images without assuming the Laurent product width below n, or use exact spectral arithmetic to constrain the residual Galois orbits.
