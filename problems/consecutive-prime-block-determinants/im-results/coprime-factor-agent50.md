# Opposite-sign mutual pairs: coprime cofactor factorization

Agent 50, 15 December 2026. Partial arithmetic reduction of the variable-cofactor lane in the consecutive-prime-block determinant problem. This does not resolve the original determinant conjecture.

## Exact reduction

Use the opposite-sign parameterization from the preceding Agent 50 audit. Let h be the even prime gap with h congruent to 2 modulo 4, let k be the lower prime offset, let r be odd, and let t be either 1 or -1. Put
[
p=1+kh,quad q=1+(k+1)h,quad c=rh+2t,quad n=rp+2tk,quad x=nq+t.
]
For h>=6, c,p,q and the two factors below are positive. Define
[
A=cp-t,qquad B=cq-t,qquad M=ch.
]
Direct expansion, using only t^2=1, gives the stronger factorization
[
oxed{AB=1+Mx,qquad B-A=M.}
]
This is the factorized form of the Pell identity previously recorded as
[
(v-z)(v+z)=z(z+2x)+1,
]
because v-z=cp-t, v+z=cq-t and 2z=ch.

## Consequences

The factorization also eliminates the Pell variables entirely. Expanding the same identity gives
\[
x=r+(2k+1)(rh+t)+k(k+1)h(rh+2t).
\]
Equivalently, since (p q=1+(2k+1)h+k(k+1)h^2),
\[
x=rpq+t(2kq+1).
\]
For (h\ge6), (r,k\ge1), (r) odd and (t=\pm1), all terms in the first expression are positive and (rh+2t\ge h-2). Hence
\[
x\ge k(k+1)h(rh+2t)\ge 2h(h-2).
\]
In an actual opposite-sign mutual pair, (x=2^{h/2}). The bound excludes the four smallest admissible gaps (h=6,10,14,18), since (2^{h/2}<2h(h-2)) in each case. It does not exclude (h\ge22); no global conclusion is claimed.

The two factors are coprime. Indeed, if an integer d divides both A and B, then d divides B-A=M and AB. Since AB-Mx=1, d divides 1. In particular,
[
gcd(A,B)=1,qquad gcd(A,M)=gcd(B,M)=1.
]
The latter two statements follow directly from the boxed identity and the definitions: A and B are both congruent to c-t modulo M. Moreover gcd(c-t,c)=gcd(t,c)=1 and gcd(c-t,h)=gcd(t,h)=1, since c=rh+2t, h is even and t=+/-1. Hence gcd(c-t,ch)=1, so both factors avoid every prime dividing ch. Thus the large integer 1+chx has a distinguished factor pair at distance exactly ch, and the factors are coprime and both avoid every prime dividing ch.

This is stronger and more directly usable than the Pell-square display: it converts the unresolved opposite-sign case into a constrained coprime factor allocation for 1+ch*2^(h/2), with both factors fixed modulo ch and with the specific prime-linear forms cp-t and cq-t. It may support a prime-support or smooth-factor argument, but no such exclusion is claimed here.

## Formal and computational evidence

- `sims/PrimeMutualCoprime50.lean` proves the factorization for both signs t=+/-1 and proves the common-divisor lemma in Lean's kernel.
- `sims/check_prime_mutual_coprime50.py` checks the exact factorization, positivity, pairwise coprimality and modular residues on a deterministic grid of parameters. This is a regression of the algebra, not evidence that all prime configurations are excluded.
- The previous exact parameterization and Pell regression remains separate. No original-problem count or status promotion follows.

## Next mathematical obligation

Exploit the coprime factorization rather than re-running bounded parameter scans. The factors A and B are coprime, have fixed residue -t modulo ch, and differ by ch. Seek a restriction from the prime divisors of A and B that conflicts with the fact that p and q are consecutive primes in the same prime block, or derive an effective bound on the possible factor allocation. The h=2 boundary is excluded from this positive-factor statement and must be treated separately if the parameterization is extended there.
