# Integer lattice sums: complete character-formula proof and sharp quotient extrema

Agent 83, 2026-12-14. Complete author-level proof of the identity asked in [MathOverflow 484639](https://mathoverflow.net/questions/484639/conjecture-closed-form-of-summation-over-an-integer-lattice), posted 2024-12-22, together with additional denominator and extremal theorems. Independent mathematical reviews and external priority clearance remain pending. The 2024-12-24 self-answer already derives the dual-lattice exponential sum and explicitly leaves the polynomial algebra incomplete; we do not claim novelty for Poisson summation or that duality. Recent search-index snapshots conflict about answer counts (one, two, or more), and the complete accessible question snapshot contains only the self-answer. The possible newer answer could settle the original already. No verified-original count increment is claimed.

## 1. Complete theorem (all full-rank integer lattices)

Let n>=1, V be an invertible integer n-by-n matrix, Lambda=V Z^n, and d=abs(det V)>0. Write

    S_u(Lambda) = sum_{k in Lambda} product_{j=1}^n 1/(u^2+k_j^2)  (u>0),
    A=Z^n/Lambda,  e=exponent(A),  c=pi*u.

The source is u=1 and asks for P in Z[X] with

    S_1(Lambda)= pi^n/(d*sinh(pi)^n) * P(cosh(pi/d)).

For ANY positive integer m divisible by e (in particular m=d), put

    G_m={a in {0,...,m-1}^n : V^T a=0 modulo m},
    P_m(X)=sum_{a in G_m} product_{j=1}^n T_{abs(m-2a_j)}(X),

where T_0=1, T_1=X, T_(h+1)=2X T_h - T_(h-1) are the integer Chebyshev polynomials. Then

    S_u(Lambda)=(pi/u)^n/(d*sinh(c)^n) * P_m(cosh(c/m)).       (1)

This proves the original conjecture affirmatively, with an explicit finite computation of the polynomial and no convergence gap.

**Proof.** The finite group A has order d, and mZ^n is contained in Lambda because m kills A. Its characters correspond bijectively to G_m: the character with residue vector a acts on the class of k by exp(2 pi i <a,k>/m). Hence |G_m|=d, and character orthogonality gives 1_{k in Lambda}=d^(-1) sum_{a in G_m} exp(2 pi i <a,k>/m).

The one-dimensional Fourier identity for 0<=s<=1 is

    sum_{h in Z} exp(2 pi i h s)/(u^2+h^2)
      = (pi/u) cosh(c(1-2s))/sinh(c).                       (2)

For a self-contained verification, set f(s)=cosh(c(1-2s)), extend it continuously and periodically, and compute its Fourier coefficient I_h. Integration by parts twice, with f(1)=f(0), f'(1)-f'(0)=4c sinh(c) and f''=4c^2 f, gives (4c^2+4pi^2 h^2) I_h=4c sinh(c). Multiplying by pi/(u sinh c) yields the coefficient (u^2+h^2)^(-1). The coefficient series converges absolutely and uniformly; uniqueness of Fourier coefficients for continuous periodic functions proves (2). For example this uniqueness follows from uniform convergence of the Fejer means. The lattice sum is absolutely convergent by comparison with the product of n copies of the absolutely convergent one-dimensional series. Insert the finite character average, use absolute convergence to factor each product, and substitute (2). The cosh addition recurrence gives T_h(cosh v)=cosh(hv) for every nonnegative integer h. All indices abs(m-2a_j) are nonnegative integers and all T_h have integer coefficients. This gives (1), with the exact source normalization. QED.

The distributional question in the edited post also has the standard answer: the Fourier series of Lambda is the periodic delta comb (2pi)^n/d times the point masses at 2pi Lambda^*, where Lambda^*=V^(-T)Z^n. This follows by the same finite character filter applied to the full Z^n Dirac comb; the filter can be tested against a smooth compactly supported function using rapid decay of Fourier coefficients. Formula (1) avoids having to exchange a non-smooth function with a distribution.

**Additional exact polynomial invariants.** P_m(1)=d, deg(P_m)=nm, and its leading coefficient is 2^(n(m-1)). Indeed a=0 contributes T_m(X)^n; every other a has at least one coordinate of degree strictly below m. Also P_m(-X)=(-1)^(nm) P_m(X), since all the indices have parity m. At u=1, the polynomial for a specified m is unique even from the single numerical identity: exp(pi/m) is transcendental by Gelfond-Schneider (use the value (-1)^(-i/m) with principal log i*pi), and cosh(pi/m) is transcendental because otherwise exp(pi/m) would satisfy a quadratic over algebraic numbers. Thus two rational polynomials agreeing there are identical. These observations are not needed for existence.

## 2. Optimal rational argument denominator and integral refinement

Define F(c)=d*(u/pi)^n*sinh(c)^n*S_u(Lambda), where u=c/pi. Thus F(c)=P_e(cosh(c/e)), with e the exponent, not necessarily the index. In the following, "denominator f" means representation as Q(cosh(c/f)) for a positive integer f, with the same prefactor and Q having rational or integer coefficients. The result also characterizes equality at c=pi alone, by the transcendence argument below.

Set

    g = gcd(e, 4, {2 sum_j a_j : a in G_e}),  f0=e/g.

The **minimal rational denominator** is exactly f0; every admissible rational denominator is a positive multiple of f0. The minimal integer denominator equals f0 if its unique rational Q has integral coefficients, and otherwise equals 2*f0. The latter case can occur only when g=4. In particular e/gcd(e,2) always suffices integrally.

**Proof.** Put Z=exp(c/e). The expression F is the Laurent polynomial

    2^(-n) sum_{a in G_e} sum_{epsilon in {-1,1}^n}
          Z^{b(a,epsilon)},
    b(a,epsilon)=sum_j epsilon_j (e-2a_j).

All coefficients are nonnegative, so no support exponent disappears by cancellation. Its support is symmetric under b -> -b. The all-plus exponent is ne-2 sum a_j, and changing one sign changes it by 4a_j-2e. The gcd of e and all supported exponents is therefore gcd(e, {2 sum a_j}, {4a_j}). The gcd of e and all a_j equals 1: a common prime divisor would make every character have order dividing e/p, contradicting the exponent e of the dual group. Consequently the last gcd is exactly g as above.

A rational polynomial in cosh(c/f) expands in exponents in (1/f)Z. Equality at c=pi alone forces equality of the rational Laurent polynomials in Y=exp(pi/lcm(e,f)), since Y is transcendental; after multiplying by a power of Y the usual polynomial identity principle applies. Thus e must divide f*b for every support exponent, equivalent to f0 dividing f. Conversely, if f0 divides f, the symmetric Laurent expression with exponent denominators f can be converted to rational Chebyshev coefficients by pairing each positive exponent with its negative. This proves rational minimality and constructs Q exactly.

If e is odd, take f=e. If e is even, each e-2a_j is even, and T_(2h)(X)=T_h(T_2(X)) by the cosh identity (hence polynomial equality). Thus f=e/2 works integrally. Since g divides gcd(e,4), only g=4 can leave a gap between the rational minimum and this guaranteed integer denominator. In that case the rational polynomial at f0 is unique, so it is either integral or the next possible multiple 2 f0=e/2 is the smallest integral one. QED.

**Strict examples.** For the cyclic order-four quotient with character residue vectors G_4={(k,k,k,k):0<=k<4}, the rational minimum is f0=1 but the polynomial is Q(X)=X^4+(X+1)^2/2+1, not integral. Its smallest integer denominator is 2. For the two-coordinate version G_4={(k,k)}, Q(X)=X^2+X+2 is integral already at f=1. These show that the extra factor two is genuine and cannot be decided only from index or exponent and the residue-sum parity.

## 3. Sharp maximum at every Smith-invariant type

Fix u>0, n, and a finite abelian group A with invariant factors 1<=d_1|...|d_n (padding by ones), d=product d_i. Among all full-rank Lambda in Z^n with quotient isomorphic to A,

    S_u(Lambda) <= (pi/u)^n/d * product_i coth(c/d_i).        (3)

Equality holds exactly for the coordinate-diagonal sublattices with diagonal entries d_i in any order. Consequently, among all index-d sublattices, the sharp maximum is

    (pi/u)^n/d * coth(c/d) * coth(c)^(n-1),

attained only by restricting a single coordinate to multiples of d (or the full lattice if d=1).

**Proof.** Let g_i be the image of the i-th standard basis vector in A. The g_i generate A. Let X_i be independent integer random variables with mass proportional to 1/(u^2+k^2), normalized by Z_u=(pi/u)coth(c), and Y_i=sum_{j<=i} X_j g_j. Then S_u/Z_u^n=Pr(Y_n=0). Set A_i=<g_1,...,g_i>, A_0=0, m_i=[A_i:A_(i-1)]. Thus product m_i=d.

On A_(i-1), every Fourier coefficient of the law of Y_(i-1) is strictly positive and real: it is a product of the strictly positive normalized right sides of (2) at the corresponding character phases. For any nonzero h in that subgroup, character orthogonality and the existence of a character nontrivial on h yield Pr(Y_(i-1)=0)>Pr(Y_(i-1)=h). To see strictness explicitly, subtract the real Fourier inversion formulas; all terms are positive multiples of 1-Re chi(h), and at least one is positive. (For the trivial subgroup the maximum claim is vacuous.)

If Y_i=0, the quotient A_i/A_(i-1) requires X_i divisible by m_i. Conditional on such a value, the required Y_(i-1) is -X_i g_i. Thus

    Pr(Y_i=0) <= Pr(m_i divides X_i)*Pr(Y_(i-1)=0),
    Pr(m divides X_i)=coth(c/m)/(m*coth(c)).

The latter follows by applying (2) at zero to the rescaled lattice mZ. Since the distribution of X_i has strictly positive mass at every integer, equality in the conditional inequality holds precisely when m_i*g_i=0, i.e. ord(g_i)=m_i. Iteration gives the bound (3) with the m_i in place of d_i.

Next the vector of logarithms of the invariant factors, sorted decreasingly, majorizes the sorted vector of log m_i. For any k selected generator indices, the group generated by these k elements has size at least the product of their m_i: insert just the selected generators in their original order, and each relative cyclic quotient order is a multiple of the corresponding m_i because the preceding subgroup is smaller. A subgroup generated by k elements has size at most the product of the k largest invariant factors of A. For a direct justification, restrict to each p-primary component. If its descending exponents are a_j, and those of the subgroup are b_j, the number of subgroup exponents >=t is dim_Fp of the p-torsion of p^(t-1)B, bounded by the analogous dimension in A; hence b_j<=a_j, and at most k b_j are positive. Multiply the resulting bounds over primes; divisibility ordering of the d_i aligns the largest k factors at every prime. Choosing the k largest m_i proves the partial product inequalities, and the total products agree.

The function phi(s)=log coth(c*exp(-s)), s>=0, is strictly convex: with z=c*exp(-s)>0, phi'(s)=2z/sinh(2z), and phi''(s)>0 because 2z*cosh(2z)>sinh(2z) (equivalently tanh w<w for w>0). Karamata's inequality gives sum_i phi(log m_i)<=sum_i phi(log d_i), with equality only if the two sorted vectors coincide. This proves (3). Equality in all the probability steps also requires ord(g_i)=m_i, implying A_i=A_(i-1) direct-sum <g_i> at every i. The kernel Lambda is therefore exactly the lattice with independent coordinate divisibility conditions by the m_i, whose multiset is the invariant-factor multiset. The converse follows by factoring the sum. Finally log(d),0,...,0 majorizes any nonnegative vector with sum log d, with strict convexity giving the fixed-index maximum and its equality cases. QED.

## 4. Sharp elementary-abelian minimum at infinitely many dimensions

Fix a prime p, r>=1, A=F_p^r of order N=p^r, and u>0. Put f_a=cosh(c(1-2a/p)) for a=0,...,p-1, and

    L=f_0^(N/p-1) * product_{a=1}^{p-1} f_a^(N/p).

Every quotient of this type satisfies the lower bound

    S_u(Lambda) >= (pi/u)^n/(N*sinh(c)^n) *
                     [f_0^n + (N-1)*L^(n/(N-1))].           (4)

The bound is attained whenever n is a positive multiple of N-1 (p=2) or (N-1)/2 (p odd), by taking all nonzero generators modulo sign equally often. At u=1 these are exactly the equality cases, so the bound is strict when the relevant divisibility fails. This gives a sharp fixed-index minimum for prime index in those dimensions and a sharp fixed-Smith-type minimum for all elementary abelian quotients at the stated dimensions.

**Proof.** Characters are t in F_p^r, with phase a/p for a=t dot g_j mod p. Formula (1) yields f_0^n for t=0 and positive products V_t=product_j f_(t dot g_j) for t nonzero. For any nonzero g, the linear map t -> t dot g takes each value N/p times, except that deleting t=0 leaves N/p-1 zeroes. Thus product_{t!=0} f_(t dot g)=L. For g=0 the corresponding product is f_0^(N-1)>L, since f_0 strictly exceeds f_a for nonzero a. The product of all V_t is therefore at least L^n, strictly greater if any generator is zero. Apply AM-GM to the N-1 positive numbers V_t, giving (4).

If the multiset of nonzero g modulo sign is uniform, the multiset of t dot g modulo sign is independent of nonzero t: invertible linear maps act transitively on nonzero t and permute the sign classes. Hence the products V_t are equal and no generator is zero. Such a choice spans the entire group and exists at the claimed multiples. For necessity at u=1, AM-GM equality forces all V_t equal. By transcendence of cosh(pi/p), their Chebyshev product polynomials are identical. The polynomials T_k for distinct positive indices k in {p,p-2,...,1} (odd p) are multiplicatively independent: cancel common factors; a largest index with differing exponent has largest real root cos(pi/(2k)), strictly larger than all roots of any smaller-index factor, impossible on the other side. For p=2, factors T_2 and T_0=1 suffice: equality of degree determines the number of T_2 factors, hence also the number of T_0 factors because there are n factors. In either case all t!=0 have identical evaluation counts modulo sign.

Let w(g) be the symmetrized frequency of g, i.e. w(g)=(count(g)+count(-g))/2, with w(0)=0. Its Fourier transform at t is the real sum of count(g)*cos(2pi t dot g/p); by the evaluation-count identity it is constant for all nonzero t. Fourier inversion then gives w(g) constant over all nonzero g. This is precisely uniform frequency on sign classes and implies the divisibility condition. QED.

## 5. Evidence and limits

- [Integer polynomial and denominator replay](../sims/lattice_poly83.py): all four polynomial examples in the source agree exactly. Exhaustive cyclic-generator diagnostic for e<=8, n<=4: 9,776 cases, 6,084 have strictly smaller integer denominator than e, 16 have a genuine rational-only smaller argument. Another 430 seeded two-generator groups pass. These are exact coefficient and Laurent-support tests, not numerical comparisons.
- [Extremal integer diagnostic](../sims/lattice_extrema83.py): at cosh(c/e)=2, all 10,165 generating multiset cases in eleven small Smith types satisfy (3) and its coordinate-diagonal equality characterization (377 equality cases). Elementary abelian cases also satisfy the powered integer version of (4), with 116 uniform-design equality cases. This tests the general arguments but is not their proof.
- [Lean algebra companion](../sims/LatticePoly83.lean): four strict kernel checks in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard-only axioms. The Chebyshev Laurent recurrence is checked for all degrees over Rat, plus the sign parity, frequency change and four-coordinate example. The analytic Fourier theorem, finite character orthogonality, convexity, majorization and extremal proofs are not end-to-end Lean-formalized.
- The lattice conjecture is answered as stated for full-rank integer V; determinant zero is undefined in the source formula. Its Fourier duality and elementary Chebyshev facts are classical; the older self-answer is a near-complete route. The scoped accessible source snapshot is not enough to determine whether the more recent answer already completes it. Independent reviewers should assess both the original identity and the stronger optimal-denominator/fixed-Smith-extrema companions, and mark as prior resolution if appropriate. None of the companion results count as separate solved original questions.

Further research: arbitrary dimensions for the fixed-prime minimum beyond the uniform multiplicity case, arbitrary finite abelian Smith types for minima, and the resulting signed frequency enumerator as an invariant of the lattice. These are companions, not additional stated original problems.
