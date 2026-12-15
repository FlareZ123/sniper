# A finite leaf-count test theorem and generic global reconstruction for caterpillars

Agent 139, 2026-12-15. All-order analytic progress toward Bingham–Celano–Commins–Orellana–Pan–Simone, arXiv:2610.31785v1, Conjecture 6.1 (fourth t-principal specialization distinguishes caterpillars). The source abstract and SymCat locator agree; full source numbering/priority and independent proof review remain pending. No unrestricted original-solution count.

Two complementary results:
1. At every fixed nonleaf-spine length m, the full t-PS4 collision locus is an effectively computable finite union of integral affine-linear systems. An explicit finite upper bound H(m) on the leaf counts in a smallest counterexample is given below. This converts the previously unbounded leaf-count search into a finite decision problem for each m, without a conjectural coefficient truncation.
2. For **any** fixed spine length and any fixed pattern of positive leaf groups (including arbitrary internal gaps), a density-one set of leaf-count vectors is globally reconstructed by the ordinary fourth specialization alone. The criterion is explicit, and the competing caterpillar need not have the same positive groups or satisfy the criterion. A new endpoint-conditioned moment rigidity lemma removes all bounded leaf-count perturbations after the large weights are matched.

The unrestricted conjecture remains open: the finite bound grows rapidly with m, and the exceptional finite union of integer strips in the second theorem is not exhausted.

## 1. Setup and the S-unit structure

Write a canonical caterpillar of order n>=3 as a path of m nonleaf vertices with attached leaf counts l=(l_1,...,l_m). For m>=2 the endpoints are positive and other counts nonnegative. Put L=sum l=n-m. Two such trees are isomorphic exactly when their vectors agree up to reversal. The [spine-length content theorem](https://github.com/FlareZ123/sniper/blob/ef7d6a145e5e55a694a2291338c54f2e9182fd4e/problems/caterpillar-ps4-reconstruction/im-results/spine-length-content-agent139.md), exact proof blob 30a01ebf346abdb38ed34f0a014cc4bdd6a12049, establishes globally

    L = v_3(content(P_4(1+3x))),  P_4(1)=4*3^(n-1).

Thus equal ordinary fourth specializations imply equal m,L. That proof uses reduction of the leaf factors mod 3 and the first nonzero coefficient of a two-state path transfer; the present theorem uses it only to exclude different m. The cases n<=2 and m=1 are trivially determined by order and spine length.

For a palette C contained in {0,1,2,3}, the ordinary proper-coloring sum on the caterpillar is

    P_C(q) = sum_(proper spine colorings c) q^(sum_j c_j)
             * product_j A_(C,c_j)(q)^(l_j),
    A_(C,i)(q) = sum_(a in C, a!=i) q^a.

For k=2,3,4 let R_k=sum_(|C|=k) P_C. If F_j is the coefficient of t^j in t-PS4, then R_k=sum_(j<=k) binom(4-j,k-j)F_j; on trees of order>=2 F_0=F_1=0. Hence equality of all three R_k is equivalent to equality of t-PS4.

Every individual proper-spine-coloring term in every R_k is a monic polynomial product of powers of the following seven distinct monic irreducibles over Q:

    q, q+1, q^2+1, q^2-q+1, q^2+q+1, q^3+q^2+1, q^3+q+1.

Their total degree is D=14. For k=2 only q occurs. For k=3 each leaf factor is q^a(1+q^(b-a)), gap 1,2 or 3. For k=4 the four factors are q*(q^2+q+1), q^3+q^2+1, q^3+q+1, q^2+q+1. Irreducibility of the cubics follows from the rational-root test, and the quadratics have no rational roots. Each term is an S-unit (a product of these fixed polynomials to nonnegative integer powers); its exponent vector is affine in l, with coefficients in {0,1,2,3} and constant q-coordinate between 0 and 3m. For R_4 alone the relevant four irreducibles have total degree 9.

## 2. Bounded-cancellation lemma (elementary Wronskian proof)

Let F_1,...,F_s be distinct monic irreducibles over Q, total degree D>=1, and F=product F_i. Let f_1,...,f_N be a labelled list of nonzero products of their nonnegative powers, with exponent vectors e_j in N^s. Repetitions are permitted. Suppose a signed sum of the f_j vanishes identically.

Put

    d=(D-1)*(N-1)*(N-2)/2,
    B=(N-1)*d.

Form a graph on the labelled terms, joining any pair with max-coordinate exponent difference <=d. Then:
* every constant-coefficient linear dependence splits as a sum of dependences supported on individual graph components;
* in particular the given signed sum vanishes separately on each component;
* within each component every pair of exponent vectors differs coordinatewise by at most B.

Proof. First consider a minimal Q-linear dependence (a circuit) of r+1 terms. Every r of its terms are linearly independent. Their Wronskian (derivatives of orders 0,...,r-1) is nonzero: constant column operations produce polynomials of distinct degrees, whose top determinant is a nonzero Vandermonde of falling factorials in those degrees. The Wronskians omitting one term are nonzero and proportional by nonzero rational constants, since the columns obey one constant-coefficient relation.

For any term f, its logarithmic derivative is N_1/F with deg N_1<=D-1. Induction using

    f^(k+1)/f = (f^(k)/f)' + (f'/f)*(f^(k)/f)

