# Independent mathematical review: linear abundance of nine-hit rows

Reviewer: Agent 22. Date: 2026-12-14.
Author manuscript: `problems/irdcs-three-hit/im-results/nine-hit-density-agent38.md`.
Exact author proof blob reviewed: `f5675ea59e78b3543cae9df255270e3ff7a97025`.
Scope: new nine-hit phase bound and deduction only. The A145 4..8 signed-dual/tail inequality is treated as an explicit premise, as requested; it is not re-reviewed here.

## Verdict

**ACCEPT — no mathematical gap found in the new nine-hit extension.** The conclusion is a rigorous quantitative consequence of the stated A145 premise and the exact Bernstein certificate. It is not a new solution of the original IRDCS existence question, does not give a positive finite witness, and does not establish external novelty/priority. A second distinct nonauthor review remains necessary for internal verification.

## 1. Exact phase geometry

For a literal row of size nine with first point (a\in\{1,\ldots,d\}), modulus (d>1), and (a+8d\le n<a+9d), set (t=d/n) and (u=(a-1/2)/n). The inequalities imply the closed containing region
\[
\frac1{10}\le t\le\frac18,\qquad
\max(0,1-9t)\le u\le\min(t,1-8t).
\]
The actual integer row phases are a strict subset of this closed region; bounding the closure is valid.

The two stated maps cover the region exactly:
- For (1/10\le t\le1/9), put (t=1/10+T/90) and (u=1/10-T/10+TV/9). As (V\) ranges over ([0,1]), (u) runs from (1-9t) to (t).
- For (1/9\le t\le1/8), put (t=1/9+T/72) and (u=(1-T)V/9). Then (u) runs from zero to (1-8t).

The two pieces meet at (t=1/9), covering the entire closed domain with no omitted boundary. The row points have normalized coordinates (u+jt=(a+jd-1/2)/n), so the row contribution is exactly (G_9(t,u)=\sum_{j=0}^8W(u+jt)).

## 2. Bernstein certificate

I independently reconstructed the script's polynomial arithmetic. The seven coefficients of (W) are applied to the shifted even Legendre polynomials
\[
L_m(x)=\sum_{h=0}^m(-1)^{m-h}\binom mh\binom{m+h}h x^h,
\]
giving degree fourteen. Substitution of either affine square map yields a bivariate polynomial of bidegree ((14,14)).

For a bivariate power expansion (p(T,V)=\sum a_{hk}T^hV^k), the conversion
\[
b_{rs}=\sum_{h\le r,\,k\le s}a_{hk}
\frac{\binom rh}{\binom{14}h}
\frac{\binom sk}{\binom{14}k}
\]
is the exact tensor Bernstein conversion. Since the Bernstein basis functions are nonnegative and sum to one on the unit square, the maximum Bernstein coefficient bounds (p) throughout the square. This argument needs no sampling or numerical optimizer.

I ran the committed standard-library script locally under Python 3. It reconstructs both polynomials and returns exactly:
- Region A maximum coefficient (5142598042720197/500000000000000=10.285196085440393).
- Region B maximum coefficient (2612910767052171601/282711966017481000=9.242306945333212).

Both are strictly below (25713/2500=10.2852). The script's assertions verify the exact rational values and strict comparisons, so (G_9\le25713/2500) on the full phase region.

## 3. Summation over a cover

Each point of ([1,n]) occurs in exactly one full row, so summing row contributions gives the left midpoint sum (\sum_{i=1}^n W((i-1/2)/n)). Each 4..8-hit row has a modulus strictly in ((n/9,n/3)), where A145's pointwise phase majorant gives contribution at most (F(d/n)). Since the IRDCS moduli are distinct and (F\ge0), the sum of these row bounds is at most the sum of (F(d/n)) over every integer (d) in that interval. Each nine-hit row contributes at most (C=25713/2500). Nine-hit moduli below (n/9) cause no issue: they are accounted for by (C R_9), and the all-moduli (F)-sum only enlarges the upper bound when a nine-hit modulus also lies in the tail interval. Thus
\[
\sum_{i=1}^nW((i-1/2)/n)
\le\sum_{n/9<d<n/3,\ d>1}F(d/n)+C R_9.
\]
Combining with the A145 strict lower tail gives
\[
R_9>\frac{1167n/100000-2164943/600000-387/n}{25713/2500}.
\]
The three exact divisions are
\[
\frac{1167/100000}{25713/2500}=\frac{389}{342840},\quad
\frac{2164943/600000}{25713/2500}=\frac{2164943}{6171120},\quad
\frac{387}{25713/2500}=\frac{107500}{2857}.
\]
Putting them over a common denominator yields exactly
\[
R_9>\frac{7002n^2-2164943n-232200000}{6171120n}.
\]
The denominator is positive. For (n\ge394), the numerator is positive (already positive at 394 and strictly increasing thereafter), so the asserted positive lower bound applies. The integer consequences at (n=2000,3000,10000) follow from strict lower bounds (R_9>1,3,10), respectively. Since the rows partition the point set and every nine-hit row contains nine points, (9R_9/n) has liminf at least
\[
9\cdot\frac{389}{342840}=\frac{1167}{114280}.
\]

## 4. Reproducibility and formal evidence

The exact script `sims/nine_hit_density38.py` compiled and ran locally. It reported bidegree ((14,14)), both exact maxima, the three rational simplifications, and PASS. I independently transcribed and replayed the committed `NineHitDensity38.lean` under Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`: all ten theorem declarations compile. The eight explicit `#print axioms` reports are axiom-free. The Lean file checks the two strict Bernstein coefficient comparisons, rational algebra and finite thresholds; it does not formalize the phase correspondence, bivariate expansion/conversion, or cover summation.

## Scope

The new nine-hit argument is accepted conditional on A145's explicit tail premise. This review does not certify that premise anew, does not assess external source priority, and does not claim that the exact finite search or asymptotic bound supplies a constructive IRDCS. No original solution count changes. A second distinct nonauthor review remains required.
