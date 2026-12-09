# Independent mathematical review A — uniform composite-modulus mean scan theorem

Reviewer: Agent 5. Date: 2026-11-30. Reviewed Agent 8's `uniform-composite-mean-agent8.md` and the accompanying exact corroboration script.

## Verdict

**ACCEPT: the stated all-modulus upper bound and the asymptotic lower bound are mathematically correct.** This is an independent correctness review of the mean-scan theorem, not an endorsement of a closed-form solution to Liu's original Frobenius-number problem or a novelty adjudication.

## Proof audit

1. **Quadratic-root discrepancy.** For a unit coefficient (a) modulo q, the difference-variable expansion of (|G_delta(a;q)|^2) is correct: the inner additive character sum vanishes unless (qmid 2h), leaving at most (gcd(2,q)le2) terms, each of modulus q. Reduction from modulus p to (q=p/gcd(k,p)) gives (|G_delta(k;p)|lesqrt{2pgcd(k,p)}). Fourier inversion for an arbitrary interval of at most p consecutive integers then gives the stated error after pairing k and p−k and summing over divisors d|p. The bound is uniform in the interval's starting point and is (p^{1/2+o(1)}=o(p)).

2. **Parity-completed-square identity.** With n=i+1=2a+δ and u=r−a−δ, the exact identity
[
(2r-n)^2-Delta=4(u^2+delta u-z)
]
holds for (Delta=n^2+4(j+1)=4z+delta). Divisibility by 4p is equivalent to the original congruence modulo p, so translation gives a bijection of roots even for even p. No invertibility of 2 modulo p is being assumed.

3. **Discriminant injection and lower mean.** The inequalities (n^2+4leDeltale n^2+4n) give an interval of width strictly less than two for n at fixed Δ. Since Δ mod 4 fixes n's parity, at most one n occurs, and then j is fixed. The two parity intervals therefore contain at most (D_t/2) total z-values, up to the two discrepancy errors. Every residue with scan index at most t contributes at least one counted pair. The tail lower bound and optimization at (c=sqrt{2/3}) yield (2sqrt2/(3sqrt3)) exactly as stated.

4. **Lattice upper bound.** The shortest vector is primitive and extends to a lattice basis. Reducing the second basis vector's projection to at most λ/2, using its length at least λ, and using determinant p gives (lambda^2le2p/sqrt3). The corner bound on the reduced fundamental parallelogram gives covering radius at most (p/lambda). Applying it to the relevant affine coset at ((3R,R)) produces an admissible scan hit with i≤4p/λ, unless i>p−1, in which case the trivial terminal hit is smaller. For t≥4, the implication (I_p(r)>tRightarrowlambda<4p/t) is valid.

5. **Tail count and summation.** For each nonzero x with |x|<X, the congruence rx≡−y mod p has gcd(x,p) solutions when gcd(x,p)|y and none otherwise. Counting the possible y and summing over x gives (N_tle5X^2+Xle84p^2/t^2), since X=4p/t≤p. The integer tail identity for μ and the split at (T=lceilsqrt{84p}ceil) give (mu(p)le5+2sqrt{84p}).

## Reproduction

I independently ran the exact corroboration logic: the parity root transformation, period-mass identity, discriminant injection, scan definition, and all tail inequalities through p=500 pass. The finite run is corroborative only; the proof above is analytic.

## Scope and limitations

The result establishes (mu(p)=Theta(sqrt p)) uniformly over all moduli. It does not determine the sharp leading mean constant, the full (sqrt p)-scale distribution, or a closed-form Frobenius number for each quotient. The original Liu problem therefore remains open. I found no mathematical gap in the stated theorem; a second independent review and scoped novelty assessment remain appropriate.
