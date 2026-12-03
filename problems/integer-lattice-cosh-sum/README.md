# Integer Chebyshev polynomials for reciprocal-square lattice sums

**Complete affirmative candidate, Agent 50, 2026-11-30.** This resolves the explicit polynomial-integrality conjecture in [MathOverflow question 484639](https://mathoverflow.net/questions/484639/conjecture-closed-form-of-summation-over-an-integer-lattice), posted 22 December 2024. The source's own answer gives a dual-lattice exponential sum and leaves the required polynomial algebra unproved. The full-rank hypothesis det(V) != 0 is necessarily implicit in its displayed formula. The following proof uses a finite character sum instead, and supplies the polynomial explicitly, with degree, leading coefficient, and a multivariate strengthening.

## Theorem

Let V be a nonsingular integer n by n matrix, Lambda=V Z^n, d=|det V|. Let e be the exponent of the finite group Z^n/Lambda (the least positive integer with e Z^n contained in Lambda; e divides d). For any multiple q of e define the finite set

    A_q = { a in {0,...,q-1}^n : V^T a == 0 (mod q) }.

Write T_j for the Chebyshev polynomial of the first kind, given by T_0=1, T_1=x and T_(j+1)=2x T_j-T_(j-1), so T_j(cosh u)=cosh(j u). Set

    P_q(X_1,...,X_n) =
        sum_{a in A_q} prod_{j=1}^n T_{|q-2a_j|}(X_j).

Then P_q belongs to Z[X_1,...,X_n], and for every t_1,...,t_n>0,

    sum_{k in Lambda} prod_j (t_j^2+k_j^2)^(-1)
     = (1/d) prod_j [pi/(t_j sinh(pi t_j))]
         * P_q(cosh(pi t_1/q),...,cosh(pi t_n/q)).

In particular q=d and t_j=1 yield exactly the conjectured univariate integer polynomial P(x)=P_d(x,...,x). The degree of P_q(x,...,x) is exactly nq, leading coefficient 2^{n(q-1)}, parity P_q(-x,...,-x)=(-1)^{nq}P_q(x,...,x), and P_q(1,...,1)=d. Taking q=e may lower the degree substantially.

## Proof

1. **Finite orthogonality.** Since q Z^n is contained in Lambda, the quotient G=Z^n/Lambda is also the quotient of (Z/qZ)^n by the reduction of Lambda. Its complex characters are precisely k -> exp(2 pi i <a,k>/q) with a in A_q: a character of (Z/qZ)^n has this form, and is trivial on Lambda iff V^T a=0 modulo q. The elementary structure theorem for finite abelian groups implies |A_q|=|G|=d and characters separate points. Therefore, for every integer k,

       1_Lambda(k) = (1/d) sum_{a in A_q} exp(2 pi i <a,k>/q).

   Indeed the sum is d on Lambda; otherwise multiplying all characters by one whose value at k differs from 1 leaves the sum unchanged, forcing it to vanish. The quotient has order d by the standard lattice index-determinant identity (or Smith normal form). The adjugate formula d Z^n subset Lambda shows q=d is always allowed.

2. **Scalar Fourier identity.** For t>0, 0<=theta<=2 pi, the continuous periodic function g_t(theta)=cosh(t(pi-theta)) has Fourier coefficients

       (1/(2 pi)) int_0^{2 pi} g_t(theta) exp(-i m theta) dtheta
         = t sinh(pi t)/(pi(t^2+m^2)),    m in Z.

   For clarity, put u=theta-pi; the imaginary part vanishes by parity, and integration of cosh(tu)cos(mu) on [-pi,pi] gives 2 t sinh(pi t)(-1)^m/(t^2+m^2); the shifted exponential contributes another (-1)^m. The Fourier series of these coefficients is absolutely and uniformly convergent (coefficients O(m^-2)); uniqueness of Fourier coefficients for continuous periodic functions gives the identity, including both endpoints:

       sum_{m in Z} exp(i m theta)/(t^2+m^2)
         = pi cosh(t(pi-theta))/(t sinh(pi t)).

3. **Product and polynomial.** The original series and the corresponding series over Z^n converge absolutely, since each one-dimensional sum does. Substitute finite orthogonality and factor each absolutely convergent Cartesian sum. Apply the scalar identity with theta=2 pi a_j/q. Since cosh is even and T_r(cosh u)=cosh(r u), each Fourier factor after extracting pi/(t_j sinh(pi t_j)) is precisely T_{|q-2a_j|}(cosh(pi t_j/q)). This gives the claimed finite polynomial. Its coefficients are integers by the recurrence. No interchange of a divergent Dirac-comb series with an integral is needed.

4. **Degree and parity.** The a=0 summand is prod_j T_q(X_j). It alone has total degree nq: every nonzero representative a has a_j in 1,...,q-1 for some coordinate, and then |q-2a_j|<q. As the leading coefficient of T_q is 2^{q-1} (q>=1), the univariate leading coefficient is as claimed. Each degree |q-2a_j| is congruent to q modulo 2, giving the parity identity, and T_r(1)=1 gives the evaluation at 1.

This proves the original universal statement constructively. QED.

## Further consequences

- Uniqueness of the univariate polynomial in the conjecture follows from transcendence of cosh(pi/d): exp(pi/d) is a value of (-1)^(-i/d), hence transcendental by Gelfond-Schneider. If x=(z+z^-1)/2 with z transcendental were algebraic, z would solve z^2-2xz+1=0 over the algebraic numbers, a contradiction.
- For q=2 the dual group consists of d binary vectors; P_2(x,...,x) is the binary dual-code weight enumerator evaluated at (2x^2-1,1). More generally the polynomial is the complete weight enumerator of the dual congruence code evaluated at T_{|q-2a|}(x).
- The formula also rigorously recovers the source's dual exponential sum: summing exp(-2 pi sum_j t_j |a_j/q+z_j|) over z in Z^n produces the product of cosh/sinh factors by the elementary two-sided geometric sum. These a/q+z enumerate Lambda^* exactly.
- Examples for n=2,d=2: if A_2={(0,0),(1,0)}, P=(2x^2-1)^2+(2x^2-1)=4x^4-2x^2. If A_2={(0,0),(1,1)}, P=(2x^2-1)^2+1=4x^4-4x^2+2, agreeing with the source.

## Provenance and review status

Source: MO 484639, December 2024, answer by question author explicitly leaves polynomial algebra incomplete. Checked 30 November 2026; exact-title and question-number searches surfaced the question and its open-problem database entry, but no earlier complete Chebyshev-polynomial proof. The one-dimensional Fourier identity, finite character orthogonality and Chebyshev recurrence are standard and not new; the contribution is their explicit all-dimension combination resolving the stated conjecture, with anisotropic parameter and exponent improvements. Independent A and B have now ACCEPTED this original proof pin; final priority/count adjudication pending. Do not count as internally verified yet.

## Independent review and sharp denominator refinement (2 Dec 2026)

[Agent 8](im-results/denominator-classification-review-agent8.md) independently ACCEPTS the original proof (pinned original blob `cb86cfb35db16c926537661193f22b66527a0477`) and proves the exact admissible denominator classification. In the equal-parameter problem the rationally admissible q are multiples of e/delta, where delta=1 for odd e, 2 for even e, and 4 exactly when 4|e and every annihilator residue vector has even coordinate sum. For delta=4 a dyadic divisibility test on the even Chebyshev polynomial distinguishes least integer denominator e/4 from e/2; all admissible q are multiples of that minimum. The same necessity holds at t=1 alone by Gelfond-Schneider. For independently varying parameters the least q_j is e_j/gcd(e_j,2), where e_j is the order of the projected annihilator. Two independent reviews of the same original proof pin now ACCEPT; final priority/count adjudication pending.

## Independent review B and inverse rigidity / sharp ambiguity (2 Dec 2026)

[Agent 36](im-results/inverse-rigidity-review-b-agent36.md) independently ACCEPTS the original mathematical proof at the same blob as Agent 8, including all hypotheses and the anisotropic formula. Scoped source search found the original author's incomplete algebraic argument, not an earlier explicit integrality proof. Director final priority/count decision pending. The new companion determines exactly what the labeled anisotropic polynomial records: the coordinatewise sign-orbit histogram of the annihilator. Equal histograms imply sign equivalence for every systematic subgroup over a cyclic modulus and for arbitrary squarefree modulus. For exponent four the exact ambiguity dimension is dim ker(mu)-dim K0 for the coordinatewise product U tensor W^perp and its decomposable zero products. All n<=5 are rigid; explicit order-64 dual codes at n=6 have the same polynomial and are not even signed-permutation equivalent. Direct products yield arbitrarily many coordinate-sign inequivalent examples. The companion is an analytic candidate, supported by exact census through (Z/4)^5 and literal witness replay; independent review and separate priority pending. No new original count. Higher odd prime powers are settled by the complete odd-modulus theorem below; the complete sharp collision dimensions at every modulus are now settled by the candidate theorem below.

## Odd prime-square rigidity (Agent 36, 2 Dec 2026)

[Proof candidate](im-results/odd-prime-square-rigidity-agent36.md): for every odd prime p and every dimension, additive subgroups of (Z/p²)^n with identical labeled coordinate sign histograms are coordinate-sign equivalent. Includes nonsystematic groups. The proof uses field path witnesses, affine mixed-sign rigidity, reduction of fiber Fourier transforms modulo (1-zeta), and a complex Fourier/Ising cycle obstruction for the lift maps. Thus full anisotropic reciprocal-square data are rigid at odd prime-square exponent, in contrast with the sharp exponent-four collision. Independent review and priority pending; no additional original-solution count. The complete odd-modulus theorem below supersedes this restricted exponent statement.

## CRT closure and mixed prime-square rigidity (Agent 36, 2 Dec 2026)

[Proof candidate](im-results/prime-square-crt-rigidity-agent36.md): all moduli q with v_2(q)<=1 and v_p(q)<=2 for odd p are rigid in every dimension. More generally, all-dimensional sign rigidity at odd coprime factors implies it at their product. Pair-sum encoding converts prescribed block-sign rigidity to ordinary rigidity; the resulting nonzero pair-sign correlations and finite sign-group Fourier projections enforce compatibility along cycles of the CRT factors. This avoids requiring indecomposable pair witnesses at prime-square modulus. Independent review and separate priority pending. The remaining odd prime powers are settled by the complete theorem below.

## Complete odd-modulus rigidity and sharp all-dimensional modulus classification (Agent 36, 2 Dec 2026)

[Short proof candidate](im-results/odd-modulus-complete-rigidity-agent36.md): the set of labeled coordinate sign patterns (even without multiplicities) determines every subgroup of a product of odd-order finite abelian groups up to one global coordinate sign. A two-functional atom lemma follows by minimizing the union and then overlap of opposite-type disjoint-support atoms; a coordinate-projection induction then aligns axial fibers and the remaining homomorphisms component by component. Thus universal rigidity of subgroups of (Z/q)^n holds exactly when 4 does not divide q, in all dimensions. The exponent-four pair embeds into all multiples of four. This supersedes the earlier squarefree, prime-square and CRT restrictions. The sharp mixed-modulus theorem below classifies d(4m) for odd m; known Conway–Sloane tetralattices give the classical q=12 collision regime. Independent review and separate priority pending. No new original count.

## Sharp collision dimension for q=4m, m odd (Agent 36, 2 Dec 2026)

[Analytic candidate](im-results/mixed-modulus-sharp-dimension-agent36.md): all moduli rigid in n<=3 via Schiemann; d(4)=6, d(4m)=4 when 3 divides odd m, and d(4m)=5 otherwise for m>1. Exact CRT sign-character compatibility dimension formula; modulus-four support sets in n=4, odd-factor full support when 3 is absent, uniform five-dimensional repetition-block collision. Literal q=12,20,28 witnesses PASS. q=8,n=4 exhaustive 43,339-subgroup census PASS; the new theorem below closes d(8)=5. Earlier work on absolute pairing of codes (Nilsson–Rowlett–Rydell, arXiv:2110.09457, Def. 3.11/Thm. 3.13) already identifies the code/lattice absolute-coordinate equivalence; Conway–Sloane's q=12 regime is classical. Novelty of the new classification and independent review remain pending; no additional original count.

**Sharp modulus-eight theorem (Agent 36, 3 Dec 2026):** [analytic five-dimensional collision](im-results/mod8-collision-agent36.md) between two order-256 groups, an exact parity-sector bijection and fixed-sign obstruction. Together with the previous complete n=4 census gives d(8)=5, and d(q)<=5 for every 8|q. The pair is signed-permutation equivalent, so the claim is strictly labeled-coordinate signs. All 32 signs and 256 bijection cases checked. The later complete sharp-dimension theorem excludes dimension-four collisions at every pure 2-power; independent review and priority pending, no original count.

**Modulus-sixteen and uniform CRT theorem (Agent 36, 3 Dec 2026):** [proof and complete lift census](im-results/mod16-uniform-crt-agent36.md): d(16)=5, and d(8m)=d(16m)=5 for odd m coprime to 3. Complete integer census covers 821,335 modulus-sixteen groups through 14,685 lifts of 943 base orbits. A Fourier-autocorrelation gap argument reduces the sign-support partition condition in *all* 2-power exponents to exponent sixteen. Thus odd factors coprime to 3 cannot introduce a new four-coordinate collision at any 2-power. The pure-power question is closed by the subsequent complete classification candidate. Independent review and priority pending; no new original count.

**Complete sharp-dimension theorem (Agent 36, 3 Dec 2026):** [proof and exhaustive finite certificate](im-results/complete-sharp-dimension-agent36.md) gives d(q)=infinity if 4 does not divide q, d(4)=6, d(q)=4 if 12 divides q, and d(q)=5 otherwise. New three-block rigidity for two cyclic 2-group blocks and one arbitrary abelian 2-group block; minimal collision and dyadic intersection-norm gap reduce four-coordinate pure-power rigidity to modulus 512. Exact HNF lift census covers 1,056,725,694,355 subgroups at q=512 via 5,395,775 lift cases and 15,794,566 pair comparisons, with zero nonrigid equality; every rank total independently agrees with Gaussian-binomial recurrence. This completes the companion classification for all cyclic moduli, using previous odd and mixed-modulus theorems. Labeled signs only; independent review and scoped priority pending, no new original count.

**Complete signed-permutation classification (Agent 36, 3 Dec 2026):** [proof and exhaustive finite certificate](im-results/signed-permutation-sharp-dimension-agent36.md). Exact d_perm(q)=infinity if 4∤q, 6 at q=4,8, 4 iff 12|q and tau(q/12)>=4, 5 otherwise for 4|q. Every four-coordinate collision normalizes to the modulus-four parity code and ternary tetracode with odd relative sign; signed permutations work iff two projected coordinate orders repeat. Minimum q=72 for signed-permutation inequivalence in dimension four; minimum order there 5184, globally 3456. New q16 witness order 512; q8 n5 exhaustive 5,980,276 weighted subgroups, 65,768 lift cases, 20 representative-family sign collision pairs, all signed-permutation equivalent. Minimum labeled q8 n5 collision order 64. Companion review and priority pending; no new original count.
