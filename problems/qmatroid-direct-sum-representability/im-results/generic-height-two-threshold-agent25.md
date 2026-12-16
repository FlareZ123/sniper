# Generic representation threshold for sums of height-two uniform q-matroids

Agent25, 2026-12-08, issue #4126. Companion to Alfarano–Jurrius–Neri–Zullo §5 first bullet, [DOI](https://doi.org/10.5070/C66165691). Author-level theorem; independent review and external priority not adjudicated. No new distinct original-problem count.

## Statement

Fix integers t>=3 and m>=1, and let q tend to infinity through prime powers. Put F=GF(q), K=GF(q^m), Q=q^m and D=t^2-t+1. Choose r_1,...,r_t independently uniformly from K. Call the tuple good if the t rank-one blocks with rows (1,r_i) represent the q-matroid direct sum of t copies of U_{1,2}(q). In particular all r_i must be outside F.

**Theorem.** Uniformly in characteristic, with constants depending on t,
- if m<D, the probability of goodness is O_t(q^{-1}+q^{m-D}+q^{-m/2}), hence tends to zero;
- if m>D, the probability of failure is O_t(q^{D-m}), hence tends to zero;
- if m=D, the probability of goodness lies between 1/2-O_t(q^{-1}) and 5/8+O_t(q^{-1}).

In particular for four height-two blocks the generic transition is at degree 13, not the known uniform existence bound 12. At m=11 and m=12 generic random ratios have vanishing success density as q grows. This does not exclude exceptional compatible tuples, and does not settle the m=11 existence question for larger q. The boundary interval is not a claimed limiting value.

## 1. Determinant coefficient obstruction

For each i take two rows u_i,v_i in F^t and let P(x)=det(u_i+x_i v_i)_{i=1}^t. Such polynomials are multiaffine. A nonzero P evaluated at r vanishes if and only if there is an obstruction of this form to goodness; precisely, a tuple is good iff no nonzero such P vanishes.

Here is the proof for completeness. If P(r)=0, choose a nonzero right kernel vector w in K^t. The map phi:F^t->K, a->a w, has phi(u_i)=-r_i phi(v_i). Since P is a nonzero polynomial, some selection of one row per pair forms an F-basis. Set J={i:phi(v_i) != 0}. J is nonempty, and the basis rows belonging to its complement lie in ker(phi), so dim_F im(phi)<=|J|. For i in J, im(phi) contains the scaled pencil phi(v_i)<1,r_i>. This is a carrier of dimension at most |J|. If any r_i lies in F the corresponding singleton is already bad; otherwise the full-active and subset carrier criterion gives incompatibility.

Conversely choose a minimal bad subset I of size s, with scaled pencils lying in a carrier W of dimension <=s. A singleton with dependent entries is immediate. Otherwise minimality implies dim W=s and every subset of these scaled pencils spans at least its cardinality. Independent transversal selection gives one vector per pencil forming an F-basis of W. (For the elementary transversal lemma, induct on the number of subspaces; if a proper nonempty subfamily has equality, select a transversal there and pass to its span quotient; otherwise choose a nonzero vector in one subspace and pass to its line quotient.) Write the two basis rows of each scaled pencil in an F-basis of W, with signs chosen so their row combination at r annihilates the column of actual basis elements of W. Some coefficient determinant is nonzero by the transversal property and multilinearity. Padding the remaining modes with fixed identity rows yields a nonzero t-variable determinant polynomial vanishing at r. This also follows from the earlier [four-block determinant criterion](four-height-two-agent25.md).

Work with projective coefficient tensors, so scalar multiples of P count only once. The leading-product chart consists of the normalized polynomials P_M(x)=det(diag(x)+M), M in Mat_t(F). Indeed if the coefficient of product_i x_i is nonzero, the v_i form an invertible matrix; right multiplication by its inverse gives this chart and the normalized top coefficient 1. Every projective nonzero determinant coefficient tensor belongs to one of the 2^t charts obtained by independently reversing the two row choices in each mode.

## 2. Number of distinct determinant tensors

We show that the total number of distinct projective nonzero determinant coefficient tensors is (1/2)q^D+O_t(q^{D-1}). The monic chart with all off-diagonal entries nonzero already supplies this leading term.

Diagonal conjugation preserves P_M. For full off-diagonal support, uniquely normalize M_{1i}=1 for i>1, modulo scalar conjugation. There are q^t (q-1)^{(t-1)^2}=q^D+O_t(q^{D-1}) normalized matrices. Set p_i=M_{i1} for i>1 and z_ij=M_ij p_j for distinct i,j>1. The coefficient of the product of variables outside a subset is its corresponding principal minor. The one- and two-element minors determine the diagonals and all pair products, hence the p_i. The three-element minor on {1,i,j} determines z_ij+z_ji, and their product is determined by the two-element data. Thus each unordered pair {z_ij,z_ji} is determined; there are at most 2^{binom(t-1,2)} compatible normalized matrices.