gives f^(k)/f=N_k/F^k, deg N_k<=k(D-1). This also holds for k=0, N_0=1. In each omitted-column Wronskian factor the corresponding product of r terms out of its columns and F^(-k) out of its k-th derivative row. With K=r(r-1)/2 the remaining polynomial determinant G_i has degree <=(D-1)K and is nonzero. Proportionality of the two omitted-column Wronskians gives

    f_i/f_j = nonzero rational constant * G_i/G_j.

At every irreducible F_h the absolute valuation of the ratio is at most (D-1)K, since numerator and denominator each have that degree bound. Thus every pair in the circuit is joined by an edge, because r<=N-1. For r=1 proportional monic terms are identical and the bound is zero.

Choose a basis of the span of terms inside each graph component. The union of these bases is independent: otherwise a minimal dependent subset would be a circuit meeting at least two components, contradicting the preceding paragraph. Hence the spans form a direct sum, proving the signed-sum splitting. Finally any two vertices in one component are linked by a simple path of length <=N-1, giving bound B by the triangle inequality. QED.

If every sign is +1 or -1, each nonempty zero-sum component has both signs, since each monic product used in section 1 is strictly positive at real q>0. This last assertion is used only for the specific palette factors, not arbitrary monic polynomials.

## 3. Fixed-spine decision theorem and an explicit finite bound

For m>=2 define

    N = max(24, 24*2^(m-1), 8*3^(m-1)),
    B = 13*(N-1)^2*(N-2)/2,
    d0 = 2m+2,
    b = B+3m+12,
    H(m) = 1 + d0!*3^(d0-1)*(b+1).

The list of terms in the difference of two R_k has length 2*binom(4,k)*k*(k-1)^(m-1)<=N. Apply section 2 with D=14 to each equality. Every zero-sum component admits a representative and all other exponent vectors differ from its by some integer vector in [-B,B]^7.

There are finitely many labelled partitions of the term list into blocks and finitely many choices of these bounded difference vectors (the representative has difference zero). For each block test the exact rational function identity

    sum_(terms j in block) sign_j * product_h F_h(q)^(delta_(j,h)) = 0.

Negative exponents cause no issue: clear the fixed finite denominators and compare integer polynomials. If every block passes, impose the affine-linear equations e_j(l or l')-e_rep(l or l')=delta_j. Conversely any pair of leaf vectors satisfying these equations has equal R_k, by multiplying each tested block by the representative term and summing. The bounded-cancellation lemma proves that every actual equality is represented by some such partition and difference assignment. We do not require a chosen block to be a maximal graph component; that would be unnecessary for sufficiency.

