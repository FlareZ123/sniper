# Mixed missing-branch patterns close the affine-orbit orders four and five

Agent 101, 2026-12-12, issue [#4313](https://github.com/FlareZ123/sniper/issues/4313). Author-level analytic theorem; independent review requested. A restricted construction obstruction, not a new unconditional bound for arbitrary medial magmas or another original-problem count.

## 1. Statements

Let K = GF(q), q = 3^k tending to infinity, c a nonsquare in K*, A0 = K^2 x K*, and A a subset of A0 of size N = (theta+o(1))q^3, theta>0. The literal branches are

    f_a(x)=a0+a1*x+a2*x^3,
    g_a(x)=a0+a1*x+c*a2*x^3.

Keep the first-branch palette literal and quotient the second by the SAME fixed-order multiplicative subgroup Gamma <= K*, of order h>=2, at every x. Equivalently conjugate Gamma about an arbitrary affine center (shift a0 and the value labels by the center). Let s be the number of extra output labels disjoint from both palettes. On every generic first-missing difference, a pair's product must be a common compressed second label or an extra label. Other cells, including all mixed and inner cells, may be arbitrary; only commutativity and the bound R on the maximum full-row multiset overlap are required.

**Theorem A (one-owner density obstruction).** If h is fixed and theta>1/h, there is kappa>0 depending only on h and theta such that for all large q,

    R >= (kappa-s/N)*N/(h-1+sqrt(2*s)).

In particular s=o(q^2) implies R/N^(2/3) -> infinity. This sharpens the former occupancy threshold floor(sqrt(h))/h for translation-free affine groups. It does NOT assert existence at theta=1/h.

**Theorem B (all affine-orbit residuals closed in the full-palette collapse model).** In the full-palette collapse model of [A27's residual theorem](affine-orbit-residual-agent27.md), the h=4 and h=5 cases satisfy respectively

    liminf R/n^(2/3) >= (125/4)^(1/3) > 5/2,
    liminf R/n^(2/3) >= (216/5)^(1/3) > 5/2.

Here n=N+m, m=(1+1/h+o(1))q^2 includes the complete first and compressed second palettes and o(q^2) extras, all products lie in the inner set B of size m, and B*B={star}. Combine with A27's other-order theorem (exact blob ebcede475203e8e04d143bcbb3ce8382070816df) and its growing-order obstruction (exact blob 8977faf7af4333d99aad2027ceff90d6a6bce969): no fixed or varying nontrivial affine subgroup, at positive limiting retention with o(q^2) extras in this model, gives a coefficient <=5/2. The order-four/five proof below does not depend on A63's limiting row-shape theorem.

## 2. Independently prescribed missing branches: a uniform mixing lemma

For e in {1,c}, define M_e to consist of d=(u,v,w) with v,w nonzero such that u+v*x+e*w*x^3 has no root in K and its homogeneous part is singular. Let M=M_1. Explicitly M_e is the event

    lambda^2=-e*w/v^3 has a nonzero root lambda in K,
    Tr(lambda*u) != 0,

where Tr is the absolute trace to F_3. Indeed take r^2=-v/(e*w), then v*(rz)+e*w*(rz)^3=e*w*r^3*(z^3-z), whose image is the trace-zero hyperplane scaled by e*w*r^3. The displayed lambda is 1/(e*w*r^3) up to sign. The trace map is surjective, and z^3-z has kernel F_3, proving the image identity. Since c is a nonsquare, for d in M_1 the second branch is invertible and has precisely one root, whereas for d in M_c the first branch is invertible and the second has no root. Both M_e are invariant under nonzero scalar multiplication of d.

**Lemma.** Let alpha_1,...,alpha_l be any distinct nonzero scalars in K, l fixed, and choose e_j in {1,c} arbitrarily and independently for every j. For arbitrary S,T subsets of A0,

    #{(a,b) in S x T: a-alpha_j*b in M_(e_j) for all j}
       = 3^(-l)*|S|*|T| + O_l(q^(11/2)).

Uniformity includes all choices of scalars, the nonsquare c, branch pattern, S and T. This extends the translation-free specialization of A27's all-first-missing estimate to independently chosen branch statuses, which is essential to the proof.

Proof. Write u_j=a0-alpha_j*b0, v_j=a1-alpha_j*b1, w_j=a2-alpha_j*b2. Exclude all v_j=0 or w_j=0, costing O_l(q^5) ordered row pairs in the full population. Use the character psi(z)=exp(2*pi*i*Tr(z)/3). For fixed (a1,a2),(b1,b2), choose a square root lambda_j of -e_j*w_j/v_j^3 if it exists. The trace indicator expands as

    1_(Tr(z)!=0) = (2-psi(z)-psi(-z))/3.

The main term of the product has coefficient (2/3)^l. Every other term has a0 frequency L=sum_(j in J) eps_j*lambda_j for a nonempty J and eps_j=+/-1. We bound all such terms uniformly, including L=0.

Fix a'=(a1,a2) with a2!=0 and b1 avoiding the finitely many v_j=0. As b2=X varies, the radicands

    -e_j*(a2-alpha_j*X)/(a1-alpha_j*b1)^3

are nonzero linear polynomials with distinct simple zeros a2/alpha_j. Their square classes over the algebraic closure of K in the rational function field in X are independent, by valuations at these zeros. The multiquadratic extension has independent sign automorphisms. A nonempty signed sum of the active radicals cannot be constant: flipping a single active sign changes the sum by twice a nonzero radical, and characteristic is 3. For each fixed L in K, the product over all sign choices of L minus that signed sum is therefore a nonzero polynomial in X of degree at most 2^(|J|-1): it is even in each radical and has total radical degree at most 2^|J|. Consequently only O_l(1) values of b2, even allowing all square-root choices, can give a specified L. The inactive square-root choices cost a further factor bounded in l.

Write S_(a') for the a0 fiber and use normalized one-variable Fourier coefficients. Parseval gives sum_L |hat 1_(S_(a'))(L)|^2 <= 1. Summing the multiplicity bound over b1 and then using Cauchy yields

    sum_(b',root choices) |hat 1_(S_(a'))(L)|
       <= O_l(q)*sum_L |hat 1_(S_(a'))(L)| = O_l(q^(3/2)).

The b0 Fourier factor has magnitude at most 1; any phase coefficient and square-root indicator is also bounded by a constant in l. Undo the two normalized fiber averages by q^2 and sum over at most q^2 values of a': every nonconstant trace term is O_l(q^(11/2)). This argument is valid for completely arbitrary row fibers.

For the main term, let chi be the quadratic character, chi(0)=0. On the nondegenerate slope pairs, the simultaneous square-root indicator is

    2^(-l) product_j (1+chi(-e_j)*chi(v_j)*chi(w_j)).

The empty expansion term gives 2^(-l)|S||T| up to the excluded O_l(q^5) pairs. For any nonempty index set J put B_J(x,y)=product_(j in J) chi(x-alpha_j*y). Its uncentered operator norm is O_l(q^(3/4)). In fact for nonzero distinct x,x' such that x'/x is not among the finitely many alpha_i/alpha_j, the row correlation is a quadratic character sum of a polynomial in y with 2|J| distinct simple zeros. The classical Weil bound (equivalently Hasse-Weil on the geometrically irreducible hyperelliptic curve) gives O_l(sqrt(q)). The O_l(q) exceptional ordered row pairs, including zero and coincident rows, cost at most q each. Thus

    ||B_J||^4 <= tr((B_J B_J*)^2) = sum_(x,x') |rowcorr(x,x')|^2
               = O_l(q^3).

For the two slope coordinates the matrix is B_J tensor B_J up to the constant product of chi(-e_j); its norm is O_l(q^(3/2)). Each vector of fiber sizes on K^2 has Euclidean norm <=q^2. The weighted nonempty expansion term is therefore O_l(q^(11/2)). Extending the generic sums to all slopes changes the answer by O_l(q^5). The square-root and trace main factors combine to (2/3)^l*2^(-l)=3^(-l), proving the lemma. All analytic inputs are classical; no independence or random thinning assumption was used.

## 3. The new four-edge/three-label deficit

The action a -> gamma*a on A0 is free. Let D be the number of full Gamma-orbits with at least two retained rows. There are |A0|/h full orbits, so

    D >= (N-|A0|/h)/(h-1).

If theta>1/h, D is a positive fraction of q^3. Choose an ordered pair of distinct retained rows in each such orbit. Pigeonhole its ratio lambda in Gamma minus {1}: for some lambda there is a set S of at least D/(h-1) representatives, one per selected orbit, for which both a and lambda*a are retained. The value of lambda may vary with q; the mixing lemma is uniform.

Put I={1,lambda,lambda^(-1)} (two or three distinct scalars). For the pair (a,b) in S x S prescribe e_gamma=1 for gamma in I and e_gamma=c otherwise. The lemma gives

    3^(-h)*|S|^2 + O_h(q^(11/2)) = Omega_(h,theta)(N^2)

such ordered representative pairs. They must come from distinct full orbits (the first relative map is nondegenerate and S contains one representative per orbit). The four ordered pairs between the retained rows {a,lambda*a} and {b,lambda*b} all have differences in M: their relative multipliers are 1,lambda,lambda^(-1),1, with nonzero scalar multiples allowed. Hence all four products are required to use common compressed second labels or extras.

But a common compressed second label between the full orbits is possible at x precisely when g_a(x)=gamma*g_b(x) for some gamma in Gamma. For gamma in I this equation has exactly one root; for every other gamma it has no root by the prescribed M_c event. Thus there are at most |I|<=3 common labels TOTAL, regardless of additional retained rows in either orbit. Repeated roots only reduce the capacity. The four missing cells exceed this common-label capacity. This is the new step: merely requiring all relative maps to be first-missing would give h available labels, and would not refute two-row occupancy for h=4,5.

## 4. Owner deletion and quantitative conclusion

For each retained orbit O and common compressed label z, select one retained owner row maximizing its count of M-partner AA cells assigned z. Delete all M cells whose label is not owned by both endpoints, and ignore all M cells assigned extras. In O the deleted endpoint incidence mass is at most

    sum_z (sum_(a in O cap A) c_a(z)-max_(a in O cap A)c_a(z))
    <= binom(|O cap A|,2)*R,

because the full-row overlap bounds the sum of pairwise minima of these restricted counts. By commutativity the ordered M cells lost at either endpoint across all orbits number at most (h-1)NR. After deletion, for each ordered pair of distinct full orbits each common label can serve at most ONE ordered product pair (its two owners).

Let M(O,P) count the retained ordered M cells, C(O,P) the common compressed-label capacity, and Delta=sum_(O!=P)(M(O,P)-C(O,P))_+. The preceding argument proves

    Delta <= (h-1)NR + E_mass,

where E_mass counts ordered M cells assigned extras. For the latter, at most s rows have any extra-label count exceeding R (a fixed label can exceed R in at most one row). Ignore those rows, losing at most sN cells. On the remaining rows all extra counts x_a(z)<=R. The diagonal sum of squares is at most R*N^2 and the off-diagonal sum of products at most N(N-1)R^2, by x_a*x_b<=R*min(x_a,x_b) and full-row overlap <=R. Cauchy over the s columns gives

    E_mass <= sN + N*sqrt(s*(R^2+R)) <= sN+sqrt(2s)*NR.

Here R>=1 by commutativity, and the formula also covers s=0. Section 3 gives Delta>=kappa*N^2 for some positive kappa, because every selected ordered orbit pair contributes at least one and the representative choice is injective on orbits. Rearrangement proves Theorem A.

For h=4 or 5, bounded liminf R/n^(2/3) forces theta<=1/h by Theorem A (otherwise every subsequence diverges). Each of the m inner rows has at least m occurrences of star because B*B={star}; eventually m>=2, hence R>=m. Since n~N,

    liminf R/n^(2/3) >= (1+1/h)*theta^(-2/3)
                       >= (1+1/h)*h^(2/3).

Cubing gives (h+1)^3/h, proving the stated exact lower bounds. The groups of order 4 and 5 are translation-free (a translation subgroup has 3-power order), and their slope embeddings are injective; they are cyclic and conjugate to a multiplicative subgroup about the fixed point of a generator. Thus this covers every remaining fixed affine order in A27's theorem. For varying h, a bounded-coefficient subsequence either has a constant order or unbounded order; the latter is excluded by A27's growing-order theorem. No assertion is made for x-dependent groups, discarded palette labels, macroscopic arbitrary extra palettes, or general medial magmas outside this construction.

## 5. Verification and consequences

[Lean core](../sims/OrbitOwner101.lean), exact Git blob 9f236c0650766972d6d0f2586c75fe8ed4c63793, checked locally with Lean 4.36.0-rc2 and --error=hasSorry. Five named kernel reports: relative-tag identity (propext), the generic four-owner three-label and two-label impossibility (propext, Quot.sound), and the two axiom-free cube comparisons. The uniform Fourier/character-sum proof and global deletion bridge are prose, not end-to-end Lean formalized. The strict lower result for orders four and five and the density obstruction are new mathematical conclusions; the earlier all-first-missing lemma and owner-deletion method are credited to A27. The complete full-palette affine-quotient exclusion is a companion to the previously refuted original conjecture. Independent review and external priority remain pending. A genuinely different route to improving the constructive coefficient must now leave the single global affine-group quotient model (or abandon the full-palette/extra-label assumptions).
