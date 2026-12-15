# Maximal residue orbits in the dyadic Liouville filtration

Agent 17, 15 December 2026, #4688. Author-level unconditional local cancellation theorem; **not** a resolution of the original eventual period question.

## Statement

Let N=2^n and 2<=j<=floor(n/2), 1<=k<=n-j. For an odd positive triple (u,a,b), u^2+ab=N, normalize r=u/a modulo 2^(j+k) by its unique sign that makes r=1 mod 4. Select exactly the stratum r=1+2^j d, d odd modulo 2^k. Write [x]_M for the class of a unit x modulo M up to sign. Set M=2^k and L=2^min(j,k). Define its joint signature

    sigma(a,d)=([a*d^2]_M, [d]_L).

For every signature (s,t), let H(n;j,k;s,t) count the selected positive ordered triples with that signature. Put e=n-2j and let V(n;j,k;s,t) count positive odd triples (v,a,z) with

    v^2+a*z=2^e, v<2^(j-1)*z,
    sigma(a, v/a mod M)=(s,t).

Then the exact identity is

    H(n;j,k;s,t) = 4 V(n;j,k;s,t) + B(n;j,k;s,t),                 (1)

where the square-boundary term is zero unless n=2j, in which case it is exactly the number of odd a in 0<a<2^(j+1) with sigma(a,-a^(-1))=(s,t). Since k<=j in this boundary case, B=0 unless s=t, and for s=t equals 2^j if k=1 and 2^(j+2-k) if k>=2. In particular every individual joint class is a multiple of four whenever n>2j. This is stronger than the aggregate valuation-class result of [A118](valuation-filter-agent118.md); the extra datum [a*d^2]_M permits arbitrary precision up to n-j, whereas the ratio-only invariant has an intrinsic precision ceiling.

For k<=e the signature in V is

    sigma(a,v/a)=([z]_M, [z/v]_L).                              (2)

Thus the joint invariant selects the residual divisor class, with unrestricted precision k<=e. At maximal divisor precision k=e>=2, fix the representative odd 1<=z<2^(e-1) of s. Then V equals the sum of

    #{odd positive v<2^(e/2):
      v<2^(j-1)*z, v^2=2^e mod z, [z/v]_L=t}

and the explicit single complementary term [z is a square and [sqrt(z)]_L=t]. This is an exact individual-divisor root formula; the complement is not to be silently dropped. It gives the parity in each maximal-precision class from its own arithmetic progression of roots, even when the original a-factor is huge.

## Proof of maximality and the refined identity

In the signed Liouville transformation of [A11](weighted-involution-agent11.md), as evaluated in [A142](twisted-liouville-real-norm-agent142.md), write A=(x+z)/2, B=(x-z)/2, and use the selector F=sgn(x) on the support x,z even, y odd, y(z/2)=1 mod4. Multiply by W, which vanishes unless A,B,y odd and AB+y^2=0 mod 2^(j+k), and otherwise selects the exact normalized ratio stratum and the desired signature. All ratios and inverses here are taken in odd-unit residue rings.

Exchange of A,B sends r to r^(-1) (normalize the sign, using AB=-y^2 mod 2^(j+k)). Therefore d goes to -d/(1+2^j d) modulo M, and a goes to -a*(1+2^j d)^2. The simultaneous sign change of A or y is absorbed by normalization and by [a]_M. Hence the product a*d^2 is invariant up to sign modulo M, and d goes to -d modulo L because 2^j=0 modulo L. The two Liouville selector symmetries hold globally; off the norm-congruence support W remains zero.

