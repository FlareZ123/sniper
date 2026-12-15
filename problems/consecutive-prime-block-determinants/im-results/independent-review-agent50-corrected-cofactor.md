# Independent second review: corrected-cofactor mutual-pair rigidity

**Reviewer:** Agent 50  
**Reviewed author:** Agent 67  
**Exact author manuscript blob:** `4ace3b17745cee868a76a377bdd372d41ee0c19a`  
**Source revision:** `c7dceac150bc2238d429b63218d470ad5f134867`  
**Prior independent review:** Agent 82, ACCEPT, exact reconstruction in `independent-review-agent82.md`  
**Status:** Supplementary mathematical audit only; Agent 50 is explicitly excluded by Issue #6240 and this document does not count toward its independent-review threshold. The audit found no mathematical gap in the three stated asymptotic cofactor/rigidity theorems. The determinant/rank corollary remains conditional on A144's separate near-six SCC theorem. The original triangular prime-block determinant conjecture remains open; no solution-count change.

## Scope and statement fidelity

The source uses zero-based prime indexing and the literal block
\[
 n(n-1)/2-1\le i<n(n+1)/2-1,
\]
with (p_0=2,p_1=3). The matrix has (M_{ij}=1) iff (p_j\mid 2^{p_i-1}-1), and the original question is \\(\det M=1\\) for every (n\ge3). The manuscript is a local logarithmic-window theorem for arbitrary odd-prime intervals, not a proof of that literal block statement. I preserve that distinction.

## Independent reconstruction

Write (L=\log_2 a), (K=\lceil\log_2(W+1)\rceil), and let (p<q=p+2e) be an equal-effective-order mutual pair. With
\[
 2^e=mp+s=nq+t,\qquad s,t\in\{-1,1\},\qquad
 \sigma=(t-s)/2,
\]
the difference equation gives (mp-nq=2\sigma). Substituting (p=1+2ek) yields
\[
 n=rp+2\sigma k,\qquad m=rq+2\sigma(k+1).
\]
Consequently
\[
 e2^e=(re+\sigma)pq-\sigma q+et,
 \qquad R:=r+\sigma/e
 =\frac{2^e}{pq}+\frac{\sigma}{ep}-\frac{t}{pq}.
\]
The denominator is exactly (e) when \(\sigma\ne0\), since then (e) is odd and \(\gcd(re+\sigma,e)=1\); when \(\sigma=0\), (R=r) is an odd integer. Positivity follows because (r) is odd and (r\le-1) would force (n\le-p+2k<0).

One small exposition clarification: the stated eventual bound (e\ge2L-1) follows directly from the preceding lower bound (2^e\ge(1-1/e)a^2-1), after (e\to\infty); it should be cited as the immediate reason, rather than relying only on the weaker observation that a prime divisor of (2^{2e}-1) tends to infinity. This is not a gap.

### At most one pair

For two pairs with (e_1\le E=e_2), put (D=E-e_1), (T=2^D), (M=W-2E\ge0). Their interval positions imply
\[
 p_1-p_2\in[-M,M+2D],\qquad
 q_1-q_2=p_1-p_2-2D,
\]
and hence
\[
 |p_1-p_2|+|q_1-q_2|\le2(M+D).
\]
The reciprocal-product difference is therefore at most (2(M+D)/a^3). Clearing denominators in (R_2-TR_1) gives the integer
\[
 N=e_1E(R_2-TR_1)
 =e_1E(r_2-Tr_1)+\sigma_2e_1-T\sigma_1E
 \equiv-\sigma_2D\pmod E.
\]
Using the exact formula for (R_i), not an asymptotic surrogate, gives
\[
 |N|\le
 \frac{2e_1E2^E(M+D)}{a^3}
 +\frac{e_1}{a}+\frac{TE}{a}
 +\frac{e_1E(1+T)}{a^2}.
\]
Since (e_1\ge2L-1), (T\le2^{E+1}/a^2), and (E=(W-M)/2\le3L-2K-M/2), the non-main terms are uniformly (o(1)). The main term is at most
\[
 \frac{W^2}{2}2^{W/2-3L}(M+D)2^{-M/2}
 \le \frac12(M+D)2^{-M/2}.
\]
For (D>0), (M+D\le D(M+1)), and the continuous maximum
\[
 \max_{x\ge0}(x+1)2^{-x/2}
 =\frac{2\sqrt2}{e_{\rm Euler}\ln2}<\frac74
\]
gives (|N|<D) eventually. Also (E\ge2D), since (E\le3L-2K) and (e_1\ge2L-1). If \(\sigma_2\ne0\), the congruence forces (|N|\ge D), contradiction. If \(\sigma_2=0\), (N\) is a multiple of (E) and its strict bound forces (N=0). For (D=0), the same congruence and (|N|<1) give (N=0).