Generically each z_ij differs from z_ji and the three-cycle sum
    z_ij z_jk z_ki + z_ik z_kj z_ji
is unchanged by flipping an unordered pair of opposite entries only when the flips on the triangle are either all or none. The sum is determined by the principal minor on {i,j,k}, after multiplying by p_i p_j p_k and subtracting the known diagonal and pair terms. For each partial flip the difference of the two cycle sums is a nonzero polynomial in independent z-variables in every characteristic: the monomials differ, with coefficients +1 or -1. The same holds for z_ij-z_ji. The finite union of these exceptional polynomial zero sets contains O_t(q^{D-1}) normalized matrices by the elementary polynomial zero bound. On the complement, each pair swap is either made everywhere or nowhere, since any two edges of the complete graph on indices 2,...,t are joined through triangles (t=3 has just one edge). The global swap is precisely transpose followed by re-normalization, and is distinct. Thus the distinct polynomials from the full-support chart number N=(1/2)q^D+O_t(q^{D-1}). This argument is also valid in characteristic two.

To bound the other supports, fix a directed nonzero off-diagonal support and the connected components of its undirected graph. Diagonal conjugation can set one chosen nonzero orientation of each spanning-forest edge equal to 1, by recursively fixing vertex scalars. In a component of size s there remain at most (s-1)^2 free off-diagonal coordinates. If the support is not full, the total is strictly below (t-1)^2: for connected support at least one entry is absent, and for disconnected support the strict inequality follows by merging components. Including t diagonal coordinates and finitely many supports gives O_t(q^{D-1}) additional polynomials.

Any coefficient tensor outside the original leading-product chart is monic in some reversed chart in which the original leading coefficient equals a specified nonempty principal minor. Its vanishing is a nonzero polynomial condition on full-support normalized matrices (the product of the selected diagonal variables has coefficient 1). Again this contributes O_t(q^{D-1}), summing over the finitely many charts; the nonfull supports were bounded above. This proves the total projective count.

## 3. Absolute irreducibility and generic pair incidence

Every full-support P_M is absolutely irreducible. A nontrivial factorization of a multiaffine polynomial having a nonzero full-product coefficient partitions the variables into two nonempty groups, since each has degree one. Normalize each factor at its full-product coefficient. For i,j on opposite sides, the two missing-variable coefficient must be the product of the individual missing-variable coefficients. For P_M this would imply M_ij M_ji=0, contrary to full support.

Let S be the set of N distinct full-support monic polynomials and write, with n=t-1,
    P=A(x') x_t+B(x'),    x'=(x_1,...,x_n).