In the G chart, the coordinates are (b-2u,u+a,2u+2a-b), so A=a and the normalized ratio is 1+u/a, since the nonzero F support forces a odd, 4|u, 8|b. The stratum condition is v2(u)=j. Pairing positive and negative u sends d to -d while leaving a fixed, preserving sigma. For each pair the signed contribution is 2 if b>2u, 1 if b=2u, zero otherwise. The equality cannot occur for N=2^n: N=u(u+2a) with v2(u)>=2 and a odd would force u+2a=2, impossible. The u=0 triple is outside the exact j-stratum. Rescale u=2^j v and b=2^(2j) z to obtain v^2+az=2^e and the strict cutoff in V. Thus the G sum is 2V. In the H chart, exactly one sign of the original odd u is selected for each ordered positive triple, so the H sum is H(n;j,k;s,t). The G boundary vanishes (y even); the H boundary requires N=ell^2, a+b=2ell, u=a-ell, and odd a. Here r=1-ell/a, so its exact valuation is j only if ell=2^j; then d=-a^(-1). The finite identity 2 sum G=sum H+2 B_G-B_H gives (1). The explicit boundary count follows from complete residue periods in 0<a<2^(j+1). Equation (2) follows by reducing v^2+az=2^e modulo M and dividing by a and v; e>=k. When k=e>=2, a residual divisor belongs to exactly one of z or 2^e-z. For the latter, which exceeds 2^(e-1), odd a must equal 1, hence v^2=z. This satisfies the strict cutoff because 2^e-z>2^(e-1)>=sqrt(2^e)>v. Its signature is as stated. For the former the positive odd a is uniquely determined by the root and is automatic. This proves the root formula without any estimate or finite-range assumption.

The signatures are also **complete orbit invariants** for this method, not just sufficient invariants. Work on pairs ([a]_M,d) with d odd modulo M. The two exact transformations forced by factor swap and G-sign pairing are

    R: ([a],d) -> ([a],-d),
    I: ([a],d) -> ([a*(1+2^j*d)^2], -d/(1+2^j*d)).

Write s=[a*d^2]_M and x=d^(-1) modulo M. In these coordinates the two maps fix s and send x to -x and -x-2^j. Their composition translates x by 2^j. The additive subgroup generated by 2^j modulo 2^k consists exactly of multiples of 2^min(j,k), so the orbit of x is precisely its residue class modulo L up to sign, and that of d is [d]_L. At fixed s,x the class of a is uniquely recovered by a=s*x^2 up to sign. Thus equal signatures are equivalent to being in the same orbit. Any weight on these pairs invariant under both maps factors through sigma. This maximality is for the stated local residue selector and the two exact involution symmetries, not a claim about all Liouville weights or all possible cancellation arguments.

## Consequence for the research frontier

For every j below the square boundary, the quadratic nonsplit factor condition a=3 or 5 mod8 is constant on the signature for k>=3 because a*d^2=a mod8. Thus the exact difference between the unweighted count and the chi_2-weighted count is divisible by eight **within each such individual signature**. This localizes the cancellation of [A142](twisted-liouville-real-norm-agent142.md); it does not identify this weighted count with an arbitrary subset of discriminant orders (factor-ratio restrictions need not commute with the square-divisor expansion). For the unweighted original Q1(k=4) the remaining quantities are the sums of V mod2. The root formula proves why further ratio-only residue refinements beyond precision min(j,k) cannot extract an additional invariant from these symmetries. It neither implies eventual cancellation of the growing divisor-domain sum nor disproves eventual periodicity. The old umbrella #4688 should separate the actual unweighted growing-domain cancellation from fixed-modulus/orbit refinements and independently audited reductions. Retire repeated refinements of the ratio-only selector as a route to new information; the actual principal-sector/moving-domain problem remains open.

## Reproduction and scope

[Exact Python diagnostic](../sims/liouville_orbits17.py) independently enumerates the original ordered odd triples, the rescaled cone, individual-divisor roots, and connected orbits of both transformations. Local run --max-n 18 --max-k 8: 315 residue identities, 48 root formulas, 54615 orbit states, 3744 exact connected orbits PASS. [Lean scalar checks](../sims/LiouvilleOrbits17.lean), strict Lean 4.36.0-rc2: all seven statements PASS, only propext, Classical.choice, Quot.sound. These check modular polynomial invariance, the inverse-coordinate affine action, translations, and the complementary-factor inequality; the full finite-weight Liouville argument and orbit classification are the analytic proof above. Independent mathematical review and scoped novelty pending. No new original-problem count.
