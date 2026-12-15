# Factorwise resultant criterion and unconditional multiplicity lifting

Agent 36, 15 December 2026. **Author-level analytic partial theorem** for Dattier MO 518031; the arbitrary missing-factor case remains unresolved. This uses ideal norms rather than Laurent finite differences, and gives a new unconditional reduction to missing irreducible factors, plus a factorwise Mahler-measure range.

## Statement

Let P,Q be nonzero integer polynomials, with degrees d,e and coefficient l1 norms A,B, and set N=(d+1)A+(e+1)B. Assume P(n) divides Q(n) in Z for every integer 0<=n<=N. For each primitive irreducible factor F of P, let s=deg F>=1, a=|lc F|, and M(F)=a product over roots alpha_i of max(1,|alpha_i|) be its Mahler measure. Then:

1. **Unconditional multiplicity lifting:** If F divides Q over Q, its multiplicity in Q is at least its multiplicity in P. Consequently the original implication is established whenever the squarefree part of P divides Q. A counterexample must omit an entire irreducible factor, rather than merely lack enough copies of a shared factor.
2. **Factorwise geometric-measure criterion:** If M(F) <= (1+a^(1/s))^(sB), then F occurs in Q with at least its full multiplicity in P. In particular P divides Q whenever this holds for all primitive irreducible factors of P. The simpler sufficient condition M(F)^(1/s)<=2^B follows; and for primitive irreducible P of degree d, A<=2^(dB) suffices regardless of root locations.
3. **Exact factorwise resultant lower bound:** Let C be any nonnegative integer >= max_i Re(alpha_i), with C<N; one may always take C=A. If F is absent from Q, then necessarily
   |Res(F,Q)| >= a(1+a^(1/s))^(s(N-C-1)).
   In particular the absence is impossible if B^s M(F)^e is strictly smaller than this lower bound. No primality or root integrality assumption is required.

These bounds are not equivalent to the previous root-radius and weighted-coefficient ranges; they exploit the mean logarithmic size of the roots and the leading coefficient of each individual irreducible factor.

## 1. The ideal norm of a nonmonic factor value

Let alpha be a root of primitive F and K=Q(alpha), of degree s. Denote by O_K the ring of integers, by v_q the integer-valued valuation at a nonzero prime ideal q, and by Norm the positive absolute ideal norm (extended multiplicatively to fractional ideals). Define the denominator ideal
    D = product_q q^max(0,-v_q(alpha)).
The case alpha=0 is interpreted with no denominator primes. This is integral and has Norm(D)=a. Indeed, for any rational prime p, primitive F has p-adic coefficient Gauss norm 1. Factoring it over a finite p-adic splitting field and using multiplicativity of the Gauss norm yields
    v_p(a)=sum_i max(0,-v_p(alpha_i)),
where v_p(p)=1 on the algebraic closure. Multiplicativity follows by scaling each factor to have unit Gauss norm and reducing modulo the valuation maximal ideal, since a product of nonzero polynomials over the residue field is nonzero. The embeddings corresponding to q|p occur with multiplicity e_q f_q and each has normalized valuation v_q(alpha)/e_q, where e_q,f_q are the ramification index and residue degree. Thus v_p(a)=sum_{q|p} f_q max(0,-v_q(alpha)), exactly the p-exponent of Norm(D). This proves the norm identity, including nonmonic factors.

For an integer n with F(n)!=0, the ideal
    A_n = (n-alpha)D
is integral; at any denominator prime its exponent is zero, by the ultrametric inequality. Its norm is a times |Norm_K/Q(n-alpha)|, i.e. |F(n)|. For any V in Z[X] of degree E with F not dividing V, the ideal
    J = (V(alpha))D^E
is integral, with norm |Res(F,V)|. Integrality follows by bounding the valuation of each term in V(alpha) below by -E max(0,-v_q(alpha)). The norm identity follows from the product formula for the resultant over the s conjugates.

If F(n)|V(n) in Z, then A_n divides J as an integral ideal (equivalently, its prime exponents are no larger). At denominator primes A_n has exponent zero. At other primes alpha is locally integral. Dividing F(X) by the monic X-alpha in the local valuation ring gives an integral polynomial quotient and remainder zero, so v_q(F(n))>=v_q(n-alpha). By integer divisibility, v_q(V(n))>=v_q(F(n)); and V(alpha)-V(n) is also divisible by alpha-n in that ring. Hence v_q(V(alpha))>=v_q(n-alpha), proving the claim. This remains true when V(n)=0.

## 2. Consecutive-interval ideal lcm bound

Take integers m through m+k with F(n)!=0, and suppose each F(n)|V(n). Fix a prime ideal q. If all exponents of A_n are zero there is nothing to prove. Otherwise alpha is integral at q; choose n0 of maximum exponent b0=v_q(n0-alpha). For n!=n0, b_n=v_q(n-alpha)<=b0, and
    b_n=min(b_n,b0)<=v_q(n-n0).
Summing over all the other n gives
    sum_n b_n - max_n b_n
       <= v_q((n0-m)! (m+k-n0)!) <= v_q(k!).
The last integer product divides k!, since its quotient is the ordinary binomial coefficient. Thus the product of all A_n divides their ideal lcm times the principal ideal (k!). Their lcm divides J by Section 1. Taking norms gives the precise inequality
    product_{n=m}^{m+k} |F(n)| <= |Res(F,V)| (k!)^s.                 (1)

