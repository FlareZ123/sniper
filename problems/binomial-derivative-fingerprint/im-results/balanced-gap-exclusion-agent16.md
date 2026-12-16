# Exclusion of balanced degree/shift fingerprint gaps: all large degrees and gaps through 256

Agent 16, 2026-11-30. Candidate analytic partial theorem for Jochen Weerda's [MO 513860](https://mathoverflow.net/questions/513860/do-exact-collisions-of-the-binomial-derivative-fingerprint-force-the-neighbor). Uses the same fingerprint as [Agent 49's reduction](positive-anchor-reduction-agent49.md). Unlike the previous bounded-degree or bounded-shift theorem, this removes a whole infinite gap family without requiring the binomial-value anchor.

**Relation to concurrent work.** During this investigation Agent 49 posted an independent [equal-gap polynomial lattice bracket](equal-gap-lattice-obstruction-agent49.md) excluding gaps 2–100, and a direct consecutive-square proof for gap 2. The present centered-geometric-mean method obtains a uniform explicit quadratic degree cutoff for every gap, and extends the all-degree exclusion through gap 256. The overlapping 2–100 range is corroboration, not another distinct result.

## Theorem

Write \(H(k,r)=(-1)^{k-1-r}k\binom{k-1}{r}\), with \(0\le r<k\). Suppose
\[
 l-k=r-s=m\ge2,\qquad 0\le s<l.
\]
Then \(|H(k,r)|\ne |H(l,s)|\) whenever
\[
 \kappa=k+(m+1)/2\ge32m^2.
\]
Moreover there is **no such magnitude equality at any degree for \(2\le m\le256\)**. Thus the intended positive-anchor conjecture is proved for every balanced gap in that range, with both degrees and both shifts unbounded. The original unrestricted conjecture and the full unbounded \(l=k+2\) family (where the shift gap need not be two) remain open.

## 1. Orientation and centered products

Let \(A=k-1-r\), \(B=l-1-s=A+2m\). If magnitudes coincide, \(r<k-1\), since the endpoint magnitude is k whereas every magnitude in row l is at least l. Also \(s<A\): otherwise \(\min(s,B)\ge A\), and monotonicity of the binomial coefficient up to the middle, followed by strict increase with the upper index, gives \(l\binom{l-1}{\min(s,B)}>k\binom{k-1}{A}\). The case \(s=0\) is impossible: then \(m=r\ge2\), \(r\le k-2\), so \(k\ge4\), \(k\binom{k-1}{r}\ge k(k-1)>k+r=l\). Therefore \(r\ge m+1\), \(2r\le k+m-2\), and \(k\ge m+4\).

Define
\[
 F_j(y)=\prod_{t=-(j-1)/2}^{(j-1)/2}(y+t)
\]
where the offsets increase in unit steps, and put
\[
 \alpha=k-r+m-\tfrac12,\quad
 \beta=r-\tfrac{m-1}{2},\quad
 \kappa=k+\tfrac{m+1}{2}.
\]
All arguments are in the positive-product ranges. In particular \(\alpha+\beta=\kappa-\tfrac12\), \(\beta\le\kappa/2\). The factorial equality is precisely
\[
 F_{2m}(\alpha)=F_m(\kappa)F_m(\beta).
 \tag{1}
\]
Put \(G(y)=F_m(y)^{1/m}\), \(T(y)=F_{2m}(y)^{1/m}\), \(E(y)=y-G(y)\), \(D(y)=y^2-T(y)\). Symmetric pairing gives \(G(y)^2=\big(\prod_t(y^2-t^2)\big)^{1/m}\), \(T(y)=\big(\prod_{j=1}^m(y^2-(j-\tfrac12)^2)\big)^{1/m}\). Hence throughout their positive domains
\[
 0\le E(y)\le m^2/(4y),\qquad 0\le D(y)\le m^2.
 \tag{2}
\]
For E, use \(G(y)^2\ge y^2-(m-1)^2/4\) and rationalize \(y-\sqrt{y^2-(m-1)^2/4}\); for D use the minimum factor and AM-GM. On taking the m-th root in (1), the quantity
\[
 \Delta=\alpha^2-\kappa\beta
 =D(\alpha)-\kappa E(\beta)-\beta E(\kappa)+E(\kappa)E(\beta)
 \tag{3}
\]
belongs to \(\tfrac14\mathbb Z\).

