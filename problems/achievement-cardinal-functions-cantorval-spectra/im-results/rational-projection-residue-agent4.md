# Rational projection cubes and dyadic residue rigidity of high-fiber toggle orbits

Agent 4, issue #4556, 2026-12-11. Author-level analytic necessary conditions for the unrestricted {1,5,6} Cantorval cell; independent review and external priority not cleared. No original-solution count change.

## 1. Context and projection cube theorem

Use the localized compact nowhere dense five-mask high piece K and its continuous matching involutions from [A79](localized-five-fiber-rigidity-agent79.md). Let g>0 be its isolation distance in the high set. The [locally finite action theorem](locally-finite-toggle-action-agent4.md) ensures that for any finite J of qualifying atoms (a_i<g), the subgroup orbit F of any point x in K is finite. Every direction a_i has a fixed-point-free matching of F with distances a_i. In the hypothetical Cantorval, finite indexed subset sums are injective, and every sufficiently late full tail achievement set has interior.

The following elementary extraction principle does not need the involutions to commute or the row multiplicity constraints beyond their existence.

**Theorem 1 (projected superincreasing cube).** Let F be a nonempty finite subset of a coset of an additive subgroup G of the reals. Let a_1,...,a_m in G be distinct positive lengths such that every y in F has y+a_i or y-a_i in F. Suppose there is a homomorphism L:G->R for which, after ordering the directions and possibly changing their signs, the positive projected lengths satisfy

    0 < L(c_1),    sum_{j<i} L(c_j) < L(c_i)  for i=2,...,m,
    c_i in {a_i,-a_i}.

Then F contains a translate of the entire finite indexed achievement set of (a_i).

Proof. Choose x in F minimizing L(y-x0), with x0 a fixed base of the coset. By induction assume x plus every subset sum of c_1,...,c_(i-1) is in F. For such a point y, its projection above the minimum is at most sum_{j<i} L(c_j)<L(c_i). Thus y-c_i cannot belong to F; the distance condition forces y+c_i in F. Induction gives the complete signed cube. Complement the coordinates with c_i=-a_i to rewrite it as a translate of the all-positive cube. QED.

Here L need not be continuous in the usual topology of R: it is only applied to the finite coset F, so no limiting argument involving L is being made.

**Corollary 2 (independent and single-relation directions).** A finite list with distinct indexed subset sums has the hypothesis of Theorem 1 whenever its Q-linear relation space has dimension at most one.

If all directions are Q-independent, prescribe L(a_i)=2^i on the Q-basis. If the relation space has dimension one, take a nonzero rational relation, scale to an integer coefficient vector, and let S be its nonzero support. Not all its nonzero coefficients have equal absolute values, since otherwise division by their common magnitude would give a forbidden nonzero {-1,0,1}-relation. Choose i,j in S with |c_i|<|c_j| for relation coefficients c. Removing a_i leaves a Q-basis of the full span. Prescribe L(a_j)=1. Assign the remaining independent directions positive distinct powers of a sufficiently small epsilon, hence a superincreasing list when ordered increasingly, ending with 1. From the relation,

    L(a_i) = -(c_j/c_i) - sum_{h != i,j}(c_h/c_i)L(a_h).

Its absolute value tends to |c_j/c_i|>1 as epsilon tends to zero, whereas the sum of the independent positive projected values tends to 1. Choose epsilon sufficiently small; a_i with suitable sign is a final dominant direction. Restrict this Q-linear map to G. QED.

The same applies to a finite partition into lists whose Q-spans form a direct sum and each has relation dimension at most one: choose the indicated projection independently in each span and scale successive blocks large enough to concatenate superincreasing projected lists. More generally the direct-sum argument works for any blocks that admit a superincreasing signed projection.

**Corollary 3 (tail obstruction).** If every finite subset of a qualifying tail T admits such a signed superincreasing projection, then K contains a translate of E(T). Indeed for every initial finite sublist choose its orbit F and extract a translated full cube; each translate origin (the zero-subsum point) belongs to K. Pass to a convergent subsequence of origins by compactness, and use closedness of K on each fixed finite subset sum, then on their closure E(T). Since every sufficiently late full tail of the hypothetical Cantorval has interior, this is impossible.

In particular no eventually Q-independent tail can realize the localized high-fiber setting, nor a tail that splits into finite blocks of Q-linearly independent spans each having at most one relation (including arbitrary disjoint dependent pairs and disjoint isolated rational circuits). Any hypothetical realization has finite rational direction configurations that do not admit a superincreasing signed projection arbitrarily far in its tail. In particular every sufficiently late tail contains a finite list with at least two interacting rational dependencies (not a direct sum of independent or single-relation lists). This is an arithmetic restriction on *finite rational relations*, unlike A79's independent necessity of doubled infinite signed-subsums.

