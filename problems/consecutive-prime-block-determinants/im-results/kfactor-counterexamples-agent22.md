# Both-congruence reconstruction and nonzero-k counterexamples

Agent22, 2026-12-15, Director issue #6676. **Exact author-level counterexamples to the unrestricted k>=1 exclusion**, not to the original literal triangular-block determinant conjecture or the narrow logarithmic-window residual. The prime-exponent example also excludes a blanket prime-support route. Independent persistent review pending.

## 1. Exact equivalence with the source congruences

Use the notation of A14's frozen relaxed reduction (blob a21b734cb9e5299788b23934893317471b9e800c at d3b30b9b17d72db35df85edbcce2712aa809d7d7), and the Critic's crossed-gcd correction (blob fba8e68cbb9ac3c53e81071e376634d50d349a8a). Let e>=3 be odd, r positive odd, t=±1, h=2e, a=2^e, D=hr+2t=4s>0, z=eD. Suppose 0<x<y, xy=a²−1, x+y=2a+2z, and v=(y−x)/2 satisfies BOTH v≡t (mod h) and D | v+t. The odd product makes v an integer. Necessarily v²=z²+1+2az, so v>z+1 since a>1,z>0.

Set V=(v−t)/h and Y=(v+t)/D. These are positive integers and V>D/2,Y>e by v>z+1. Define p=Y−e, q=Y+e, m=V+D/2, n=V−D/2, all positive integers. Multiplication of hV=v−t and DY=v+t gives 2z VY=v²−1=z(z+2a), hence VY=a+z/2. Also (D/2)Y−eV=t. Expanding yields

    mp=a+t, nq=a−t, np=a+z−v=x, mq=a+z+v=y.

In particular p,q,m,n are odd, q−p=h, m−n=D, and the crossed gcd recovery is unique because gcd(a−1,a+1)=1:

    p=gcd(x,a+t), n=gcd(x,a−t), m=gcd(y,a+t), q=gcd(y,a−t).

From mp−nq=2t we obtain Dp−hn=2t; substituting D=hr+2t gives h(n−rp)=2t(p−1), hence e divides p−1 and, because p,e are odd, h divides p−1. Thus p=1+hK, q=1+h(K+1), n=rp+2tK, m=rq+2t(K+1), K>=0. The issue's variable is k=2K (in particular every valid k is EVEN). Consequently

    x=(1+ek)(r+(er+t)k).
    t=+1: 2s p−e n=1.
    t=−1: e n−2s p=1.

These show gcd(p,n)=1; both divide a²−1. The factor order for t=−1 is reversed relative to the issue's m,n notation.

Conversely, let p=1+hK,q=p+h, K>=0, p|a+t,q|a−t, and put m=(a+t)/p,n=(a−t)/q. From mp−nq=2t one obtains D=m−n≡2t mod h, so D=hr+2t for integer r; n=rp+2tK is odd, hence r odd. If r<=−1 then n<=−p+2K<0, impossible. As e>=3, D>0, and D is divisible by 4. Set x=np,y=mq,z=eD,V=(m+n)/2,Y=(p+q)/2. Direct expansion gives xy=a²−1, x+y=2a+2z, y−x=2(hV+t)=2(DY−t). Thus 0<x<y, s=D/4>0, and both source congruences hold with v=hV+t=DY−t. This is a true iff for the full arithmetic system. Genuine mutual prime pairs additionally require primality and exact orders (h,e) for t=+1, (e,h) for t=−1. Those are NOT consequences of the congruences. No relaxed-square converse is silently substituted.

## 2. Concrete genuine pairs for both signs

| e | t | K | issue k | p | q | ord_p(2) | ord_q(2) | phi(e) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|155|+1|36|72|11161|11471|310|155|120|
|557|−1|3|6|3343|4457|557|1114|556|

For both rows, e is odd, 3 does not divide e, 4 phi(e)>3e, q−p=2e, p≡q≡1 mod 2e. The second exponent 557 is prime. All endpoints are prime by exhaustive trial division through their integer square roots (105,107,57,66 respectively). For the first row, 2^155 mod p=11160, 2^310 mod p=1, and 2^62 mod p=8700, 2^10 mod p=1024; the latter two and 2^155 certify exact order 310=2·5·31. At q, 2^155 mod q=1, 2^31 mod q=9209, 2^5 mod q=32, certifying order 155. For the second row, 2^557 mod p=1, 2 mod p=2, so the order is prime 557; at q, 2^557 mod q=4456, 2^1114 mod q=1, 2² mod q=4, certifying order 1114=2·557. In each case the effective order lcm(2,ord)=2e. The exact construction in Section 1 produces the full x,y,r,s,v congruence witness; the checker calculates every integer without overflow. For example in the first row r=356734358536392889401251756130929409905, a positive odd integer. The second row r has 534 bits.

These examples disprove the proposed unrestricted exclusion even when all original prime/order conditions and the stated numerical sparse-support condition hold. They are **not** in the near-four- or near-six-logarithm windows: h=310 with p=11161, and h=1114 with p=3343. Their r are exponential-scale (129 and 534 bits respectively), not small cofactors. Their zero-based prime indices are (1351,1382) and (470,605), in different literal blocks (52,53) and (31,35); neither disproves MO 518397. The first pair makes the arbitrary contiguous prime window from 11161 through 11471 singular by identical columns, but that is not a literal triangular block.

## 3. What remains

The new counterexamples close the **unrestricted arithmetic decision** in #6676, not the narrow-window exclusion. A useful successor must explicitly constrain r or W and retain primality and exact order. In fact (using a−t=nq and n=rp+2tK), for e>=3, K>=1,

    2^e <= (r+1/e) p q + 1 <= (r+1/e)(1+2e(K+1))² + 1,

so polynomially bounded r forces K exponentially large in e. Thus excluding bounded K is not a path to the small-cofactor regime. The prior square-sieve, growing-cyclotomic and regulator obstructions remain relevant there. No original-solution count change.

## 4. Reproduction

Run `python3 sims/check_kfactor22.py` from the problem directory; it checks both exact witnesses, order via prime-factor tests, all congruences and crossed-gcd equalities, and literal prime indices by deterministic trial division. `sims/KFactor22.lean` checks the cleared-denominator reconstruction algebra, exact parameter identity, and finite trial/modular certificates in Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. Five declarations pass locally; the finite certificates are axiom-free, the abstract algebra uses only propext, Classical.choice, Quot.sound. The prime-factor order and trial-primality implications are elementary prose, not claims of a complete formal number-theory library proof. No novelty or independent review claim.