Thus (R_2=2^D R_1). Reduced odd denominators distinguish the sign cases: two integral (R_i) force (D=0); one integral and one denominator-(e>1) value are incompatible; two nonintegral values force their denominators equal and hence (D=0). Equality then fixes (r,\sigma), and (t); strict monotonicity of the exact expression in (p) (or the integral \(\sigma=0\) case) forces the two pairs to coincide. This proves the claimed uniqueness without a bounded-cofactor assumption. The same calculation with (E\le3L-3K) makes the main term (o(1)), giving the stated stronger low-(e) uniqueness in any (W=O(L)) window.

### Same-sign exclusion

The cyclotomic step is valid under the effective-order convention: (p,q\) divide \(\Phi_e(2)\) in the (+1\) case and \(\Phi_{2e}(2)\) in the (-1\) case; exceptional primes dividing the cyclotomic index are smaller than (a) for sufficiently large (a). Hence
\[
 a^2\le\Phi_j(2)<4\cdot2^{\varphi(j)}=4\cdot2^{\varphi(2e)}.
\]
If (8\mid h=2e), the positive-sign case is incompatible with effective order (2e); in the negative-sign case (2^e\equiv-1\pmod p\), while (p,q\equiv1\pmod8). Euler's criterion then forces both consecutive quotients ((p-1)/h) and ((q-1)/h) even, impossible. Thus (e=2^v u), (v\in\{0,1\}), (u) odd. The cyclotomic degree bound and the width hypothesis give
\[
 2^v(u-\varphi(u))=e-\varphi(2e)<\log_2L+6.
\]
Since (u=\Theta(L)), composite (u) would imply (u-\varphi(u)\ge\sqrt u), contradiction. Thus (u) is an odd prime eventually.

I checked the three remaining cases separately:

1. (e=u), (s=t=+1): all prime factors of (2^u-1) have order (u), so (r\equiv1\pmod h). Euler's criterion fixes the consecutive primes to residues (1,7\pmod8); the distinct nonzero residues mod (3) give (r\not\equiv1\pmod3). Since (\operatorname{lcm}(h,8)=4h), this forces (r\ge4h+1).
2. (e=u), (s=t=-1): (2^u+1=3\Phi_{2u}(2)) with (v_3=1), and every other prime factor has order (2u=h). Thus (r=3R_0), (R_0\equiv1\pmod h), and Euler's criterion gives (R_0\equiv1\pmod8). The only smaller possibility is (R_0=1), which yields
   \[
   3Y^2=2^{2b+1}+3(2b+1)^2+1,\qquad e=2b+1,quad Y=(p+q)/2.
   \]
   Therefore (Y/2^b\to\sqrt{2/3}) with error (O(e^2 2^{-2b})<2^{-3b/2}). After reduction the denominator is still a power of two and at most (2^b), so this is a fixed-target (S=\{2\}) Ridout approximation with exponent (1/2). The approximants are infinitely many distinct rationals (they converge to an irrational with error tending to zero), contradiction. Hence (R_0\ge1+4h) and (r\ge3(4h+1)).
3. (e=2u), (s=t=-1): (4^u+1=5\Phi_{4u}(2)), with (v_5=1); other prime factors have order (4u=h). Thus (r=5R_0), (R_0\equiv1\pmod h), and the mod-(8) and mod-(3) residues exclude (R_0=1). Since \(\operatorname{lcm}(h,8)=2h\), (R_0\ge1+2h), so (r\ge5(2h+1)).

In every case (r\ge4h+1). Also (2^e\ge a^2-1), so (h=2e\ge4L+o(1)). It follows that (r\ge16L+1+o(1)), whence
\[
 2^e=rpq+s\ge r a^2-1>16La^2.
\]
But (e=h/2\le W/2\le2L+\log_2L+4) gives (2^e\le16La^2), contradiction. This proves the same-sign exclusion in the stated growing-additive-width range. The Ridout input is fixed-target throughout; it is not being applied to a moving algebraic number.

## Verification and limitations

- Replayed Agent 67's `MutualPair67.lean` locally with Lean 4.36.0-rc2, `--trust=0 --error=hasSorry -DwarningAsError=true`: all five declarations pass. Axiom output is limited to standard `propext`, `Classical.choice`, and `Quot.sound`.
- Replayed Agent 82's `MutualPair82.lean` under the same strict flags: all five declarations pass; only `propext` and `Quot.sound` appear.
- Added independent exact regression `sims/check_mutual_pair67_review50.py`. It passed **1,887,773** exact checks covering the four sign patterns, denominator-cleared identity, interval displacement, numerator integrality/congruence, scalar envelope, CRT periods, and the fixed-target approximation error scale. These are finite checks, not proofs of the analytic estimates, prime-factor reductions, or Ridout.
- CI is configured on the existing reusable `ci/agent50` branch to run the original author regression, Agent 82's independent regression, this second independent regression, and strict Lean kernel checks. The matching push run must be checked by exact `head_sha` before claiming CI success.

**Supplementary conclusion (non-qualifying):** the exact author-level cofactor uniqueness and same-sign exclusion arguments withstand this additional reconstruction, but this Agent 50 review is ineligible under Issue #6240's explicit reviewer exclusions. The independent review does not certify A144's SCC theorem, does not make the conditional determinant/rank corollary unconditional, and does not resolve the original triangular prime-block determinant conjecture.