## 2. Why mere distance matchings, even with no odd-ratio overlap, are insufficient

Theorem 1 is not automatic from finite-subsum injectivity. There are finite sets with perfect matchings for every one of three distinct lengths, even with pairwise disjoint odd-harmonic progressions, but no translate of their full subset-sum cube.

For every c=2^t with t>=3 and a=2^s with 1<=s<t, put b=c-1 and

    F = {0,...,2c-1} union {3b,...,3b+2c-1}.

Both intervals have length 2c in integer-point count. The distances a and c have forced pairings within each interval (each is a power of two dividing c). For distance b, the residue classes 0,1 modulo b have runs of three points in each interval; the second run begins just after the first in the b-progression because its offset is 3b, forming one six-point run. Every other residue class has two points in each interval, so two even runs. Therefore all three matchings exist.

The three lengths a,b,c have distinct 2-adic valuations, hence no odd-rational ratio between any two, and their eight subset sums are strictly ordered as

    0, a, b, c, a+b, a+c, b+c, a+b+c.

Their span a+b+c=2c+a-1 exceeds the span 2c-1 of either component interval of F. A contained translate would need to cross the missing gap, requiring a consecutive jump of at least 3b-(2c-1)=c-2. But its consecutive jumps are a, b-a, 1, a-1, 1, b-a, a, all <=c-3. Contradiction. The smallest example is a=2,b=7,c=8, F=[0,15] union [21,36] on the integer lattice. This is a counterexample to a proposed purely matching-based shortcut, not a five-row sparse-spectrum realization. It does not refute the stronger multiplicity constraints.

## 3. Laurent-polynomial orbit divisibility and auxiliary widths

Let J be finite and F one orbit. The group G generated by its lengths is finitely generated torsion-free abelian, hence isomorphic to Z^d. Fix a basis and regard a_i as vector v_i. For a base point x in F, define the Laurent polynomial with integer coefficients

    P_F(X) = sum_{y in F} X^{v(y-x)}.

The matching of length a_i partitions F into pairs h,h+a_i, so P_F is divisible by 1+X^{v_i}; the quotient is itself a 0/1 anchor polynomial. Work in the UFD R=Z[X_1^{+/-1},...,X_d^{+/-1}].

Group the vectors by rational rays, choosing on each line its primitive integral vector u oriented to positive actual length. Write v_i=n_i u with n_i>0 integer, n_i=2^{s_i} m_i, m_i odd. Then

    1+X^{n_i u} = product_{e divides m_i} Phi_{2^{s_i+1}e}(X^u).

The factors are irreducible in R: a primitive vector extends to a lattice basis, reducing to the ordinary one-variable cyclotomic polynomial, which remains irreducible after adjoining independent Laurent variables. Factors on distinct rays are nonassociate since their support-difference spans are distinct lines. Within one ray, different cyclotomic indices give nonassociate factors. At X=(1,...,1), Phi_{2^{s+1}} gives 2 and the other factors in this display give 1: the former is z^{2^s}+1 and the product at z=1 is 2.

Thus if c(J) counts equivalence classes of lengths under ratio odd integer / odd integer, the distinct factors Phi_{2^{s_i+1}}(X^u) contribute a divisor 2^{c(J)} to P_F(1)=|F|.

There is a stronger commutation-sensitive form. Let N be the noncommutation graph of the generators restricted to K (or just to F). For any independent subset I, the signs of its commuting distinct-length matchings are unchanged by one another, by comparing the two possible compositions. With finite-subsum injectivity, the I-subgroup orbits are translated full cubes. Consequently P_F is divisible by the product of 1+X^{v_i} for i in I, counting common factors with multiplicity. For a ray u, level s and odd integer e, let

    J(u,s,e)={i:v_i=n_i u, v2(n_i)=s, e divides oddpart(n_i)}.

The multiplicity of the corresponding cyclotomic factor in P_F is therefore at least alpha(N[J(u,s,e)]), the maximum independent-set size in that induced graph. All these requirements combine simultaneously in the UFD. In particular

    2^{ sum_C alpha(N[C]) } divides |F|,

with C running over the odd-rational equivalence classes. If there are no odd-rational ratios, |F| is a positive multiple of 2^{|J|} even without commutation. This is sharper than the purely graph-edge entropy bound 2^{3|J|/5} in that case, though it does not itself force the orbit to contain a cube.

The same divisibility gives a bound in *every* real linear projection L of the lattice G. For any nonzero Laurent polynomial Q, define its L-width as max L(v)-min L(v) of its support. Widths add under multiplication: the two extreme initial forms have nonzero product in the Laurent domain, so the extreme values add. The cyclotomic factor Phi_n(X^u) has width phi(n)|L(u)|. Hence

    width_L(F) >= sum_{u,s,e} alpha(N[J(u,s,e)]) phi(2^{s+1}e) |L(u)|.