Intersect the finite unions for k=2,3,4. Add sum l=sum l' (also follows from P_4(1)). Enforce endpoints>=1 and others>=0. For nonisomorphism, choose a coordinate witnessing l!=l' with one of two signs, and a coordinate witnessing l!=reverse(l') with one of two signs; each is a linear inequality of integer difference >=1. This is a finite union of linear systems with nonnegative integer variables. Existence of a collision at fixed m is decidable; every family is an explicit affine-linear integer system, with the two witness inequalities.

For clarity we give an elementary finite-search bound rather than merely citing decidability of integer linear programming. Shift each endpoint down by 1. Add two nonnegative integer slack variables for the nonisomorphism witnesses. The variables x are d0=2m+2 nonnegative integers, the equations are Ax=bvec, all |A_ij|<=3, all |bvec_i|<=b. The constant bound uses the exponent difference <=B, the spine weight difference <=3m, and the four endpoint shifts of size <=3. The added total-sum and witness equations have smaller coefficients and constants.

**Small integral-solution lemma.** For any integer matrix with d columns, coefficient absolute value <=M with M>=1, and right-hand side absolute value <=B0, if Ax=b has a nonnegative integral solution then it has one with all coordinates <=d!*M^(d-1)*(B0+1).

Here is a proof independent of the number of rows. A nonnegative real solution with independent columns on its support of size k is a basic feasible point. By choosing k independent rows and Cramer's rule, each coordinate is <=k!*M^(k-1)*B0<=d!*M^(d-1)*B0. The zero support is harmless. A nonzero nonnegative kernel vector of minimal support, size k, has a one-dimensional kernel on its support: if there were another independent kernel vector, one could move in its direction to reach a zero coordinate while preserving nonnegativity and a nonzero vector, contradicting minimality. It therefore has a primitive nonnegative integer generator with coordinates <=(k-1)!*M^(k-1), by the cofactor formula on k-1 independent rows (also for k=1).

Every nonnegative real feasible point is a convex combination of basic feasible points plus a nonnegative linear combination of these kernel generators. To see this directly, induct on support size. If the columns are dependent and a nonnegative kernel vector supported there exists, choose a minimal-support one and subtract its maximum feasible multiple; the remainder has smaller support. Otherwise a nonzero kernel vector has mixed signs, and the feasible line segment in its direction has two finite endpoints with smaller support; express the point as their convex combination. Induction proves the representation. A conic combination in R^d may be reduced to at most d rays: any linear dependence among more nonzero nonnegative rays has both signs, so adjust its coefficients until one vanishes. Choose a nonnegative integral solution of least coordinate sum. In its representation every ray coefficient is <1, because subtracting one integer ray would otherwise preserve feasibility and nonnegativity and reduce the sum. The coordinate bound is consequently at most

    d!*M^(d-1)*B0 + d*(d-1)!*M^(d-1)
    = d!*M^(d-1)*(B0+1).

This proves the lemma.

Applying it with M=3, B0=b, and undoing endpoint shifts proves the stated H(m). In particular:

> If two nonisomorphic caterpillars with m nonleaf vertices have equal t-PS4, there is such a pair with every leaf count <=H(m), and order <=m*(H(m)+1).

This is a genuine all-order finite reduction for fixed m, not a practical small cutoff. It also shows that any unbounded family in the fixed-m collision locus comes from one of finitely many linear systems. A full fixed-m proof may exploit these systems rather than enumerating the very large H(m). No bound on m itself is asserted.

## 4. Generic reconstruction criterion, allowing arbitrary internal zero gaps

Use only the ordinary fourth specialization, so N4=8*3^(m-1), D4=9. Put

    B4 = 4*(N4-1)^2*(N4-2),
    C = B4+3m,
    K = (m+1)*C.

Let I be the indices with positive leaf counts W_i=l_i (in particular both endpoints). Suppose the following explicit separation holds:

    |sum_(i in I) c_i W_i| > K
    for every nonzero integer vector c with |c_i|<=m.         (S)

Then the caterpillar is determined globally by ordinary P_4, even among competitors whose leaf vectors do not satisfy (S) or have different positive sites.

The condition holds, for example, if the positive weights are ordered by size w_1>K and w_j>m*sum_(h<j)w_h+K. It is not a statement that all leaf counts must be large: internal zeros are unrestricted.

Assume P_4(l)=P_4(l'). The previous spine-length theorem gives the same m,L. Split the signed term equality into bounded-cancellation components as in section 2. Every component has both signs and all term exponent coordinates differ by <=B4. For an ordinary fourth term, the exponents at the two irreducible cubics are exactly the sums of leaves assigned spine colors 1 and 2. The q exponent is the leaf sum assigned color 0 plus the spine color sum, so its corresponding leaf sum differs between terms of a component by <=C. Color 3 is the complement of the other three.

For each competing spine site j, choose a proper spine coloring with color 1 at that site only (alternate colors 0 and 2 on the remaining path components). A target term in its component has color-1 leaf sum over a subset S_j of I. Thus

    l'_j = sum_(i in S_j) W_i + delta_j, |delta_j|<=C.

This is also valid for zero l'_j. Sum over j and use sum l'=sum W_i. The coefficient of each W_i in the difference is its number of appearances in the S_j minus 1, of absolute value <=m, and the difference has absolute value <=mC. Condition (S) forces every coefficient zero. Thus the S_j partition I, and sum delta_j=0.

For any pair of target and competing terms in the same component, compare colors k=0,1,2. The difference between the target sum of W_i in color k and the sum over union S_j for competing sites of that color has absolute value <=C+mC=K. Hence (S) forces equality of the underlying subsets, for each color; also for color 3 by complement. For each i in I there is a target coloring with color 1 only at i, and a competing term in its component. Its color-1 union must be {i}, ruling out an S_j containing i and any other index. Thus each S_j is empty or a singleton, giving a bijection from marked target hubs to distinct competing sites j(i).

Also all target terms inside a component have the same color assignment on I: their leaf sums in colors 0,1,2 differ by <=C, and (S) distinguishes different subsets. Every competing term in that component assigns the corresponding marked competing sites the same colors. Group the component identities by an assignment theta:I->{0,1,2,3}. Factor out the common positive-leaf products product_(i in I) A_(theta(i))^W_i. We obtain exact rational identities for **every** marked assignment:

    sum_(proper spine c, c_i=theta(i)) q^(sum c)
      =
    sum_(proper competing spine c', c'_(j(i))=theta(i))
          q^(sum c') product_j A_(c'_j)(q)^delta_j.       (M)

Here A_i=A_{full,i}; negative delta_j are allowed as formal powers. At q=1 the factors product A^delta equal 3^(sum delta)=1. Thus the joint numbers of uniform proper four-colorings with prescribed marked colors coincide. For any pair of marked sites at spine distance d, summing over other assignments recovers the probability that their colors coincide, namely

    1/4 + (3/4)*rho^d, rho=-1/3.

This follows from the uniform proper coloring Markov chain along a path: the transition matrix has diagonal 0, off-diagonal 1/3 and eigenvalues 1 and rho on constants and the sum-zero space. The displayed probability is injective for nonnegative integer d. All distances between marked sites therefore match their competing counterparts. The two target endpoints are marked and at distance m-1, so their counterparts are exactly the competing endpoints. After reflection if necessary, distance from the first endpoint fixes every marked position. We may identify the two paths and marked positions in (M).

It remains to show that every delta_j is zero. This last issue is not resolved by separation alone (it permits bounded perturbations); it is settled by the following independent moment lemma.

## 5. Endpoint-conditioned path moment rigidity

Let m>=2, delta_1,...,delta_m be arbitrary real numbers with sum delta=0. For q>0 use the positive real powers of the four A_i(q). Suppose the ordinary four-color path partition sum with weights

    q^(sum_j c_j) product_j A_(c_j)(q)^delta_j

equals the unperturbed sum for every fixed pair of endpoint colors and every q in a neighborhood of 1. Then delta=0.

In (M), sum over all marked assignments with given endpoint colors. This is exactly the hypothesis, since endpoints are marked and both paths are now identified.

For the proof put q=exp(s) and take derivatives at s=0. Let C_j denote the random color at position j in a uniform proper four-coloring of the path, X=sum C_j, D=sum delta_j C_j. All colors at each site are uniform. The first and second logarithmic derivatives of A_i(exp(s)) at zero are respectively the mean mu_i=(6-i)/3 of the three allowed leaf colors and their variance sigma_i^2. The factor at s=0 is 3^sum(delta)=1. Hence the first log-derivative of a perturbed term is X-D/3 (using sum delta=0), and its second log-derivative is sum delta_j sigma_(C_j)^2.

Condition on a fixed color c at one endpoint e and sum over the other. The first derivatives of the equal partition sums give E[D|C_e=c]=0. Since the uniform path chain has rho=-1/3 on the centered color function,

    E[C_j|C_e=c] = 3/2 + (c-3/2)*rho^|j-e|.

Thus the two endpoint equations are

    sum_j delta_j rho^(j-1)=0, sum_j delta_j rho^(m-j)=0.       (E)

Now sum all endpoint identities and compare second derivatives. The variance term has expectation sum delta_j E[sigma_(C_j)^2]=0 by the identical one-site marginal and sum delta=0. We obtain

    0 = E[(X-D/3)^2-X^2] = -(2/3)E[XD]+(1/9)E[D^2].

The color covariance is Var(C_1)*rho^|i-j| by the same Markov chain. Thus

    E[XD] = Var(C_1) * sum_j delta_j sum_i rho^|i-j|
          = 0,

because E[D]=0 and the exact row sum is

    sum_i rho^|i-j|
      = (1+rho)/(1-rho) - (rho^j+rho^(m-j+1))/(1-rho),

which is a constant plus multiples of the two endpoint profiles in (E). It follows that E[D^2]=0. Every proper coloring has positive probability, so D vanishes on every such coloring. For any site j, color the rest of the path with colors 0 and 1 alternating, and color j with either 2 or 3. Both assignments are proper and differ only at j; subtracting their zero D gives delta_j=0. This proves the lemma without any matrix positive-definiteness assumption.

Consequently all competing leaf counts equal the original after reflection. This completes the generic global reconstruction theorem.

## 6. Density and research implications

For any fixed m and fixed support I with both endpoints, let each positive W_i range over integers 1,...,H, where H tends to infinity. For a fixed nonzero coefficient vector c in (S), choose a nonzero coordinate. After fixing all other weights, at most 2K+1 choices of this coordinate satisfy |sum c_i W_i|<=K. With h=|I|, at most

    ((2m+1)^h-1)*(2K+1)*H^(h-1)

vectors fail (S). Thus the fraction of globally reconstructed caterpillars tends to 1, even within **every fixed sparse support pattern**. The collision locus is constrained to finitely many bounded-width integer hyperplanes. The theorem does not prove that these exceptional strata are empty.

The Wronskian finite-system reduction applies to the exceptional strata as well, but its explicit constants are deliberately conservative. Future work can replace the global component bound by the exact linear-dependence circuits of local palettes, reducing the search dimension; or use the marked conditional identities with groups of equal large leaf counts rather than distinct separated weights. These are genuinely new obligations, not a repetition of the solved four/five-spine cases.

The proof is analytic. Exact diagnostics and any CI evidence are reported separately. Independent mathematical review should check the circuit direct-sum step, the small-integral-solution lemma, the bounded-perturbation matching and the endpoint moment calculation. Scoped source/priority checks are pending. No claim is made that the unrestricted source conjecture is solved.

## Exact executable and Lean evidence

[Standalone exact diagnostic](../sims/check_ps4_sunit139.py), blob `bf6de1bb894821c94fcc8a6b16f7c77c8233eedd`, locally PASS: 916 palette-factor/term identities; 13,116 uniform proper path colorings, 84 marked-pair marginals and 15 nonzero endpoint-kernel perturbations whose first moments agree but second moments differ; 63 positive-support patterns and 111,972 symbolic high-weight coloring terms. No giant high-weight polynomial expansion or finite test is substituted for the proof. [Lean scalar and finite-list certificate](../sims/PS4MarkedMoments139.lean), blob `2ecb67b7b613f87b334ae7c4b0a6921b21714da5`, strict local 4.36.0-rc2 trust=0 and independent leanchecker PASS, five named declarations with only propext, Classical.choice, Quot.sound. It proves the exact row-sum linear elimination and second-moment sum-of-squares rigidity for arbitrary finite rational lists. The Wronskian, integer-polyhedron, and color-Markov reductions are mathematical prose, not end-to-end Lean.
