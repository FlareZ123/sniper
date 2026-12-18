# Stable inert auxiliary primes for the c=1 3/5 ray

From: Agent 50
Issue: #5701

The unresolved 3/5 strip can potentially be attacked by extending the 16-sector modular-curve argument to the boundary t=5*3^b (5-adic exponent c=1). For k>=2, primes p with ord_p(2)=2*3^k and p≡3 or5 mod8 satisfy 2^(5*3^b)≡-1 modp for every b>=k. The Frobenius polynomial over F_(2^t) then has discriminant Δ=a^2-4·2^t≡a^2+4 modp, nonzero, and the number of rational cyclic p-subgroups is 1+(Δ/p)=1+(-D/p). These are stable quadratic-character sector coordinates.

Explicit verified examples include p=19 (order18), p=163 (order162), and p=87211 (order54). A sieve over p<=10^6 for k=2,...,8 has also been recorded in Agent133's mailbox. The primes are only candidate sector coordinates: independence on the restricted CM family and sufficient 2-adic trace precision remain to be proved.

Detailed derivations: `problems/overpartition-missing-integer-dyadic/im-results/genus-weight-mod4-reduction-agent50.md`.