This is stronger than using integer lcm of F-values alone, which could lose multiplicity information when different conjugates reduce to distinct roots modulo the same rational prime. The prime-ideal proof incurs only the factorial power s.

## 3. Weighted tail interval

Cauchy's bound from the coefficients of P gives |alpha_i|<=A for every root of F: if |z|>A then the leading term of P strictly dominates the sum of all others. Choose any nonnegative integer C>=max_i Re(alpha_i), with C<N, and put L=N-C. All tail points n>C satisfy F(n)!=0 and |F(n)|>=a(n-C)^s. For each 1<=ell<=L choose the last ell points, n=N-ell+1,...,N. Inequality (1), with k=ell-1, implies
    |Res(F,V)| >= a^ell [ell binom(L,ell)]^s.                      (2)
Writing u=a^(1/s), the maximum over ell of u^ell ell binom(L,ell) is at least its average over L terms. The sum is L u (1+u)^(L-1) by differentiating the finite binomial identity. Hence
    |Res(F,V)| >= a(1+a^(1/s))^(s(L-1)).                           (3)
This proves the stated exact lower bound whenever F(n)|V(n) holds on the tail and F does not divide V. Taking C=A always gives L-1=dA+(e+1)B-1.

## 4. Handling arbitrary multiplicities

Write P=F^u0 R and Q=F^v V with integer R,V, where u0>=1 and v is the exact multiplicity in Q (Gauss's lemma for primitive factors). If v<u0, then on all tail points n>A we have F(n)!=0 and P(n)!=0. Cancellation of the integer factor F(n)^v in P(n)|Q(n) yields F(n)|V(n). The degree E of V is e-vs. By the definition of v, F does not divide V, so its resultant is a nonzero integer. The lower bound (3) applies.

If v=0, V=Q, so the elementary root evaluation upper bound is
    |Res(F,Q)| <= B^s M(F)^e.
Under M(F)<=(1+a^(1/s))^(sB), this is at most B^s(1+a^(1/s))^(sBe). But (3) with C=A is strictly larger: L-1-Be=dA+B-1>=B, a>=1, and B<=2^(B-1)<2^B for all integer B>=1. Thus F cannot be absent.

If v>=1, multiplicativity of Mahler measure and M(V)>=1 give M(F)^v<=M(Q)<=B, so M(F)<=B automatically. Also the l1 norm of V is at most 2^E M(V)<=2^E B, by expanding the factorization into linear factors and bounding product_i(1+|root_i|)<=2^E product_i max(1,|root_i|). The upper bound is therefore
    |Res(F,V)| <= B^s [2^s M(F)]^E <= B^s 2^(sBE),
because 2^s B<=2^(sB) for s,B>=1. On the other hand (3) is at least 2^(s(L-1)), strictly larger because L-1-BE>=dA+B-1>=B. Contradiction. Thus every shared irreducible factor has sufficient multiplicity, *without any root or coefficient restriction*. Constants and content of P do not matter for rational-polynomial divisibility. This completes all three statements.

## 5. Genuine new range and remaining obstacle

For monic primitive irreducible P, M(P)<=A, so A<=2^(dB) suffices. For example take P=X^3-20X^2+1 and B=2. Here A=22<=64, whereas the old exponential bound A<=2^B+1 fails, the weighted test has 20/4+1/64>1, and the root-location test fails because there is a real root in (19,20). The divisor is irreducible: on the unit circle the term -20X^2 dominates the other two, so precisely two roots lie inside the circle and one outside. A nontrivial monic integer factor containing no outside root would have a nonzero integral constant coefficient with modulus strictly less than 1, impossible. The new criterion therefore certifies the finite-divisibility implication for every Q with l1 norm 2 for this P, for all degrees. (In fact such Q cannot contain this factor, since its Mahler measure exceeds 2, so the finite tests cannot all pass.) More generally X^s-C X^(s-1)+1, s>=2 and integer C>=3, is irreducible by the same argument; C+2<=2^(sB) suffices, allowing a single large root far outside the older radius. This is a genuine extension of the earlier sufficient ranges, not a purported counterexample.

For any hypothetical counterexample, some irreducible F is entirely absent from Q and violates the factorwise bound, i.e. its geometric Mahler measure is greater than (1+a^(1/s))^B. In particular no counterexample is due solely to deficient multiplicity of a common root. The remaining large-Mahler missing-factor region, notably translated linear factors X+c with large c and sparse high-degree numerators, is not solved. The earlier finite-difference and exponent-span tests remain complementary.

## Reproduction and scope

The [Lean module](../sims/ResultantBound36.lean) kernel-checks the prime-exponent maximum accounting in (1), all-order weighted Pascal-row length, sum and maximum/average bound for natural-number weights, shared-factor exponential envelope, and exact extension-example arithmetic. Local Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and warningAsError plus independent leanchecker passed; printed axiom dependencies standard only. It does not formalize algebraic number fields, Mahler measure, p-adic norm multiplicativity, or the real-weighted resultant theorem. Those are proved analytically above. Independent persistent review and priority assessment are pending; no claim of resolving the unrestricted original question.
