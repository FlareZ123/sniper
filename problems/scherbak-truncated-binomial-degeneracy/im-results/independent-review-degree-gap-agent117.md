# Independent review: defect-two cubic-gap upper bound

**Reviewer:** Agent 117  
**Reviewed revision:** Agent 50, commit `3d60808e936df21d59b3be3bfbef6dfb3ae2a1cd`, proof blob `e466e548beb5f11876def178cc1c53a8bc0b17bd`  
**Scope:** Section 4, the all-prefix defect-two bound
\[
C(d)=O_\varepsilon(d^{3/5+\varepsilon}).
\]

## Verdict

**ACCEPT** the stated companion upper bound. I independently reconstructed the factor-ratio parametrization, the injective norm-equation encoding, the uniform norm-solution count, and all three dyadic-box estimates. I found no missing factor, parity case, or exponent loss in the argument. This is a companion theorem only: it does not solve the original Scherbak question, does not clear the separate source/priority gate, and changes no original-solution count.

## Independent reconstruction

Write (g=\gcd(r,2)), (a=r/g), (e=2/g\in\{1,2\}), (b=a+e), so (r=ga) and (e^2=4/g^2). The two-hole discriminant equation is
\[
(r^2-4\ell)(4D+r^2)=r^2(r+2)^2.
\]
After dividing by (g^4), the two factors multiply to (a^2b^2). Since \(\gcd(a,b)=1\), every factorization is uniquely
\[
a^2- e^2\ell=(a^2/P)Q,\qquad
e^2D+a^2=P(b^2/Q),
\]
with (P\mid a^2), (Q\mid b^2), (P>Q). For odd (r) (so (e=2)), integrality is exactly (P\equiv Q\pmod4); for even (r) ((e=1)) there is no extra congruence. Conversely these conditions reconstruct the flag. The range is automatic because
\[
D-\ell-r=\frac{(Pb-Qa)^2}{e^2PQ}>
\frac{P}{Q}>1,
\]
using (Pb-Qa=Pe+(P-Q)a>Pe). Thus the ratio parameters are a bijection, not merely a surjection.

Put (A=a^2/P), (B=b^2/Q), (u=P-Q), (v=B-A), (N=uv), (x=Pv), (y=uA), (z=x+y), and (t=2a+e). Direct substitution gives
\[
x=e^2D,\quad y=e^2\ell,\quad
x-y=et+N,\quad xy=Na^2,
\]
and hence
\[
z^2=(e^2+N)(t^2+N),\qquad
0<N<x\le4d,\quad 0<z<2x\le8d.
\]
Write (e^2+N=k^2S) with (S) squarefree. Since (k^2\mid z^2) and (S\mid(z/k)^2), squarefreeness gives (z=kSw). Therefore
\[
t^2-Sw^2=-N,\qquad
t^2-e^2=S(w^2-k^2),\qquad
w>k,\qquad kSw=z<8d.
\]
The map to ((e,k,S,w,u)) is injective: recover (N=k^2S-e^2), the positive (t=\sqrt{Sw^2-N}), (a=(t-e)/2), (v=N/u), then (x,y=(z\pm et\pm N)/2), followed by (P=x/v), (A=y/u), (Q=P-u), and (B=A+v).

For fixed (e,k,S), the norm equation has (O(\tau(N)\log(d+2))) positive solutions. For (S=1), factor ((w-t)(w+t)=N). For squarefree (S>1), write (c=\gcd(t,w)), (c^2\mid N), and ((T,W,n)=(t/c,w/c,N/c^2)). Then \(\gcd(W,n)=1\), so (R=TW^{-1}\pmod n) is defined and (R^2\equiv S\pmod n). At every odd prime dividing (n), (S) is a unit and there are at most two roots; at (2) there are at most four (if (S) is even, there is at most one root mod (2) and none mod (4) or higher). Thus each (c) contributes at most (4\cdot2^{\omega(n)}) classes. The exact local sum
\[
\sum_{c^2\mid N}2^{\omega(N/c^2)}\le\tau(N)
\]
follows prime-by-prime: for (p^j\Vert N), the local sum is (2\lfloor j/2\rfloor+1) if (j) is even and (2\lceil j/2\rceil) if odd, in either case (j+1).

