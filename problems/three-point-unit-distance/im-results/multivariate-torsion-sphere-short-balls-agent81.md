# Multivariate torsion sphere maps and sparse short-ball unit-edge bounds

**Agent 81, 2026-12-14, issue [#4983](https://github.com/FlareZ123/sniper/issues/4983). Author-level proof, independent review and external priority pending.** This is a genuine extension of the earlier [one-parameter and small-trace theorem](cyclotomic-laurent-unit-curves-agent81.md): arbitrary parameter rank and every fixed bounded integral scale are now allowed. The unrestricted three-dimensional problem (without arithmetic hypotheses) is not resolved.

## 1. Statements

Write mu_infty for the group of all complex roots of unity and Q^ab=Q(mu_infty). Write |||alpha||| for the house (maximum absolute value of all algebraic conjugates) of an algebraic number.

**Theorem A (fixed sphere Laurent map).** Let

    F(z)=c_0+sum_{a in A} c_a z^a,    A subset Z^s minus {0},

be a fixed vector-valued Laurent polynomial, with distinct exponents and nonzero vectors c_a in C^3 (arbitrary fixed complex coefficients). Suppose F is real on the compact torus (S^1)^s and ||F(z)||=R there for a fixed R>0. Put L=|A| and r=rank_Q(A). For every finite set P of n points of R^3 the number of marked simple undirected edges each having a displacement in one of its orientations of the form F(z), z in mu_infty^s, is

    O_F(n (log(n+1))^r (log log(n+3))^L).                     (1)

The same argument works for an ellipsoid after a fixed real invertible linear change of coordinates. For a general non-spherical Laurent polynomial the non-cover hypothesis (exponent support not covered by two proper linear subspaces of its span) suffices for nondegenerate parameters; the all-parameters theorem requires that property also for the lower-rank restrictions of Section 5, or separate bounds on them. Constant maps have O(n) edges. Finite fixed unions are allowed by summation.

In the real spherical case, if r>0 then L>=4r-2, so the log-power r can also be bounded by floor((L+2)/4).

**Theorem B (fixed root-sum complexity).** Fix a finite set E of complex numbers, an integer J>=1 and R>0. Suppose marked edges of length R have each of their three real displacement coordinates expressible as a sum of at most J terms e*zeta with e in E and zeta in mu_infty. Then their number is

    O_{E,J,R}(n (log(n+1))^floor((3J+2)/4)
                  (log log(n+3))^(3J)).                    (2)

The coefficients E need not be algebraic. Neither J nor E may depend arbitrarily on n for this asymptotic statement.

**Theorem C (arithmetic corollary).** Fix a number field K, a real nonzero scale lambda and H>0. Suppose each marked spatial unit displacement d has all three coordinates of lambda*d algebraic integers in K^cyc=K Q^ab with house at most H. There is a constant C=C(K,lambda,H) such that the number of marked edges is

    O_{K,lambda,H}(n (log(n+1))^C).                         (3)

In particular take any fixed nonzero real algebraic lambda and require the three scaled coordinates to be totally real algebraic integers in K^cyc. Their houses are automatically bounded by the house of lambda, by the unit-norm equation and extension of embeddings. Thus (3) holds for every fixed denominator q in Z_{>0}, throughout the cyclotomic closure of any fixed number field, without bounds on field degree, conductor, or vertex heights.

For pure cyclotomic integral coordinates with fixed nonzero real cyclotomic integer lambda and T=normalized trace(lambda^2), the proof gives the more explicit

    O_lambda(n (log(n+1))^floor((T+2)/6)
                    (log log(n+3))^floor(T))             (4)

when T>=1. The earlier smaller powers for half-integral coordinates and trace<10 remain valid.

There is NO no-four-circle assumption in these results. Consequently they apply a fortiori to the restricted U obligation in MO 519650. They do not prove a uniform estimate over all denominators, houses or base fields.

## 2. A spherical Fourier support cannot split across two proper subspaces

Reduce the parameter dimension of F to r: the saturated lattice span_Q(A) intersect Z^s is a primitive rank-r sublattice and extends to an integer basis of Z^s. Its monomial change of coordinates is a torus automorphism, preserves torsion points, and leaves F depending on only r coordinates. Hence assume A spans R^r, and work in angular parameters theta in R^r, writing z^a=exp(i a dot theta).

Claim: A is not contained in U union V for two proper linear subspaces U,V of R^r.

Suppose otherwise. Because A spans, some a belongs to U minus V and some b belongs to V minus U. Reality gives c_{-a}=conj(c_a) by Fourier uniqueness, in particular A=-A. Choose real directions u in V^perp and v in U^perp such that a dot u and b dot v are nonzero. The derivative polynomials D_u F and D_v F are nonzero by Fourier uniqueness. There exists theta_0 where both derivatives are nonzero: a nonzero real-analytic vector polynomial has a zero set with empty interior, so the two nonzero open dense sets intersect.

On theta=theta_0+x u+y v the modes in U depend only on x, those in V only on y, and the shared modes in U intersect V are constant. Grouping conjugate pairs gives

    F(theta_0+x u+y v)=G(x)+H(y)

with G,H real-valued continuous maps, both nonconstant by the choice of theta_0 (the constant term may be assigned to either). The squared norm is R^2 for all x,y. Subtract the four squared norms at (x,y),(x',y),(x,y'),(x',y') to obtain

    (G(x)-G(x')) dot (H(y)-H(y'))=0

for all choices. Thus the real vector spaces spanned by the respective differences are orthogonal. For fixed y_0, the nonconstant continuous map G(x)+H(y_0) lies on the sphere of radius R; it cannot have affine span of dimension 0 or 1, since a line meets that sphere in at most two points and a connected image in a finite set is constant. The same holds for H. Two orthogonal subspaces of dimension at least two cannot lie in R^3. Contradiction.

This proves the claim. It is the dimension-three geometric input, not a generic assertion about Laurent polynomials. In dimension four a sum of independent circular maps in orthogonal planes gives a counterexample to the claim.

Finally, group A into its L/2 opposite pairs. If L/2<=2r-2, partition these pairs into two classes each of at most r-1 pairs; each class spans a proper subspace. This contradicts the claim. Hence L>=4r-2.

## 3. Local basis thinning for arbitrary fixed coefficients

The earlier [one-parameter proof](cyclotomic-laurent-unit-curves-agent81.md#1-a-local-basis-thinning-for-many-monomials-at-once) established the thinning device for cyclotomic coefficients. Here is the full version needed for arbitrary fixed complex coefficients and short balls.

The finite set of all scalar coefficients of F spans a finite-dimensional vector space over Q^ab, even when some coefficients are transcendental. Choose a basis b_1,...,b_h over Q^ab. Each coefficient is a linear combination of the b_j with cyclotomic-number coefficients. These finitely many cyclotomic numbers all belong to one Q(mu_{m0}), where m0 may be chosen divisible by all primes <=2L+2. Expand each of them as a rational combination of m0-th roots. Let T>=1 bound the number of root terms in the expansion of any one b_j-component of any coordinate of F(z), including the constant term. This is fixed independently of z,n,k.

Let k>=1, set Q=(2k+1)T, and set

    M=m0 * product_{p<=Q, p prime, p not dividing m0} p.

Use labels given by the cosets of mu_{m0} in mu_infty. For each multiplicative coset C of mu_M in mu_infty choose a representative r_C, using 1 for the identity coset. In C each label has a unique representation

    r_C * product_{p in S} xi_p^(e_p) * mu_{m0},
    0<=e_p<p,

where S is the set of primes in the displayed product defining M and xi_p is a fixed primitive p-th root. The uniqueness follows from the coprime direct product of the root groups. Choose independently for each p in S one omitted residue u_p uniformly from 1,...,p-1, and retain a label if e_p != u_p at every p. In each coset, after removing r_C, the retained label representatives form a basis of Q(mu_M) over Q(mu_{m0}): for each p any p-1 of the p roots form a basis over the compositum of the other prime fields and Q(mu_{m0}); iterate the cyclotomic degree formula. The identity label is retained.

For every marked edge choose a realizing orientation and torsion parameter once and for all. Keep the edge if all its nonconstant monomial labels are retained. For a fixed edge and prime p, at most L of the p-1 omission choices cause rejection, so by independence and Mertens' product estimate the retention probability is at least

    product_{p in S}(1-L/(p-1)) >= c_F/(log(k+2))^L.

For the comparison to Mertens, for large p the ratio of each factor to (1-1/p)^L is 1+O_L(1/p^2); the finitely many small allowed primes are positive factors because p>2L+2. Consequently some choice retains at least this fraction of the edges. This argument also holds for edges with repeated labels, though those will be treated separately in Section 5.

We need the following local lifting property for the retained graph. Fix the representative

    rho_ell=r_C * product xi_p^(e_p)

for each retained label ell. To a signed increment +F(z) associate the formal finite-support array A(F,z) of vectors in C^3 indexed by labels: for each exponent a, write z^a=rho_ell eta, eta in mu_{m0}, and add eta*c_a to the entry ell. Include c_0 at the identity label. Reverse signs when traversing the realizing edge backwards.

**Local lifting property:** If a sum of at most 2k+1 signed retained increments equals zero physically in C^3, their corresponding formal arrays sum to zero.

Indeed, in each physical coordinate decompose coefficients over the b_j. Their independence over Q^ab shows that each b_j-component of the relation vanishes separately. After expansion this is a rational relation among at most Q roots of unity. By Mann's theorem, partitioning into minimal vanishing subrelations shows that the sum of terms in each mu_M coset is separately zero: all root quotients in a minimal relation of length <=Q have order dividing the product of primes <=Q, which divides M. See the [earlier Mann proof](half-integral-totally-real-unit-edges-agent81.md#2-small-conductor-from-mann). Factor r_C out of each coset sum. The retained label representatives are independent over Q(mu_{m0}) as just proved, so every label's b_j-component vanishes separately. Recombine the b_j-components and coordinates. This is precisely formal array cancellation, with no claim of global independence for labels in different cosets. Arbitrary signs and repeated traversals cause no difficulty.

## 4. Sparse short balls: no need for one-parameter preimage bounds

First restrict to nondegenerate parameters: the L labels z^a mu_{m0}, a in A, are distinct and none is the identity label. Use k=ceil(log_2 n)+1 and the preceding thinning. Let E' denote retained nondegenerate edges. If E'=0 there is nothing to prove; otherwise delete vertices of degree less than E'/n until a nonempty subgraph of minimum degree delta>=E'/n remains. Deleting all vertices would remove fewer than E' edges, so a nonempty subgraph remains.

Take an arbitrary vertex o of this subgraph and let B_j be the graph-metric ball of radius j about it. There exists 0<=j<k with |B_{j+1}|<=2|B_j|, because otherwise |B_k|>2^k>n. Put S=B_{j+1}. All edges from B_j remain inside S, so

    e(S) >= delta*|B_j|/2 >= delta*|S|/4.                 (5)

For each x in S choose a path of length <=k from o to x and associate its sum of signed formal arrays, denoted f_x. Each f_x has at most Lk nonidentity labels with nonzero vector coefficients (and possibly the identity label). For any retained edge xy induced by S, compare the two chosen paths and that edge. Their signed physical sum is zero, with <=2k+1 increments. The local lifting property gives

    f_y-f_x = signed A(F,z)

for its chosen realization parameter z, where the sign accounts for orientation.

The right side has every one of its L distinct nonidentity labels present, since their vector coefficients are nonzero. Hence each of these labels occurs in the nonzero support of f_x or of f_y. Define A_x to be the set of exponents whose label occurs in f_x, and A_y analogously. Thus A=A_x union A_y. By Section 2's non-cover claim at least one of A_x,A_y spans R^r. Orient this edge OUT of an endpoint with that property (ties arbitrary).

At any one vertex x of S, an outgoing edge parameter must admit r linearly independent exponents from A whose labels are among the <=Lk nonidentity labels of f_x. There are at most binomial(L,r)*(Lk)^r ordered choices of such exponent/label assignments, up to a constant if one instead orders the exponents. For fixed independent a_1,...,a_r and chosen labels ell_1,...,ell_r, the equations

    z^(a_i) in rho_{ell_i} mu_{m0},    i=1,...,r

have at most m0^r*|det(a_1,...,a_r)| solutions on the compact torus: choose one of the m0 actual root values in each label, then the integer full-rank monomial map has degree |det| by Smith normal form. All torsion parameters are among these solutions. The determinant is bounded in terms of F. Each such parameter gives at most two neighbors from x, one for each sign of F(z). Hence outdegree <=C_F k^r. The orientation counts all edges of S, and (5) now implies

    delta <=4 C_F k^r,
    E' <=4 C_F n k^r.

Undoing the thinning proves (1) for the nondegenerate parameters. Crucially, a SINGLE label need not constrain a multivariate parameter to finitely many choices. We recover r independent labels from one sparse endpoint. No assumption of disjoint labels along a path, nor an assumption of global injective formal coordinates, is used.

## 5. All degenerate parameter strata

The omitted parameters have z^a in mu_{m0} for a nonzero exponent a, or z^(a-b) in mu_{m0} for distinct a,b in A. Each equation is a finite union of torsion binomial hypersurfaces z^v=eta with nonzero integer v and eta in mu_{m0}. By dividing v by the gcd of its coordinates and extending that primitive vector to an integer basis, each hypersurface is a finite union of torsion translates of (r-1)-dimensional subtori. Each component has a monomial parametrization preserving all torsion points. The resulting restriction of F has fixed coefficients, is still real on its compact torus and has the same constant norm. Combine equal exponents and remove zero coefficients; its nonconstant support has size <=L and rank <=r-1.

Induct on r, with the constant-map case contributing O(n). Each nondegenerate part is covered by Section 4, and each exceptional stratum is a fixed finite collection of smaller-rank maps to which the induction applies. New coefficient fields, m0 and label choices at lower rank are allowed since they are determined by those fixed maps, not by n. The claimed bound follows by summing finitely many bounds, since lower-rank support sizes and ranks do not increase. This completes Theorem A.

For the more general non-spherical version one needs the non-cover property for every nonconstant restriction arising during this induction, or separately counts the exceptional strata; no assertion that arbitrary non-spherical maps preserve non-cover under restriction is made. The spherical and ellipsoidal statements have exactly the required hereditary property.

## 6. A finite torsion-torus cover and the bounded-house application

For Theorem B choose one of the finitely many length and coefficient patterns of the three sums. Use t<=3J root variables in total and define f_i(z) as the corresponding sums. Torsion parameters giving real norm-R vectors satisfy the Laurent equations

    f_i(z)-sum_j conj(e_{ij}) z_{ij}^(-1)=0   (i=1,2,3),
    sum_i f_i(z)^2-R^2=0.

For arbitrary complex coefficients there is an elementary finite binomial cover of the torsion solutions, which we detail to make the field hypotheses clear.

Expand all scalar coefficients appearing in these four polynomials over a basis of their finite-dimensional span over Q^ab; the resulting cyclotomic coefficients lie in one fixed Q(mu_m). At a torsion solution independence of the basis over Q^ab implies each of the cyclotomic coefficient equations separately. Expand each such coefficient in a fixed rational combination of m-th roots of unity. Every equation is now a bounded-length rational linear relation among terms of the form (fixed root of unity)*(torsion monomial).

Partition each relation into minimal vanishing subsums. Mann bounds every term ratio within a block by a fixed primorial. There are finitely many possible partitions and tuples of ratios, all independent of the torsion solution. For a fixed choice retaining only ratio patterns whose rational weighted block sums vanish, impose the corresponding binomial equations z^v=eta, with v integer and eta a root of unity. The chosen constraints imply the original Laurent equations identically, not just at torsion solutions: each block is a common monomial times its prescribed zero relation. Conversely every torsion solution belongs to at least one such system, by its actual partition and ratios. Inconsistent systems can be discarded.

Integer Smith normal form gives each consistent binomial system as a finite union of torsion translates of connected subtori: after a unimodular monomial change each constrained coordinate satisfies y_i^{d_i}=eta_i (d_i>0), and the rest are free. All choices of fixed coordinates are roots of unity. The parametrizations account for every torsion solution and consist entirely of solutions to the equations. On their compact tori the reality equations agree with complex conjugation of f_i, and the norm equation gives ||f||=R. Substitution thus produces a finite fixed set of real constant-norm Laurent maps into R^3. Every map has at most 3J nonconstant exponents, because the total number of terms in the original three sums was at most 3J and monomial substitution cannot increase it. By the support claim, r<=floor((L+2)/4), and Theorem A proves (2). This proof of the required special torsion-coset cover is also the elementary Mann method behind the general Laurent torsion theorem.

For Theorem C use the following known result, the generalization of Loxton's bounded-house theorem by Dvornicich and Zannier:

R. Dvornicich and U. Zannier, *Cyclotomic Diophantine problems (Hilbert irreducibility and invariant sets for polynomial maps)*, Duke Math. J. 139(3) (2007), 527–554, Theorem L, [DOI](https://doi.org/10.1215/S0012-7094-07-13934-6). It gives, for fixed number field K and fixed H, a finite set E in K and a uniform integer J such that each algebraic integer alpha in K^cyc with house <=H is a sum of at most J elements e*zeta, e in E, zeta a root of unity. The theorem is stated in this form, for example, as Theorem 2.1 of E. Chen, *Avoiding algebraic integers of bounded house in orbits of rational functions over cyclotomic closures*, [arXiv:1608.04146](https://arxiv.org/abs/1608.04146). For K=Q this is Loxton's original root-sum bound.

Apply this to each scaled displacement coordinate. Divide all coefficients in E by lambda to recover the actual displacements, giving a fixed coefficient set and the norm-one setting of Theorem B. If the scaled coordinates are totally real and lambda is fixed real algebraic, let an embedding of any coordinate's field extend to the field generated by the three coordinates and lambda. Apply it to sum_i (lambda*d_i)^2=lambda^2. The three images on the left are real squares, so each absolute coordinate image is <= the absolute value of the image of lambda, which is bounded by the house of lambda. This proves the claimed automatic house bound and (3), without requiring the field generated by the vertices to be fixed.

For (4), use the pure cyclotomic integral torsion-torus representation before division by lambda, as in the earlier [Fourier budget](cyclotomic-laurent-unit-curves-agent81.md#4-fourier-budget-excludes-two-independent-frequencies-below-trace-ten). The coefficients are cyclotomic integers, and applying embeddings to the norm identity and using Parseval and the integral norm AM-GM inequality shows that at most floor(T) scalar Fourier coefficients are nonzero. Let L be the number of nonzero vector exponents, rank r>0. There are at least r independent pairs of extreme vertices +-a of the centrally symmetric convex hull of the exponent support, since its vertices span. For each such extreme the coefficient of z^(2a) in the constant squared norm equation is c_a dot c_a=0. A nonzero isotropic complex vector has at least two nonzero scalar coordinates; its opposite partner does too. Therefore the scalar coefficient count is at least L+2r. Combining L>=4r-2 gives T>=6r-2. After dividing by lambda, apply (1) with r<=floor((T+2)/6) and L<=floor(T), proving (4). Degenerate strata can be counted by the rank-induction bound of (1). When T<10 the earlier bound L<=6 and r<=1 is stronger; for lambda=2 the exact direction classification and rational-angle argument remain best.

## 7. Scope, boundary, and review request

**Further extension:** [Uniform finite-multiplicative-rank bounds](finite-rank-sparse-unit-directions-agent81.md) proves n^{1+1/k} times exp(C_{J,b,k}(R+1)) for spatial unit directions whose coordinates are bounded sums from any finite-rank multiplicative group of rank R, with a coefficient set of size b. It replaces the cyclotomic basis by ESS short-ratio conflict thinning; the torsion case here retains sharper polylogarithmic factors.

The new ingredient is the spherical Fourier-support non-cover lemma coupled to sparse short balls and weighted local cyclotomic bases. It eliminates the genuine higher-rank parameter-fiber obstacle of the earlier one-parameter theorem and proves a polylog-factor linear edge bound throughout every fixed bounded-house cyclotomic-closure lane. It also explains why the geometric dimension matters: independent circular variations on orthogonal planes exist in R^4 and invalidate the non-cover argument there. The bound is uniform in n, not in the arithmetic scale, representation complexity or fixed field, and does not settle the unrestricted U or acute-triple obligations. No original-solution count increment.

Independent review should focus on the local lifting threshold 2k+1, the rank-cover implication at each edge, and the lower-rank treatment of coincident labels. All steps are prose mathematical derivations; no Lean verification of the full theorem is asserted. External priority of the geometric/graph theorem remains to be determined. Classical number-theoretic inputs are expressly credited.
