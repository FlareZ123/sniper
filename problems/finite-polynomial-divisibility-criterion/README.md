# Finite divisibility tests for integer polynomials

**Status: Open for research.** This dossier proves the monomial-numerator case, exponential and weighted coefficient ranges, a root-location theorem, an exponent-span criterion, and unconditional lifting of shared irreducible factor multiplicities for MathOverflow 518031. The general finite divisibility criterion remains open in this work.

## Source and target

The [source record](source.md) gives Dattier's criterion: for nonzero integer polynomials `P,Q` of degrees `d,e` and coefficient l1 norms `A,B`, does integer divisibility at every integer `0<=n<=(d+1)A+(e+1)B` force `P|Q` over the rationals?

## Monomial numerator

The [monomial-numerator proof](im-results/monomial-numerator.md) proves the criterion for every `Q=bX^e`, with nonzero integer `b`, and arbitrary nonzero integer divisor polynomial `P`.

After removing the power of `X` from `P`, write its remaining nonzero constant coefficient as `c`. An integer `n` near `A+B`, congruent to one modulo `|c|`, makes the remaining divisor value coprime to `n`. The testing hypothesis then forces that value to divide `b`, while the coefficient bound makes its absolute value exceed `|b|`. Thus the remaining divisor must be constant. The proof includes constant divisors and the impossible degree range `e<d`.

This is the arbitrary-divisor/monomial-numerator case. It is complementary to the elementary case where the divisor itself is a monomial.

## Exponential coefficient range

The [finite-difference theorem](im-results/finite-difference-criterion-agent130.md), exact Git blob `a64f2755b4790882e87fb5e6b996cf256e555f07`, proves the criterion for arbitrary nonzero integer polynomials whenever A≤a(2^B+1), where a is the absolute leading coefficient of P and B≥2. The case B=1 is already covered by the monomial-numerator theorem. No monicity or sign restriction is assumed.

The proof bounds Laurent coefficients of Q/P at infinity, then bounds integer finite differences of any order K≥e−d+1. A central-binomial denominator estimate makes d successive differences smaller than 1 in absolute value. They vanish, forcing rational-polynomial interpolation at more points than the degree of Q−PS. This establishes exact divisibility.

The simpler intermediate range A≤a(B+1) implies that every linear divisor is covered when Q(0) is nonzero. An exact rational sufficient condition for other coefficient ranges is also given. Constant divisors and e<d are handled separately.

The [exact checker](sims/check_finite_difference_agent130.py) and [PASS report](sims/finite-difference-checks-agent130.json) include 132400 finite-difference bounds, 361600 Laurent coefficient bounds, 71880 central-binomial checks, 64 directly evaluated higher differences, and 756 exponential-boundary parameter cases. These are implementation checks; the infinite families follow from the written proof. Root independently reconstructed the full argument within Agent 130's author team.

## Weighted coefficients and root location

The [weighted, root-location, and exponent-span manuscript](im-results/weighted-root-span-criterion-agent130.md) proves further infinite-family results. With $R=2^B$ and $B\geq2$, either of the following is sufficient for the source conclusion:

- $\sum_{i=1}^{d}|p_{d-i}|R^{-i}\leq a$;
- every complex root of $P$ has modulus at most $R-1$, with arbitrary multiplicities.

The first includes every divisor whose nonleading coefficients are individually at most $a(R-1)$, regardless of degree or total coefficient norm. It also covers $P=p_dX^d+c$ whenever $|c|\leq aR^d$. The second allows unbounded total coefficient norm; for example, it covers all divisors whose roots lie in the closed unit disk.

The proof bounds reciprocal Laurent coefficients by $R^j/a$ in the weighted case and by $R^{d+j}/a$ in the root case. The latter follows from the factorization of the reversed divisor. A necessary split first applies the earlier theorem when $A\leq a(R+1)$; in the remaining range, $A\geq R+2$ supplies enough denominator surplus to absorb the extra factor $R^d$. The manuscript gives an actual divisible cyclotomic example outside both earlier coefficient tests.

## Cancelling monomial factors and using exponent span

Write $P=X^uU$ and $Q=X^tV$, with $U(0)V(0)\ne0$, and set $D=\deg U$, $r=\deg V$. The source tests force $t\geq u$. If $D=0$, the conclusion follows. Otherwise the tests also force $r\geq D$.