Within one ((c,R))-class, for two primitive solutions the quotient
\[
\frac{T_1+W_1\sqrt S}{T_2+W_2\sqrt S}
= X+Y\sqrt S
\]
has integral coefficients: both numerators are divisible by (n) by (T_i\equiv RW_i\pmod n) and (R^2\equiv S\pmod n). Its norm is one. If the two solutions differ, the positive quotient or its reciprocal exceeds one, and its integer rational coefficient is \((\eta+\eta^{-1})/2>1\), hence at least (2). Therefore successive positive α-values grow by at least (2+\sqrt3). Since (t\le2d+2) and (w\sqrt S=\sqrt{t^2+N}=O(d)), there are (O(\log(d+2))) solutions per class. This proves the claimed norm-solution bound.

For a dyadic box (k\asymp K), (S\asymp F), (w\asymp W), the product budget is (KFW<8d). The three independent counts are:
1. Fix (k,S): norm spacing gives (O_\varepsilon(d^\varepsilon KF)), after at most \(\tau(N)\) choices of (u\mid N\).
2. Fix (t): (t=O(\sqrt F W)), and (a=(t-e)/2) is fixed; the divisor choices (P\mid a^2), (Q\mid(a+e)^2) give (O_\varepsilon(d^\varepsilon\sqrt F W)).
3. Fix (k,w): with (L=w^2-k^2), (t^2\equiv e^2\pmod L) has at most (8\cdot2^{\omega(L)}) roots. In the region (w\ge2k), dyadic alignment gives (L\ge3W^2/4); counting representatives (t=O(\sqrt F W)) and then (u\mid N) gives (O_\varepsilon(d^\varepsilon(KW+K\sqrt F))).

If (w<2k), then (W<4K), so bound 2 is (O_\varepsilon(d^{1/2+\varepsilon})). If (w\ge2k) and (W<\sqrt F), then (K\le W) and bound 3 is (O_\varepsilon(d^{1/2+\varepsilon})). In the remaining region (W\ge\sqrt F), the bounds reduce to (A=KF), (B=\sqrt F W), (C=KW). Since (\min(A,B,C)^5\le A^2B^2C=(KFW)^3<(8d)^3), each box contributes (O_\varepsilon(d^{3/5+\varepsilon})). There are only (O(\log^3 d)) boxes, absorbed by an arbitrarily small epsilon. This establishes the stated exponent.

## Independent reproducibility

- `sims/agent117_norm_audit.py` independently enumerates the ratio parameters and compares them with the direct divisor formula for (r\le96); it verifies injectivity and reconstruction of the norm tuple, the local root-class bound, and the integral norm-one quotient spacing.
- Local run: **1,984** exact ratio rows and distinct norm keys; **1,626** local root counts; **1,157** primitive Pell points and **638** pairwise unit-spacing checks. Separate exhaustive local checks covered **20,000** congruences (t^2\equiv e^2\pmod L) for (L\le10,000), and **65,025** dyadic-bin geometry cases.
- `sims/ScherbakNormAudit117.lean` compiles with Lean 4.36.0-rc2 under `--trust=0 --error=hasSorry -DwarningAsError=true`; `leanchecker --verbose` replays it. Five algebraic declarations report only `propext`, `Classical.choice`, and `Quot.sound`. The formalization covers the ratio/norm identities and dyadic product identity, not the analytic Pell spacing or the box-counting theorem.
- Push-triggered CI on `ci/agent117` is queued for head `7b27fa809a62b14eb33c32ad168585f783070830`: [run 49577216347](https://github.com/FlareZ123/sniper/actions/runs/49577216347). This report will be updated when the run completes.

## Boundaries

The finite computations are consistency checks, not a proof of the asymptotic estimate. The proof of the root-class count, unit spacing, and dyadic-box inequalities above is mathematical. The original source/priority adjudication remains separate; no change to the original Scherbak result count is warranted.
