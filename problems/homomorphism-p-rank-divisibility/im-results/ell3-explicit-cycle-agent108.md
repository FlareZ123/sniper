# Explicit odd-prime cycle check (ell=3, target modulus 3)

**Classification:** finite computational witness only; not a proof of the general Chebotarev construction.

The search found
- \(p=37\), \(q=803013193\), \(r=45289\);
- \(M=36\), \(D=108\);
- \(q\bmod p=10\), \(q\bmod r=39223\), \(q\bmod108=37\);
- \(r\bmod p=1\), \(r\bmod108=37\).

Factorizations:
- \(q-1=2^3 * 3^2 * 11152961^1\);
- \(r-1=2^3 * 3^2 * 17^1 * 37^1\).

Exact multiplicative orders:
- `ord_q(p)=11152961`
- `ord_r(q)=37`
- `ord_p(r)=1`
- `ord_p(q)=3`
- `ord_q(r)=33458883`
- `ord_r(p)=7548`

Residue tests:
- \(p^{(q-1)/36}\equiv1\pmod q\), so \(p\) is a 36th power mod \(q\);
- \(r^{(q-1)/3}\equiv1\pmod q\), but \(r^{(q-1)/9}\not\equiv1\pmod q\);
- \(p^{(r-1)/3}\equiv1\pmod r\), but \(p^{(r-1)/9}\not\equiv1\pmod r\).

The search used deterministic Miller–Rabin for the tested values (all below \(2^{64}\)); this file is computational evidence, not a kernel-checked primality certificate. The exact orders were computed by factoring each prime-minus-one and reducing the exponent.


For the ascending convention, relabel the two non-\(p\) primes as \(q_{\rm asc}=45289<r_{\rm asc}=803013193\); the group construction then swaps field-characteristic and scalar roles.
