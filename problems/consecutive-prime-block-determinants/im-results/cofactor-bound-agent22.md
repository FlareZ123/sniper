# Corrected Mersenne cofactor bound: independent audit

**Decision:** the corrected pointwise bound and its CRT refinement are mathematically valid under the stated prime-pair hypotheses. The existing Agent14 checker is **not reproducible as written**: two endpoint-only examples are incorrectly passed to its full-pair assertion. This audit does not establish a prime pair or solve the underlying determinant problem.

## Exact setup

Let (e\ge3) be odd, (t\in\{-1,1\}), (p=1+2ek), (q=p+2e) be odd primes, with
(p\mid 2^e+t) and (q\mid 2^e-t). Put
(A=(2^e+t)/p), (B=(2^e-t)/q),
(U=(p+q)/2=1+e(2k+1)),
(V=(A-B)/2), and (W=(A+B)/2).
The exact determinant identities are
[
UV-eW=t,\
UW-eV=2^e,\
pq=U^2-e^2,\
pqV=e2^e+tU.
]

Both (A,B) are positive odd. Since (U) is even and (t,e) are odd, the first identity forces (W) odd; then (A+B=2W\equiv2\pmod4), so (V=(A-B)/2) is even. Positivity of (V) follows from (e2^e+tU>0).

## Valuation and quotient

For odd (e\ge3), (2^e+1) is divisible by 3 and composite. Whichever of (p,q) divides (2^e+1) is therefore strictly below (2^e+1); the other is at most (2^e-1). Hence (U<2^e). Also (p,q\ge3), so (A,B\le(2^e+1)/3), whence (0<V<2^e).

Write (s=v_2(U)), (r=v_2(V)). Since (W,e) are odd, (v_2(UW)=s) and (v_2(eV)=r). If (s\ne r), the valuation of (UW-eV) is (min(s,r)<e), contradicting (UW-eV=2^e). Thus (s=r).

Reducing (UV-eW=t) modulo (e), using (U\equiv1\pmod e), gives (V\equiv t\pmod e). Write (V=em+t). Because (V\ge2) is even, (e) is odd, and (t=\pm1), (m) is positive odd. Consequently
[
V\ge\max(e+t,2^s).
]
Combining this with (pqV=e2^e+tU) proves
[
\boxed{pq\le\frac{e2^e+tU}{\max(e+t,2^s)}}.
]

For (t=+1), (U\le2^e) gives (pq\le2^e). For (t=-1), (U\ge1) gives
[
pq\le\left\lfloor\frac{e2^e-1}{e-1}\right\rfloor.
]
Since (pq=(1+2ek)(1+2e(k+1))\ge4e^2k(k+1)), both signs imply (k=O(2^{e/2}/e)), improving the previous (O(2^{e/2}/\sqrt e)) scale by a factor of order \(\sqrt e\).

## CRT refinement

Let (r_0=2k+1). The first identity and (V=em+t) give (W=Um+tr_0). Reducing the second identity modulo (e) yields
[
m\equiv2^e-tr_0\pmod e.
]
Since (v_2(V)=s), (V\equiv2^s\pmod{2^{s+1}}), and therefore
[
m\equiv2^s-te^{-1}\pmod{2^{s+1}}.
]
The moduli are coprime. If (m_0) is the least positive CRT representative, then (m\ge m_0) and the pointwise denominator can be sharpened to (\max(em_0+t,2^s)).

## Checker audit

The exact checker on branch `ci/agent14`, revision `754e0adc8c7c6fc263763c44e8d972817d7ff348`, calls its full-pair routine on two one-sided endpoints:

- ((47,47,+1,4419,4513)): (2^{47}\bmod4419=4271\ne-1), while (2^{47}\bmod4513=1). Thus (p\nmid2^{47}+1), although (q\mid2^{47}-1).
- ((83,16,+1,2657,2823)): (2^{83}\bmod2657=-1), while (2^{83}\bmod2823=287\ne1). Thus (p\mid2^{83}+1), although (q\nmid2^{83}-1).

The first call fails immediately; the second would fail the other pair assertion. These should be endpoint tests, not full-pair tests. Removing those calls leaves the 3,000-case finite divisibility-equivalence grid passing, with zero full-pair witnesses. This is finite consistency evidence only.

Independent replacement files: `sims/check_cofactor_bound_agent22.py` and `sims/CofactorBound22.lean`. The Lean file kernel-checks positive-odd quotient extraction, (W=Um+t(2k+1)), (V\ge e+t), and cross-multiplied pointwise/sign-specific bound implications. It does not formalize the valuation argument or primality hypotheses; those are proved analytically above. Local Python and Lean checks pass.