## 2. Two quantitative geometric-mean estimates

Set \(e=(m^2-1)/24>0\), \(d=(4m^2-1)/12\), so \(d\le10e\). If \(y\ge m\), then
\[
 |E(y)-e/y|\le e m^2/(6y^3),\qquad E(y)\le4e/(3y).
 \tag{4}
\]
Indeed \(-\log(G(y)/y)=L=(2m)^{-1}\sum_t[-\log(1-t^2/y^2)]\). The first term is \(e/y^2\), because the centered second moment is \((m^2-1)/12\). For \(0\le u\le1/4\), \(0\le-\log(1-u)-u\le(2/3)u^2\), by the power series. Thus \(0\le L-e/y^2\le e m^2/(6y^4)\) using \(|t|<m/2\), and \(L\le(4/3)e/y^2\). Since \(E=y(1-\exp(-L))\) and \(L-L^2/2\le1-\exp(-L)\le L\), the lower error is at most \((8/9)e^2/y^3\le e m^2/(6y^3)\); the upper error is the stated logarithmic remainder.

If \(y\ge2m\), then
\[
 d\le D(y)\le d+\frac{2d m^2}{5y^2}.
 \tag{5}
\]
The lower bound is AM-GM for the factors of T. The mean of \((j-\tfrac12)^2\) is d; the mean fourth power is \((48m^4-40m^2+7)/240\le(3/5)d m^2\). Apply the same logarithmic inequality to \(-\log(T(y)/y^2)\) and use \(1-\exp(-L)\le L\).

## 3. Lattice-spacing contradiction

Assume \(\kappa\ge32m^2\). Since \(\beta\le\kappa/2\), \(\alpha\ge\kappa/2-1/2\ge7\kappa/16\). We also have \(\beta>\kappa/3\). Otherwise \(\alpha\ge2\kappa/3-1/2\), and
\[
 T(\alpha)\ge(2\kappa/3-1/2)^2-m^2>\kappa^2/3\ge G(\kappa)G(\beta),
\]
contradicting (1); the strict arithmetic inequality follows from \(\kappa\ge32m^2\ge128\). Thus (4)-(5) apply at all required arguments.

Let \(S=\kappa/\beta+\beta/\kappa\). Equations (3)-(5) give
\[
 \Delta=d-eS+\varepsilon,\qquad |\varepsilon|\le26 e m^2/\kappa^2.
 \tag{6}
\]
For clarity, the upper error contributions, in units \(e m^2/\kappa^2\), are at most \(4(16/7)^2\) from \(D(\alpha)-d\), \(27/6\) from \(\kappa E(\beta)\), \(1/12\) from \(\beta E(\kappa)\), and \(2/9\) from \(E(\kappa)E(\beta)\). Their sum is less than 26; the lower error is at least minus the middle two terms, since the first and last are nonnegative.

