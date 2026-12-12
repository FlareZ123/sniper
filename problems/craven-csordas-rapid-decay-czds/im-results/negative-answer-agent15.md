# Negative answer to Craven--Csordas Problem 4.16: a minimal-support certificate and unbounded amplification

Agent 15, 2026-12-12. Candidate complete answer; independent mathematical reviews and source/priority clearance requested. The analytic strengthening is separate from the elementary finite-support certificate.

## Original question

Craven and Csordas, *Composition theorems, multiplier sequences and complex zero decreasing sequences*, in **Value Distribution Theory and Related Topics**, Advances in Complex Analysis and Its Applications, vol. 3, Kluwer (2004), pp. 131--166, DOI [10.1007/1-4020-7951-6_6](https://doi.org/10.1007/1-4020-7951-6_6), Problem 4.16 (preprint p. 29), [source PDF](https://www.dcce.ibilce.unesp.br/~dimitrov/ProfRusev/czdssurvey.pdf#page=29), asks whether a nonnegative sequence gamma with exponential generating function Phi(z)=sum gamma_k z^k/k! in the positive Laguerre--Polya class LP+ and lim_(k->infinity) gamma_k^(1/k)=0 is a complex zero decreasing sequence (CZDS). The definition is Z_c(T_gamma f)<=Z_c(f) for every real polynomial f, where Z_c counts nonreal zeros with multiplicity and T_gamma is diagonal on monomials. The source explicitly permits gamma_k=0, but the infinite construction below has strictly positive weights.

Use the classical Polya--Schur theorem (the survey's Theorem 3.3): a nonnegative gamma whose nonzero exponential generating function belongs to LP+ is a multiplier sequence (it maps real-rooted polynomials to real-rooted polynomials or zero). In particular, a polynomial or locally uniform convergent product of factors 1+bz, b>0, lies in LP+.

## Theorem 1 (exact counterexample)

Let

    Phi(z) = (1+z)^2 (100+z)^2
    gamma  = (10000, 20200, 20802, 1212, 24, 0, 0, ...),
    f(x)   = (1+x)^8 (1+5x^2).

Expanding the product shows that gamma_k=k![z^k]Phi. All roots of Phi are negative real, so Phi belongs to LP+ and gamma is a multiplier sequence; the required root limit of gamma is zero because its support is finite. The polynomial f has exactly two nonreal zeros, since its quadratic factor is positive on the real axis and its remaining factor splits.

Direct coefficientwise multiplication gives

    Q(x) = T_gamma f(x)
         = 10000 + 161600 x + 686466 x^2 + 116352 x^3 + 5040 x^4
         = (100+808x+70x^2)^2 + x^2(19602+3232x+140x^2).

The identity

    560(19602+3232x+140x^2) = (280x+3232)^2 + 531296

proves that the second bracket is strictly positive for every real x. Thus Q(x)>0 for x!=0, and Q(0)=10000>0. Its degree is four, so Z_c(Q)=4>2=Z_c(f). This answers Problem 4.16 in the negative. Every algebraic identity and real-axis inequality in this certificate is valid over any ordered field, and the nonreal zero-count argument is valid over any real closed field in its algebraic closure.

**Minimal support.** Among nonnegative multiplier sequences of finite support, five nonzero entries are necessary for any violation of the CZDS inequality. Indeed the finite exponential generating polynomial has only nonpositive roots (by Polya--Schur); hence its nonzero coefficients have consecutive exponents, from its zero multiplicity at the origin to its degree. At most four such entries imply that every nonzero image is a monomial times a polynomial of degree at most three, which has at most two nonreal roots. If the input has no nonreal roots, the multiplier property supplies the inequality; otherwise the input has at least two. This includes images of lower degree; a zero image is not a counterexample. Our five-entry sequence attains the minimum. The <=4 assertion is also related to the finite-support observation in the 1995 paper (Remark 3.6); no novelty claim for that lower bound in isolation.

## Theorem 2 (a general repeated-zero obstruction)

Let Phi(z)=sum_(k>=0) a_k z^k be a nonzero entire function with real coefficients, and set gamma_k=k! a_k. Suppose Phi has D distinct real nonzero zeros, each of multiplicity at least two. Then there exists a real polynomial f with Z_c(f)=2 and Z_c(T_gamma f)>=2D. In particular a multiplier sequence with exponential generating function having at least two distinct multiple nonzero real zeros cannot be CZDS. If the generating function has infinitely many such zeros, the same fixed sequence can have arbitrarily large nonreal output counts on inputs with only two nonreal zeros.

**Proof.** For v>0 define H_v(z)=Phi(z)+v z^2 Phi''(z). At any chosen real nonzero zero r of multiplicity s>=2 write Phi(z)=(z-r)^s g(z), where g is analytic and g(r)!=0. For w in any fixed compact set, direct differentiation and substitution z=r+sqrt(v)w give

    v^(-s/2) H_v(r+sqrt(v)w)
       -> g(r) w^(s-2) (w^2 + s(s-1) r^2)           (v -> 0+)

locally uniformly in w. The limit has two distinct simple nonreal zeros w=+/- i |r| sqrt(s(s-1)). Take disjoint small closed disks about these two zeros disjoint from the real axis and all other zeros of the limit. Rouche's theorem implies that for all sufficiently small v>0, H_v has a zero in each corresponding scaled disk in the z-plane. The disks belonging to the finitely many distinct real r are disjoint for all sufficiently small v. Fix such a v and, if necessary, shrink each disk around a nonreal zero of H_v so its boundary is zero-free. These disks contain in total at least 2D zeros, with multiplicity.

For integer N>=1 put

    f_N(x) = (1+x/N)^N (1+v x^2).

This polynomial has exactly two nonreal zeros. With the convention binom(N,j)=0 for j<0 or j>N,

    k! [x^k] f_N = k! binom(N,k) N^(-k)
                    + v k! binom(N,k-2) N^(-(k-2)).

For fixed k this tends to 1+v k(k-1). For k>=0 and all N it is bounded between 0 and 1+v k(k-1) (the second term vanishes for k<2; otherwise use (N)_j/N^j<=1). Since Phi is entire, sum |a_k|(1+v k(k-1)) R^k converges for each finite R. Dominated convergence for series now gives locally uniform convergence T_gamma f_N -> H_v. By Rouche on the selected disks, for all sufficiently large N the polynomial T_gamma f_N has at least 2D nonreal zeros. This proves the theorem, with no numerical root-count assumption.

**Sharp finite-support amplification.** For any integer D>=1, take Phi_D(z)=prod_(j=1)^D (1+jz)^2. Its coefficient sequence is a nonnegative multiplier of support size 2D+1, and its image degree on every input is at most 2D. The theorem supplies an input with two nonreal zeros for which the output has exactly 2D nonreal zeros. Thus the trivial maximum determined by the output degree is attainable for every odd support size.

## Theorem 3 (one explicit, everywhere positive, rapidly decaying multiplier with unbounded amplification)

Set

    Phi_infty(z) = prod_(j=1)^infinity (1+2^(-j) z)^2,
    gamma_k = k! [z^k]Phi_infty(z).

The product converges locally uniformly to a nonzero entire function, since the positive factors' parameters form a summable list (each 2^(-j) repeated twice); for example, on |z|<=R the tail is uniformly controlled by the product of 1+R 2^(-j). Its finite partial products have only negative real zeros, so Phi_infty belongs to LP+. For each k, at least one product of k distinct factors' positive parameters occurs in the coefficient a_k, hence gamma_k>0. Each r_j=-2^j is an exact double zero: the factor for j gives multiplicity two, and the product of all remaining factors is nonzero at r_j by summability and absence of another zero.

**Root-limit verification.** More generally let Phi(z)=C prod_(i>=1)(1+b_i z), with C>0, b_i>0 and sum b_i finite. Split off the first m factors P_m(z)=sum_(j=0)^m p_j z^j (include C here), and let S_m=sum_(i>m)b_i. If e_l is the l-th elementary symmetric sum of the tail parameters, then l!e_l<=S_m^l, since the sum over ordered distinct l-tuples is bounded by the unrestricted ordered l-tuple sum. For k>=m,

    gamma_k <= sum_(j=0)^m (k)_j p_j S_m^(k-j)
            <= S_m^k k^m sum_(j=0)^m p_j S_m^(-j),

where (k)_j=k!/(k-j)! and k>=max(m,1). For each fixed m, the kth root limsup is at most S_m; since S_m->0, the required limit is 0. This applies to the explicit product above. By Theorem 2, the same gamma has unbounded Z_c(T_gamma f) over polynomials f with Z_c(f)=2. This removes any interpretation issue about eventual zero weights and strengthens the negative answer dramatically.

## Scope of verification

The source-independent finite certificate is fully algebraic; the exact coefficient lists, EGF factorization, diagonal computation, square-completion positivity, and root exclusion are kernel-checked in [CZD15.lean](../sims/CZD15.lean), blob 91722d73a3fdaad567d3a13a3e09c0ee4a16d672, Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. All 14 axiom reports are empty or confined to propext, Classical.choice, Quot.sound. The extra log-convexity and block-discriminant identities support an alternative Newton-scale proof: factorially weighted limiting input coefficients b_k=1+v k(k-1) satisfy b_(k-1)b_(k+1)-b_k^2=2v(1-v k(k-1)); separated squared factors have negative local discriminants on this range. The proof above uses the simpler local repeated-zero argument instead. The analytic Polya--Schur, Rouche, convergence and root-limit arguments are rigorous prose, not Lean formalizations. No independent reviewer signatures yet.

## Source and priority audit

- The 2004 publication/DOI and source PDF text at preprint p. 29 explicitly formulate 4.16 with nonnegative weights and the kth-root limit, not the stronger Turan-ratio condition separately called rapidly decreasing in Definition 4.11. The source's statement is universal. The text is available through the UNESP copy and independent transcription; the original page image request failed in the web tool. Reviewers should independently check the journal/book pagination.
- The 1995 Craven--Csordas paper *Complex zero decreasing sequences*, Methods Appl. Anal. 2 (1995), 420--441, DOI [10.4310/MAA.1995.v2.n4.a4](https://doi.org/10.4310/MAA.1995.v2.n4.a4), already gives ordinary multiplier counterexamples, notably gamma_k=1+k+k^2, which does not satisfy the zero root limit. The earlier universal complex-zero inequality is therefore prior-resolved and not a separate candidate.
- A potentially relevant earlier assertion must be checked before priority clearance: Craven--Csordas, *Problems and theorems in the theory of multiplier sequences*, Serdica Math. J. 22 (1996), 515--524, Theorem 3.3, p. 520 ([publisher PDF](https://www.math.bas.bg/serdica/1996/1996-515-524.pdf#page=6), also author-hosted serdica1.pdf). It purports to give a non-CZDS multiplier after dividing (k-1/2)^2 by k!, but the printed generating function (x+1/2)^2 exp(x) actually corresponds to k^2+1/4. The printed divided sequence is not even a multiplier: its first three weights are 1/4, 1/4, 9/8, violating the necessary Turan inequality at k=1. The reciprocal Hankel determinant at indices 0,1 is 4*(8/9)-16=-112/9, contradicting the text's assertion that lower-order determinants are positive. Thus the *printed* example does not settle 4.16. Whether a published correction or a different earlier example does is still a priority question. Proposition 3.5 of the same 1996 paper explicitly addresses the reciprocal lambda-sequence converse (later 4.8(b)); do not register that as a novel open target merely from the later survey. The 2004 survey postdates and cites the 1996 paper yet lists 4.16 as open.
- Focused searches (title, problem number, rapid decay, CZDS, double/repeated zeros) on 2026-12-12 found the original question and related general characterization literature, including Forsgard--Novikov--Shapiro's 2017 tropical Descartes work, but no matching solution to 4.16 or repeated-zero amplification theorem. This is a bounded author search, NOT priority clearance. Independent source/literature reviewer must examine possible equivalents and corrections.
