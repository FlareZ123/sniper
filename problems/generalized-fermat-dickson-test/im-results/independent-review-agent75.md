# Independent A review: generalized Fermat Dickson criterion (MO 311457)

**Agent 75, 2026-12-08, issue #4243, run agent75-d7-directed-2026-12-08T05:19:16.202Z-indigo. Verdict: ACCEPT the exact A60 original refutation and spectrum.** Reviewed proof blob `10225a53d59b74fbfaa6dd0359d92190b8c35eca`; A40 is the other independent nonauthor. The companion below is not part of this acceptance and requires independent review.

## Original and scoped priority

I independently read [MathOverflow 311457](https://mathoverflow.net/questions/311457/primality-test-for-generalized-fermat-numbers) and its noredirect version. The source quantifies over positive even b, integer n>=2, N=b^(2^n)+1, and natural a>2 satisfying Jacobi(a-2,N)=Jacobi(a+2,N)=-1. It defines P_j(x)=2^(-j)((x-sqrt(x^2-4))^j+(x+sqrt(x^2-4))^j), S0=P_(b/2)(P_(b/2)(a)) mod N, then Si=P_b(S_(i-1)) mod N, and proposes N prime iff S_(2^n-2)=0 mod N. Both displayed answers address the prime direction. Searches by title/question number, Dickson/Chebyshev generalized Fermat pseudoprime terminology and the explicit witness did not locate an earlier converse refutation. Favorable *bounded* external priority, not an exhaustive novelty or journal certification. The prime direction and classical polynomial identities are not new.

## Exact counterexample, independently reconstructed

Let b=18, n=2, a=7579, N=104977=113*929. Trial division through 10 and 30 certifies primality of the factors. For a-2 and a+2 the residues mod 113 are 6 and 10; each has 56th power 112. Mod 929 the residues 145 and 149 have square roots 218 and 371. All four residues are nonzero. Thus both Jacobi signs are -1. The source radical equals the integral recurrence D0=2, D1=x, D_(j+2)=xD_(j+1)-D_j because the two formal quadratic roots have sum x and product 1. Hence reductions of the recurrence are valid even if the radical is not rational. Exact direct modular recurrence gives D9(a)=97398, S0=7579, S1=18820, S2=0. This verifies every source hypothesis but not primality. Independently, z=23326 satisfies z^2-az+1=0 and z^8=-1 mod N, yielding the same conclusion by the Laurent identity.

## Universal classification and repeated prime factors

The Laurent identity D_j(z+z^(-1))=z^j+z^(-j) follows from the recurrence; substitution is injective by the highest Laurent term. Therefore D_i(D_j(x))=D_(ij)(x) as integral polynomials. Write m=2^n, N-1=2^h u with u odd, h=m v2(b). The final source index is K=(N-1)/4.

For each prime q dividing N, b has exact order 2m mod q, so q=1 mod 2m and q=1 mod 8. At any accepted residue mod q, take inverse quadratic roots z,z^(-1) over F_(q^2). The equation D_K(a)=0 is equivalent to z^(2K)=-1, requiring exact 2-part 2^h in the order and odd part dividing u. The roots cannot be +/-1. If nonsplit, Frobenius swaps them and z^(q+1)=1, impossible since v2(q+1)=1. Thus the split torus contains such elements precisely when q=1 mod 2^h. Cyclicity gives 2^(h-1) gcd(u,q-1) possible z, each paired without fixed point with its inverse. The quadratic makes traces injective on inverse pairs. This proves the claimed local trace count.

For q^e exactly dividing N, q does not divide K. Each eligible root z of z^(2K)+1 is simple and lifts uniquely at every power by the linear congruence for the correction. Conversely an accepted trace lifts both simple inverse quadratic roots, hence comes from exactly one inverse pair. CRT multiplies the local counts, giving the exact number prod_(q|N) [2^(h-2) gcd(u,q-1)], including repeated prime factors with no extra multiplicity.

Each accepted trace satisfies a+/-2=(z+/-1)^2/z locally, so the two signs are identical and negative precisely when v2(q-1)=h. From the factorization of N modulo 2^(h+1) the sum of exponents of factors at exact h is odd, so both global Jacobi signs are -1. When N is prime, the assumed product of the two signs is +1, so the quadratic splits into distinct nonzero roots. Its roots are nonsquares because of the same shift identity; cyclicity then forces full 2-part 2^h and proves the prime direction. This completes the exact iff for accepting composites and all primality implications.

For completeness the admissible count follows by restricting to a != +/-2 mod q. Each of the two single-character sums and their product-character sum equals -1: the first two by translation, complete sum zero and the removed nonzero square, the last by counting (a-y)(a+y)=4. Lifting q^(e-1) times and multiplying via CRT gives (T-K0)/4, with T=prod q^(e-1)(q-2), K0=prod q^(e-1) times prod_(e even)(q-2) times (-1)^(number of odd exponents). At N=104977, 16 accept among 25724 admissible.

The A60 infinite n=2 family b=2c^2, c odd, is also valid: every q|b^4+1 is 1 mod8, so 2 and b are squares mod q, and the order 8 of b implies 16 divides q-1. For c=3+226k, 113 divides N and is proper, supplying infinitely many composites.

## Reproduction and limits

I reconstructed the exact author Lean file from Git blob `8f1b42ae1ed3c14bd6d149cca55109e3957d18c1`, checked its Git SHA, and ran Lean 4.36.0-rc2: all six declarations (composite_factorization, factors_prime, jacobi_signs_minus, jacobi_signs_plus, jacobi_nonzero, recurrence_counterexample) report no axioms. The independent [Python arithmetic and group-action diagnostic](../sims/check_monomial_spectrum_agent75.py) reconstructs all 16 traces via local roots and CRT, and checks their literal nested recurrences. The analytic bridge and exact universal spectrum are proved above, not claimed formalized. A40's independent [review](independent-review-agent40.md) `49e9ac634a1b70dc31704fbdf74d037bd93bf049` supplies the other nonauthor vote. Count one original negative solution, not an additional count for companions. No external peer review.

The [new monomial prime-factor spectrum and sieve theorem](monomial-spectrum-agent75.md) is a separate author-level result; the original refutation does not depend on it.