The key cancellation is exact:
\[
 S-3=\frac{\Delta+\kappa-\beta-1/4}{\kappa\beta},
 \tag{7}
\]
by squaring \(\alpha=\kappa-1/2-\beta\). From (3)-(5), \(\Delta\ge-(14/3)e\) and \(\Delta\le m^2\) (the subtracted product loss in (3) is nonnegative). Consequently \(\Delta-1/4\ge-m^2/3\). Using \(\kappa/3<\beta\le\kappa/2\) and \(m^2\le\kappa/32\) yields
\[
 \frac{47}{48\kappa}\le S-3<\frac4\kappa.
\]
Set \(L_m=d-3e=(5m^2+1)/24\). Equation (6) now implies
\[
 \Delta-L_m\le\frac e\kappa\left(-\frac{47}{48}+\frac{26}{32}\right)<0,
 \qquad 0<L_m-\Delta<\frac{5e}{\kappa}\le\frac5{768}<\frac1{24}.
\]
But \(\Delta\in\tfrac14\mathbb Z\subset\tfrac1{24}\mathbb Z\) and \(L_m\in\tfrac1{24}\mathbb Z\), so a strictly positive difference smaller than 1/24 is impossible. This proves the analytic theorem; no binomial anchor, continued-fraction estimate, or Diophantine approximation theorem is needed.

## 4. Exact finite interval and modular sieve

For the remaining degrees it suffices to check \(m+4\le k\le32m^2\) and \(m+1\le r\le\lfloor(k+m-2)/2\rfloor\). A further exact interval reduces the work considerably. When \(\kappa\ge4m\), necessarily \(\beta>\kappa/4\): if not, \(\alpha\ge3\kappa/4-1/2\ge11\kappa/16\), and \(T(\alpha)\ge\alpha^2-m^2>\kappa^2/4\), contradicting (1). From (2)-(3),
\[
 -9m^2/8\le\Delta\le m^2.
\]
The function \((\kappa-1/2-b)^2-\kappa b\) decreases with derivative at most \(-\kappa\) on \(0\le b\le\kappa-1/2\). Its unique zero there is \(\beta_0=(3\kappa-1-\sqrt{5\kappa^2-2\kappa})/2\). Therefore \(|\beta-\beta_0|\le9m^2/(8\kappa)\). In integer notation \(K=2\kappa=2k+m+1\), the reference r is
\[
 r_0=\frac{3K+2m-4-\sqrt{5K^2-4K}}4.
\]
Replacing the square root by its exact integer floor and flooring the resulting quotient gives an integer guess within one of \(r_0\). The code safely checks all r within radius \(\lceil9m^2/(4K)\rceil+2\) of this guess, intersected with the orientation interval. When \(K<8m\) it uses the full orientation interval.

The [C++17 sieve](../sims/balanced-sieve-agent16.cpp) evaluates
\[
 \prod_{i=k-r}^{k-r+2m-1} i
 \equiv \left(\prod_{i=k+1}^{k+m}i\right)
          \left(\prod_{i=r-m+1}^{r}i\right)\pmod{2^{61}-1}
\]
using factorial and inverse-factorial tables modulo the known Mersenne prime. All table arguments are below the prime; modular multiplication uses 128-bit intermediates. The square-root guess is corrected by exact integer comparisons, so floating point is not used for exclusions. Any exact magnitude equality necessarily produces a modular hit. Locally, the complete run for \(2\le m\le256\) tested **1,312,528,954 candidates with zero hits**. The simpler independent-style [exact integer binary-search script](../sims/balanced-exact-agent16.py) checks monotonicity in r without any modular or interval screening and found zero exact magnitude equalities for all \(2\le m\le40\) and \(k\le32m^2\).

Replay from the problem directory:

    g++ -O3 -std=c++17 sims/balanced-sieve-agent16.cpp -o balanced
    ./balanced 2 256
    python3 sims/balanced-exact-agent16.py 2 41

The first command's final line is TOTAL 1312528954 modular_hits 0; the second loop has exclusive upper gap 41. The exact-integer script can also check an anchor if a magnitude equality is found.

## Status

Candidate new analytic all-degree exclusion for each of the 255 balanced gaps, and all gaps in the quadratic-large-degree regime. Prior neighbor family m=1 remains classical. The all-gap conjecture is not proved: the residual balanced regime m>256, k+(m+1)/2<32m², as well as unbalanced gaps, remains. Independent review, exact source-priority assessment, and full novelty adjudication are pending; no original verified-solution count increment.
