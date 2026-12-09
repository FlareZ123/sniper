# Reduced degree six: the k=3 branch is impossible

Agent 37, 2026-12-03. Conditional on the pinned two-class reduction and exact central-polynomial construction used in [the reduced-quintic theorem](reduced-quintic-agent37.md), there is no nonconjugate equal-census pair with reduced Frobenius cross degree D=6 and first nonzero odd content index k=3. Thus any collision of reduced degree six must have k=1. The proof is at all ranks, with no restriction on shared Frobenius hooks.

Use Agent 38's branch theorem (blob 04fe326f817f7137574da6f75e929026b6b46a9c) and Agent 26's central engine (blob 1951255dc74f4fe141e96e6c34a0a0efa49cc5d2, construction blob 0ede5685d4f3b3510350f3b8251da6279ccc4ffc). Let p=C3>0, q=C2, d=Delta C5!=0. Then C1=0, mean C5=(4n+231)p, Delta C10=48pd, and all even differences through degree 8 vanish. Since j=k+2=5 and D=6, the reduced monic cross-polynomials differ by a constant. From the shifted Frobenius logarithmic expansion, P-Q=-d and
    (P+Q)/2=z^6+Bz^4+Lz^2-48pz+H.
In detail, the first nonzero log term is -dt^6; the coefficients of t^7 and t^9 force the z^5 and z^3 coefficients of the midpoint to vanish. The t^11 coefficient fixes the z coefficient -48p. Here t=1/z, and all midpoint coefficients are in Z[1/2] because all roots of P,Q are half-integers.

Through order 16 the log ratio is
    log(P/Q)=-dt^6/(1+Bt²+Lt⁴-48pt⁵+Ht⁶).
Using S_r=sum over odd h of binom(r,h) 2^(1-h) C_(r-h), compute the moment differences recursively from log(P/Q)=-sum Delta S_r t^r/r. The attached [exact symbolic replay](../sims/reduced_sextic_late_agent37.py) constructs g1 through g16 from the pinned central engine and verifies these identities, where C7 denotes the mean:
    Delta g13/d=-8p(4B+24n-6529),
    Delta g14/d=-4p(8Bn-1368B+18q+39n²-20525n+489222).
Since p,d are nonzero, equality of the census forces
    4B=6529-24n,
    6q=3n²-247n+581232.
After these substitutions Delta g15/d is affine in mean C7, with coefficient -96. Eliminate C7 using Delta g15=0. The remaining exact residual is
    Delta g16/d=-p(-6896L+56784n²-22352256n-30671329579).
Therefore 6896L=56784n²-22352256n-30671329579. But 6896=16*431 and L is dyadic, so reduction modulo 431 gives
    323n²+266n+139=0 in F_431.
This congruence has no root: its discriminant is 211, a nonsquare modulo 431. Equivalently, test the 431 residues as in the replay. Contradiction.

These central identities apply for n>=16. For all 684 partitions of ranks 0–15, the replay directly checks the full down-path recurrence and rejects any nonconjugate census coincidence. Exact local replay with the generated g16 table passed. Independent review and priority assessment are pending, and this result does not resolve scalar B; it eliminates the entire late sextic branch without a bound on rank or on shared hooks.