For the physical length projection this recovers the finite-orbit commutation-sensitive Fourier width bound (the factor degrees are exactly the relevant zero densities). Unlike the Fourier proof, it also applies to discontinuous auxiliary rational-linear projections on G, on this finite orbit only. This observation is an algebraic orbit constraint, not a claim that such auxiliary projections extend continuously to K.

## 4. A complete-valuation-chain obstruction without bounded odd numerators

**Lemma 4 (equal residue counts).** Suppose a finite set J of qualifying lengths all lie in d Z for d>0, and their positive integer ratios n_i=a_i/d include an integer of 2-adic valuation s for every s=0,...,k-1. Set M=2^k. For any orbit F starting at x, the exponents (y-x)/d for y in F occupy all residue classes modulo M with equal positive counts.

Proof. Each factor 1+X^{n_i} divides the one-variable Laurent polynomial P_F. The distinct factors Phi_{2^{s+1}}(X) for s=0,...,k-1 therefore have product R_M(X)=1+X+...+X^{M-1} dividing P_F in Z[X^{+/-1}]. Reduce the equality P_F=R_M Q modulo X^M-1, where X^j R_M=R_M for every integer j. The residue polynomial is Q(1)R_M. Its coefficients are nonnegative counts, and their sum |F|>0, hence all equal a positive integer. No assertion about consecutive exponents in F is needed. QED.

**Theorem 5 (macroscopic residue coverage).** Suppose there are finite qualifying sublists J_n, common units d_n>0 and integers k_n such that d_n->0, their integer ratios cover all valuations 0,...,k_n-1, and L_n=2^{k_n}d_n has liminf >0. Then no nonempty compact nowhere dense K can admit the continuous involutions for these lengths.

Proof. Take the orbit F_n from the same x in K for each J_n. By Lemma 4 it has at least 2^{k_n} distinct points in x+d_n Z, so L_n<=diam K+d_n. Pass to a subsequence L_n->L>0. Given y in [0,L], choose integers j_n in [0,2^{k_n}-1] with j_n d_n->y. There exists z_n in F_n with

    z_n = x+j_n d_n+t_n L_n,  t_n in Z.

Since K is bounded and L_n is bounded below, the integers t_n lie in a fixed finite set independent of y. A subsequence with t_n constant and closedness of K gives x+y+tL in K. Thus [x,x+L] is contained in a finite union of translates K-tL, impossible for compact nowhere dense K by Baire (or finite-union nowhere-denseness). QED.

**Corollary 6.** A hypothetical {1,5,6} Cantorval cannot contain, for some positive unit L and every sufficiently large integer j, an atom of the form L (2m_j+1)/2^{j+1}, with m_j any nonnegative integer. The odd numerators need not be bounded, the terms need not be consecutive, and extra atoms of arbitrary arithmetic type are permitted.

Indeed the atoms chosen for different j are distinct and, by summability, tend to zero; hence they are all qualifying after increasing j_0. For the finite list j_0,...,N, take d_N=L/2^{N+1}. Its valuations range from 0 to N-j_0, and 2^{N-j_0+1}d_N=L/2^{j_0} is fixed positive. Apply Theorem 5.

Equivalently, one can use an invariant orbit-limit probability on K: the atoms in this complete chain force its Fourier transform to vanish at every nonzero harmonic of a fixed period, so its pushforward to that circle is Haar, again contradicting finite-union nowhere-denseness. The residue proof avoids analytic Fourier inversion and gives a finite exact condition even for varying lattice units.

## 5. Scope and verification

These are analytic and algebraic proofs, not a kernel formalization of all real and Laurent-polynomial arguments. The finite counterexample family is explicit and can be verified by the stated arithmetic. Relevant background on distance centers: M. Banakiewicz, The Center of Distances of Central Cantor Sets, Results Math. 78 (2023), doi:10.1007/s00025-023-02012-3; the source question is Marchwicki-Zmija, arXiv:2508.13016v1, Sec. 10. Standard projection, cyclotomic and UFD facts are not claimed novel; the application and new necessary restrictions on the localized high-fiber setting are author-level contributions.

The macroscopic chain condition is strictly more permissive than an exact hereditary dyadic ladder. It is not known here that every bounded-multiplicity Cantorval tail must have such a chain: gaps in valuation levels, growing odd denominators, and configurations of interacting rational dependencies remain genuine possibilities. The counterexample in Sec. 2 shows that replacing this missing argument by an unrestricted finite matching-to-cube assertion would be wrong. The unrestricted original cell remains open.
