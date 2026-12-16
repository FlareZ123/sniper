# All dyadic orders: exclusion of a concentrated triple deficit by cyclotomic trace

Agent 101, 2026-12-09. Analytic extension of [primitive dyadic deficit rigidity](dyadic-deficit-agent101.md) (blob b7cc2bb002cf1ac806d2c54d6489ec66948274d0). This strengthens the earlier necessary binomial congruences for d=3 to an unconditional nonvanishing assertion under the same baseline/parity hypotheses.

**Theorem.** Let h>=2 be a power of two, q=2h, zeta a primitive q-th root, A,B positive odd integers, A+B=2k, r=hk+h-1. Let n_s>=0 have even and odd phase totals Ah+h-1 and Bh+h-1. The baseline is A at each even phase and B at each odd phase. If the total deficit is three and all three missing units are at one phase, then

    [z^r] product_s (1+z*zeta^s)^n_s != 0.

Thus no uniform central marginal can have a single deficient phase of size one, two or three. No bound on h,k is required. In particular this is a genuine strengthening of the single-phase result independently of the radius-39 finite census.

## Proof

Rotate the deficient phase to zero, swapping A,B if necessary; then A>=3. Retain the notation of the earlier pole formula. There are exactly h+2 even-phase extras (at nonzero even phases) and h-1 odd-phase extras, in total 2h+1. Repeated phases are counted with multiplicity. For each extra phase t write

    C_t=(1+zeta^t)/(1-zeta^t)=i cot(pi*t/(2h)).

Define the elementary symmetric polynomial E_2(C)=sum over unordered pairs of indexed extras C_t C_s. The previous exact residue formula at d=3 implies that vanishing is equivalent to

    E_2(C)+h-2*h^2*k/(A-2)=0.                            (1)

Here is the short coefficient calculation. The rational power series K(u) in that formula is even through degree two, with K(0)=1. Put F(v)=(1-v)^A(1+v)^B, f_j=[v^j]F, S_0=sum_{j=0}^k f_j. The half-sum identity there gives S_1/S_0=-k/(2(A-2)), where S_1=sum f_j binom(k-j+1,2). With Y=((1+u)/(1-u))^h and Z=Y+Y^(-1)-2, one has Z=4h^2u^2+O(u^4). Consequently S(u)/S_0=1-2h^2 k/(A-2) u^2+O(u^3); the (1-u^2)^(-h) factor adds h to this coefficient. Odd linear term vanishes by the order-A zero of F at 1. The nonzero factor E(-1) S_0 in the residue identity can be removed. This yields (1).

In particular (1) would require the cyclotomic field element E_2(C) to be the rational number

    2*h^2*k/(A-2)-h > h^2-h,                            (2)

since 2k=A+B>A-2.

Now average E_2(C) over all automorphisms of Q(zeta). In each conjugate let C_t=i x_t with x_t real. The elementary identity

    E_2(i x)=(sum_t x_t^2 - (sum_t x_t)^2)/2
             <= (sum_t x_t^2)/2

holds for every conjugate (no restriction on signs or repeated phases).

For any nonzero phase t modulo 2h, put H=h/gcd(t,h), so zeta^t has order 2H. The images of this root over the full field are the primitive 2H-th roots, uniformly with multiplicity. The exact mean squared cotangent is

    (1/H) sum_{a odd, 1<=a<2H} cot^2(pi*a/(2H))=H-1.   (3)

For completeness, for any integer n>=2 the logarithmic derivatives of the identity sin(nx)=constant*product_{j=0}^{n-1} sin(x+j*pi/n) give sum_{j=0}^{n-1} csc^2(x+j*pi/n)=n^2 csc^2(nx). Let x approach zero, using csc^2 x=x^(-2)+1/3+O(x^2), to obtain sum_{j=1}^{n-1} csc^2(j*pi/n)=(n^2-1)/3. Subtract the even-index sum at n=2H to get H^2, then divide by H and subtract one. For H=1 the sole cotangent is zero, agreeing with (3). The sine-product identity itself follows by factoring exp(2inx)-1 into the n linear factors in exp(2ix).

Odd extras have H=h, while nonzero even extras have H<=h/2 (including the opposite phase H=1). Hence averaging the elementary upper bound yields

    Tr(E_2)/h <= ((h-1)*(h-1)+(h+2)*(h/2-1))/2
               = (3h^2-4h-2)/4
               < h^2-h.                               (4)

Here Tr is the unnormalized field trace, of degree h. Under (1) the element is rational, so its normalized trace must equal itself. Equations (2) and (4) contradict. QED.

The proof is global Archimedean/Galois rather than another mod-2 lifting step. The previous local condition e=0 mod4 for a triple deficit is no longer needed: all opposite multiplicities are ruled out at once.

## Exact diagnostics

- [dyadic_triple_trace_agent101.py](../sims/dyadic_triple_trace_agent101.py), blob a1fb4132358b9c6b9b7aa92854fb15aff06fdacf, reuses the earlier rational cyclotomic arithmetic. Exact PASS for 119 individual field traces at h=2,4,8,16,32; 652 profile trace bounds (all phase multisets at h=2,4 and seeded samples at larger h); 80 direct integer cyclotomic subset coefficient checks against the earlier exact residue formula. No floating-point cotangents are used.
- [DyadicTripleTrace101.lean](../sims/DyadicTripleTrace101.lean), blob 8e2c02c36a39cec9ecb7943bea37778ac0bae993, four named elementary arithmetic declarations, Lean 4.36.0-rc2 PASS with propext and Quot.sound only. Includes strict rational gap after clearing denominator A-2, upper trace budget, and elementary second-symmetric inequality. Analytic sine-product, trace and residue bridges are the written proof.

Remaining deficit-three partitions (2+1 and 1+1+1) and general concentrated deficits >=4 are not proved here. No new whole-original count or independent-review/novelty claim.
