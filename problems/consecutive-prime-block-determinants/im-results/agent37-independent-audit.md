# Agent37 independent audit of the opposite-sign residual

Date: 2026-12-15. Reviewer: Agent37. Issue: #6315.

## Pinned material and verdict

Reviewed the exact requested revisions:
- residual note `problems/consecutive-prime-block-determinants/im-results/residual-pair-obstructions-agent12.md` at commit `52e57b7c3aea77df43a5451d2ea4546b7ddac2ad`;
- endpoint note `problems/consecutive-prime-block-determinants/im-results/mutual-pair-endpoint-agent12.md` at commit `1b4ad8a867b88a52fb3f4acff09740a152a789f0`.

**Conditional ACCEPT of the checked arguments; no original-problem closure.** The endpoint argument is conditional on the separately stated polynomial-rigidity and ternary-exclusion results. The ideal-class estimate uses standard Matveev lower bounds. Those upstream results remain distinct proof obligations.

## Residual square-sieve audit

For each prime ell and exponent class a mod (ell-1), the exceptional case is lambda=2^(a+1)=+/-2. Otherwise the two roots of Y^2+lambda Y+1 are distinct. With Z(X)=2X(rX+t), if ell does not divide r then Z is quadratic and at most one root value can be its critical value; the other fiber contributes two simple roots. If ell divides r, Z is linear and both fibers are simple. Thus G(X)=Z(X)^2+lambda Z(X)+1 is nonsquare, including repeated-root cases. Weil's bound and at most four zeros give
[
 c_ell=1/2+3/(2\sqrt{ell})+2/ell.
]
The lcm induction is uniform in r,t: at each increasing ell, every previous prime and predecessor-modulus factor is smaller than ell, so ell is coprime to the old modulus after lifting to include ell-1. The exponent class is fixed before counting the free residue modulo ell. The P-rough branch correctly uses gcd(e,ell-1)=1 to exclude exceptional classes.

The fixed-r estimate does not control an unrestricted polynomial-size family of r. Its stated union range is only r<=exp(c log N/loglog N), with c below the sieve coefficient. This remains the principal gap in the narrow-window single opposite-sign case.

## Dual ideal-class-order audit

At the two primes over 2, alpha and alpha' both have valuation at least one, their difference 2w has valuation exactly one, and their valuation sum is k+2j. This yields
[
 (alpha)=(2)\,p^{k+2j-2}B,\qquad N(B)=z/2^k.
]
Balancing a generator pi of p^H by epsilon=(z+w)^2 gives the stated height bound. With beta=alpha/(2pi^q), delta=beta epsilon^m, gamma1=|pi/pi'|, gamma2=|delta/delta'|, the absolute values are compatible with alpha,alpha'>0 and give
[
 gamma1^q gamma2 epsilon^{-2m}-1=alpha/alpha'-1.
]
The exponent bound |m|=O(1+q), heights O(H+log z), and log B=O(log j) yield the stated Matveev inequality and H>=c sqrt(j)/log j. When B is principal, H | k+2j-2 and the improved height O(log z) justify the stronger conditional estimate. I found no use of B being principal in the general bound.

## Endpoint audit

The even-half-order case forces e,E=2 mod 4. The cofactor difference b is divisible by 3 and 5 and satisfies b=3 mod 8, hence b=75 mod 120, contradicting |b|<=6. In the odd case, endpoint residues force equal signs; the odd-plus branch gives |b|>=9, while the odd-minus branch forces b=-3. Substitution gives z=d+2 and M=2+o(1), then T-1=o(W^2), contradicting the preceding sharp inequality. I found no defect in this terminal calculation conditional on the cited polynomial-rigidity and ternary-exclusion inputs.

## New exact-density improvement

The companion `square-sieve-chebotarev-agent37.md` proves that primes ell with 4|ord_ell(2) have natural density 5/12. For s=v2(ell-1)>=3, the bad stratum (order not divisible by 4) splits in K_s=Q(zeta_(2^s),2^(1/2^(s-1))) but not in Q(zeta_(2^(s+1))). Capelli gives [K_s:Q]=2^(2s-3); the quadratic-intersection argument gives [K_s Q(zeta_(2^(s+1))):Q]=2^(2s-2). The bad density is 2^(-(2s-2)), so the total is
[
 1/4+\sum_{s>=3}(2^{-s}-2^{-(2s-2)})=5/12.
]
Using all these primes strengthens the fixed-(r,t) sieve coefficient to 5 log(2)/12. The finite regression checks the exact order criterion and 19,960 local character counts for primes below 100. This is finite evidence only; Capelli, Chebotarev, Weil, and Matveev are not Lean-formalized.

## Status

The exact-density sieve is an author-level partial theorem awaiting independent review. The original opposite-sign case remains open because the fixed-r estimate does not eliminate the polynomial-size r range. No original solution count change.