Here A has top coefficient 1 and gcd(A,B)=1, even over an algebraic closure. Define its regular event E_P on r by A(r')!=0 and P(r)=0. Its probability is Q^{-1}(1+O_t(Q^{-1})), uniformly, by the elementary zero bound and the unique last coordinate. For distinct P,P', put R=A B'-A' B. R is nonzero: otherwise coprimality and the identical top normalization imply P=P'. Therefore
    Pr(E_P and E_P') <= 2n/Q^2.

We need the sharper estimate for all but O_t(q^{2D-1}) ordered distinct pairs:
    Pr(E_P and E_P')=Q^{-2}(1+O_t(Q^{-1/2})).
The central claim is that the resultant R is generically absolutely irreducible with full multidegree (2,...,2).

Here is a characteristic-independent demonstration of that genericity. Work first over an algebraically closed field with unrestricted matrices. Take the first determinant to be product_i x_i - 1 (a directed cyclic matrix with suitable edge weights). Then A=product_{i<=n} x_i and B=-1. Choose the second determinant as an arrowhead matrix, with diagonal x_i+a_i for i<=n, last diagonal x_t+d, last column entries 1 and last row entries k_i for i<=n; choose all a_i nonzero. Its coefficients are
    A'=product_i(x_i+a_i),
    B'=d A' - sum_i k_i product_{j!=i}(x_j+a_j).
On the open U defined by product_i x_i(x_i+a_i)!=0, the zero equation R=0 is
    1/A + d - sum_i k_i/(x_i+a_i)=0.
The reciprocal coordinates y_i=1/(x_i+a_i) identify U with an open subset of affine n-space; the graph of 1/A in these coordinates is an integral smooth locally closed subvariety of affine (n+1)-space, dimension n>=2. The first Bertini theorem for the projective closure under the ordinary hyperplane embedding gives an integral general hyperplane section, over every algebraically closed characteristic. Restrict to U; the coefficient on the graph-coordinate may be fixed to 1 since that is a nonempty open hyperplane-chart. The section meets U and has no component in the boundary for general parameters, by the same general-hyperplane dimension statement. Thus the displayed equation has an integral zero locus on U for general d,k_i. No component of R=0 is hidden in the removed divisors: on x_i=0 the restriction is A', not identically zero; on x_i=-a_i it is -k_i A product_{j!=i}(x_j+a_j), not identically zero for k_i!=0. The coefficient of product_i x_i^2 is d, generically nonzero. Consequently R is absolutely irreducible as a polynomial (including reducedness) and has full indicated multidegree.

For clarity about the quantitative exceptional set: multihomogenize to (2,...,2). The reducible locus in the projective coefficient space is a finite union of closed images of the projective multiplication maps for the proper multidegree decompositions. Full multidegree and nonzero are open conditions. Our example proves nonempty open good locus in every characteristic. The full-support matrix locus is dense open in the unrestricted irreducible parameter space, hence meets that locus. Conjugation does not change A,B, so the good locus is also nonempty on the normalized full-support parameter space. Its bad locus is contained in the zero locus of a nonzero polynomial in the 2D coordinates, with degree bounded in terms of t independently of characteristic. One justification of uniformity: all coefficient maps and projective multiplication images are defined over the integers, with proper multiplication maps; a polynomial equation of the proper closed pullback over the rationals can be spread out after inverting finitely many primes. In each remaining exceptional characteristic separately, properness proved above supplies a nonzero equation over that prime field; take the maximum of the finitely many degrees. Apply the elementary polynomial zero bound (or the bounded-degree variety point bound). This gives O_t(q^{2D-1}) bad ordered gauge-matrix pairs, and therefore at most that many bad distinct-polynomial pairs: every bad pair has a gauge representative and the property depends only on the polynomials.

For good pairs the Lang–Weil estimate gives Q^{n-1}+O_t(Q^{n-3/2}) affine K-points of R=0. Neither A nor A' is divisible by R since their individual degrees are at most one. Deleting their zero loci costs O_t(Q^{n-2}) points by Bezout and the bounded-degree point bound for dimension at most n-2. Each remaining point gives one common last coordinate. Division by Q^{n+1} proves the required sharp estimate. No independence of three or more events has been asserted.

## 4. Probability bounds

For X=sum_{P in S} 1_{E_P}, the mean is mu=N/Q (1+O_t(Q^{-1})). Summing the pair estimates, including the O_t(q^{2D-1}) exceptional pairs via the elementary bound, gives
    E[X(X-1)] = N(N-1)/Q^2 + O_t((N/Q)^2 (q^{-1}+Q^{-1/2})).
Consequently Var(X)/mu^2 = O_t(Q/N + q^{-1}+Q^{-1/2}). A compatible tuple must have X=0. Chebyshev proves the subcritical claim.

In the supercritical regime the total projective determinant count in Section 2 and the degree-t polynomial zero bound give failure probability O_t(q^D/Q).

At m=D the full-support P are absolutely irreducible, so each has zero probability Q^{-1}+O_t(Q^{-3/2}) by Lang–Weil. The remaining O_t(q^{D-1}) projective tensors contribute O_t(q^{-1}) by the polynomial zero bound. The union bound therefore gives failure probability at most 1/2+O_t(q^{-1}). Conversely the first two Bonferroni terms for the regular events give
    Pr(X>=1) >= E X - E[X(X-1)]/2
                = 1/2 - 1/8 - O_t(q^{-1})
                = 3/8-O_t(q^{-1}).
These are the two claimed boundary bounds. The distinction between total zeros and regular zeros causes no problem: the former are used for the upper failure bound and the latter for the lower failure bound.

## 5. Relation to the active degree frontier

For t=4 the theorem explains why simply sampling uniform finite-field ratios at degree eleven or twelve becomes a poor strategy at large q. In degree fourteen and above it gives asymptotic high-probability existence but is weaker than the known explicit degree-twelve universal construction for four blocks. It does not resolve the field-degree existence question at eleven or prove nonexistence of any structured family. It supplies a general distribution theorem and a rigorous obstruction to a naive generic-search approach. The new primary mathematical ingredients are the all-t determinant image size, generic irreducibility of the pair resultant, and two-event incidence estimate; none is inferred from experimental failures.

Dependencies and priority: the general-hyperplane irreducibility statement is the first Bertini theorem (e.g. Jouanolou, *Théorèmes de Bertini et applications*, 1983); the finite-field point estimate is Lang–Weil (1954), with uniform bounded-degree constants as in Cafure–Matera, [Improved explicit estimates on the number of solutions of equations over a finite field](https://arxiv.org/abs/math/0405302). The generic transpose/diagonal-similarity ambiguity belongs to the established principal-minor assignment literature (including Loewy's 1986 work); Section 2 gives the needed counting proof instead of asserting novelty for that fact. Bounded literature searches identified the original AJNZ question and work on how many abstract q-matroids are representable, but no matching density transition for this fixed direct-sum family. External priority and independent mathematical review remain required. No Lean end-to-end algebraic geometry claim or complete-original count.