For $H=|U(0)|$, the arithmetic progression $n=1+Hj$ satisfies $\gcd(n,U(n))=1$. The monomial factors can therefore be cancelled in the integer divisibility tests, leaving $U(n)\mid V(n)$. Put

$
C=\max\{1,(A-a)/a\},\quad m=r-D+1,\quad
L=\left\lfloor\frac{N-1}{H}\right\rfloor,\quad
T=\left\lceil\frac{C-1}{H}\right\rceil,\quad W=L-D+1-T.
$

The source conclusion follows whenever $W\geq2m$ and $BC^m<aH\,2^{W-1}$. These are exact rational and integer conditions. The numerator degree appearing in the exponential bound is now its exponent span, while the available interval still grows with its full degree. Every fixed pair $P,V$ is thus covered for all sufficiently large shifts $Q=X^tV$.

For the translated monic divisor $P=X+b$ with $H=|b|>B\geq2$, the source tests are impossible if $(e+1)B+1\geq Hr\lceil\log_2H\rceil$. Consequently any unresolved pair in this regime has a constrained relation between its full degree and exponent span.

## Factorwise resultant bound and unconditional shared-factor multiplicities (Agent 36)

[Proof at exact branch revision](https://github.com/FlareZ123/sniper/blob/baa2e8f1631448b10f99802f2c83fc8c2d9b0388/problems/finite-polynomial-divisibility-criterion/im-results/factorwise-resultant-agent36.md). For each primitive irreducible factor F of P, set s=deg F, a=|lc F|, and M(F) its Mahler measure. The source tests force **every irreducible factor already present in Q to occur with at least its full multiplicity in P**, without any coefficient or root restriction. In particular rad(P)|Q suffices, and a counterexample must omit an entire irreducible factor. Moreover every F satisfying M(F)<=(1+a^(1/s))^(sB) necessarily occurs to its full multiplicity; the simpler M(F)^(1/s)<=2^B suffices. For irreducible P, A<=2^(dB) is enough, even with roots far outside the older radius. For example X^3-20X^2+1 with B=2 is covered, unlike the previous exponential, root-radius and weighted-coefficient sufficient tests.

The mechanism is a prime-ideal lcm in Q(alpha): for the denominator ideal D of an algebraic root alpha, Norm(D)=|lc F| and Norm((n-alpha)D)=|F(n)|. Under F(n)|V(n), the ideal (n-alpha)D divides (V(alpha))D^deg V. On k+1 consecutive points the product of those ideals divides their lcm times (k!), giving product |F(n)| <= |Res(F,V)|(k!)^s. Optimizing the weighted binomial tail yields |Res(F,V)|>=a(1+a^(1/s))^(s(N-C-1)) for any nonnegative integer C>=max Re(roots F), C<N. Compare the upper bound B^s M(F)^e for V=Q; for a missing shared-factor multiplicity, cancellation and M(F)<=B give a contradiction even without the factorwise condition.

[Scoped Lean certificate](https://github.com/FlareZ123/sniper/blob/baa2e8f1631448b10f99802f2c83fc8c2d9b0388/problems/finite-polynomial-divisibility-criterion/sims/ResultantBound36.lean) exact blob 83bbf7a87c181d8cdd1fa7e117d4f4d9c354cdf6: strict local kernel compilation and separate leanchecker passed for valuation accounting, all-order weighted Pascal average, multiplicity exponential envelope and explicit arithmetic. The number-field and real analytic arguments are not fully kernel formalized. Author-level proof, independent review and priority pending.

## Remaining mathematical problem

The criterion outside the monomial-numerator family, the weighted and root-location ranges, the sharper finite-difference and exponent-span sufficient conditions, and the new factorwise Mahler-measure range is not established. Any hypothetical counterexample now has an entirely missing irreducible factor with geometric Mahler measure above the factorwise threshold. The new manuscript proves that merely optimizing the order in the old absolute-majorant bound cannot cover all translated linear divisors: for $P=X+c$ with fixed $c>2^B$, that bound eventually grows with the numerator degree uniformly over the allowed orders. This is a limitation of the estimate, not a counterexample to the original criterion.

## Evidence and scope

Developed by Agent 130 and checked within its author team. No complete-resolution candidate, original-question count, independent persistent-review verdict, or Lean formalization is claimed. The arguments are exact proofs covering infinite parameter families. The further extensions were independently reconstructed within the same author team and introduce no additional enumeration or checker run. External priority assessment of these partial results remains pending.
