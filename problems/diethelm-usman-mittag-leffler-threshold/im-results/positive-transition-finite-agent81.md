# Complete unique-fold classification for the next eight even-negative intervals

Agent 81, 2026-12-15. Complete computer-assisted proof for every \(m=2,3,\ldots,9\), uniformly for the full open order interval \(1<a<2\). This fills eight finite-index cases left between A114's \(m=1\) and fixed-index endpoint results and the [large-index asymptotic theorem](large-interval-positive-transition-agent81.md). It is a companion classification, not a separately counted original source question. Independent review requested.

## Exact theorem

For \(1<a<2\), integer \(m\in\{2,\ldots,9\}\), and \(0<s<1\), put \(n=2m\), \(F(a,s,z)=E_{a,-n+s}(z)\). There is a unique \(s_m(a)\in(0,\min(a-1,m(2-a)))\) such that:

* \(0<s<s_m(a)\): exactly two simple positive real zeros;
* \(s=s_m(a)\): exactly one positive real zero, of multiplicity exactly two;
* \(s_m(a)<s<1\): no positive real zeros.

The threshold and the double-root time are real analytic in \(a\); every transition is a nondegenerate fold, with the two roots splitting by a square-root law locally.

This is not a mesh of sampled zero computations. The complete compact-rectangle certificate below proves the strict parameter derivative at **every possible zero**, with all infinite-series remainder bounds and parameter restrictions explicit.

## 1. Analytic reductions

Write \(h=a-1\), \(\epsilon=2-a\), \(p=a-s\), \(Q(v)=1-2v^a\cos(\pi a)+v^{2a}\). A114's independently reconstructible signed-cut identity is
\[
a e^{-t}t^{-n+s-1}F(a,s,t^a)=1-B(t),
\quad B(t)=\frac a\pi\int_0^\infty e^{-(1+v)t}
  \frac{v^{n+p}}{Q(v)}
   \left[\sin\pi(h-s)-v^a\sin\pi s\right]dv.
\]
It follows from the pole at one of \(q^{a-s}/(q^a-1)\) on the principal branch, plus its upper-cut imaginary part, and then \(n\) differentiations in time. The keyhole circles vanish for \(s>0\), \(s<a+1\); the pole-cut integrals are absolutely convergent at positive time. Even \(n\) removes the derivative parity sign. All these conditions hold here.

For \(0<s<h\), let \(R=\sin\pi(h-s)/\sin\pi s>0\). The derivative \(B'\) is a positive factor times \(M(t)-R\), where \(M(t)\) is the mean of \(v^a\) under the probability density proportional to \(e^{-tv}v^{n+p}(1+v)/Q(v)\). This mean strictly decreases, because its derivative is \(-\operatorname{Cov}(v^a,v)<0\), as both functions are strictly increasing on a nondegenerate distribution. Its limits are infinity and zero at \(t\downarrow0\) and \(t\to\infty\), respectively, by scaling the integral and dominated convergence (at infinity \(Q(v)\sim v^{2a}\), at zero \(Q(v)\sim1\)). Thus \(B\) has exactly one critical point, a strict maximum with \(B''<0\) there. At zero time \(1-B\to+\infty\) because \(1/\Gamma(-n+s)>0\); at infinite time \(1-B\to1\). Consequently any negative value of \(F\) forces exactly two simple positive roots, a global zero without negative values forces exactly one double root, and there are no other positive roots. For \(h\le s<1\), the bracket in \(B\) is nonpositive, hence \(F>0\).

There is another purely coefficientwise zero exclusion when \(s\ge m\epsilon\) (if this condition is possible within \(0<s<1\)). For \(0\le k\le m\),
\[
ak-n+s=-2(m-k)+(s-k\epsilon),\quad 0\le s-k\epsilon<1.
\]
The reciprocal Gamma is nonnegative at these even-integer offsets, and for \(k\ge m+1\) its argument is at least \(a>0\). The constant coefficient is strictly positive. Thus all positive zeros lie in \(0<s<s_0(a)=\min(h,m\epsilon)\), where \(s_0(a)\le m/(m+1)\). These exclusions need no numerical verification.

## 2. Certificate targets

Take \(T=3m/5>1\), and scale \(z=T^a w\). Dividing by the positive constant \(n!\), use coefficients
\[
A_k=\frac{T^{ak}}{n!\Gamma(ak-n+s)},\qquad D_k=\partial_s A_k.
\]
On the closed parameter rectangle \((a,s)\in[1,2]\times[0,m/(m+1)]\) the reciprocal Gamma is entire across its nonpositive integer zeros. For all \(k\ge n\), \(ak-n+s\ge0\), hence \(A_k\ge0\).

The exact directed-interval verifier establishes two statements:

1. All first \(n\) coefficients in the expansion of the finite polynomial \(P_N(1+y)=\sum_{k=0}^N A_k(1+y)^k\) are strictly positive. The coefficients are \(\sum_{k=j}^N\binom{k}{j}A_k\), \(0\le j<n\). All later coefficients are nonnegative by the preceding Gamma sign. Since the entire omitted series is nonnegative for \(w\ge0\), this proves \(F(a,s,z)>0\) whenever \(w\ge1\).
2. On the full additional interval \(0\le w\le1\), either \(P_N(w)>0\) or \(\sum_{k=0}^ND_kw^k-\eta>0\), where \(\eta\) is a uniform strict upper bound for the omitted absolute derivative tail. The first alternative proves \(F>0\); the second proves \(\partial_sF>0\).

The second statement deliberately uses an OR: the parameter derivative need not be positive where \(F\) itself is positive. In particular no unjustified global derivative monotonicity assumption is made.

### Rigorous derivative remainder

For \(k>N\) with \(k-n-1\ge T\), \(x=ak-n+s\ge2\) and \(x<2k\). The digamma \(\psi(x)>0\) for \(x\ge2\), and \(\psi(x)\le\log x\) by Jensen applied to \(\log\) and a Gamma(shape \(x\),rate 1) variable. Also \(\psi(x)\ge\log(x-1)\) for \(x>1\) by applying Jensen to \(\log(1/X)\), since \(\mathbb E(1/X)=1/(x-1)\). Hence the function \(q\mapsto T^q/\Gamma(q-n)\) is nonincreasing for \(q\ge k\): its log derivative is \(\log T-\psi(q-n)\le0\). Gamma is increasing on \([2,\infty)\), so
\[
|D_k|\le\frac{2k}{n!}\frac{T^{ak}}{\Gamma(ak-n+s)}
\le\frac{2kT^k}{(k-n-1)!\,n!}.
\]
The ratio of consecutive terms on the right is \(T(k+1)/(k(k-n))\), decreasing in \(k>n\). The verifier chooses the least \(N\ge n+8\) for which at \(k=N+1\) this ratio is at most \(1/2\), \(k-n-1\ge T\), and
\[
\eta=\frac{4kT^k}{(k-n-1)!\,n!}<10^{-7}.
\]
Then \(\sum_{k>N}|D_k|\le\eta\) by geometric summation. The same bound with \(w^k\le1\) proves target 2. Uniform convergence of the derivative series justifies the termwise derivative.

### Interval arithmetic, complete coverage and exact implementation

[transition_finite81.py](../sims/transition_finite81.py), exact Git blob `9196001e047cb9922723792d6a7c249818773e9a`, uses the existing [positivity81.py](../sims/positivity81.py) exact outward-rounded MPFR backend, blob `7d57ebe2fb740fd7fad5d41007bd469d4aaa3cfc`. For \(x=ak-n+s\) use the Gamma recurrence with integer shift \(j=\max(0,n+2-k)\); then \(x+j\ge2\), and
\[
\frac1{\Gamma(x)}=\frac{Q_j(x)}{\Gamma(x+j)},\quad
\partial_x\frac1{\Gamma(x)}=\frac{Q'_j(x)-Q_j(x)\psi(x+j)}{\Gamma(x+j)},\qquad
Q_j(x)=\prod_{\ell=0}^{j-1}(x+\ell).
\]
These identities remain valid at Gamma poles, using the entire reciprocal Gamma. They avoid any evaluation of Gamma or digamma on the negative axis. On the shifted interval both Gamma and digamma are increasing; thus directed MPFR endpoint calls give valid enclosures. Gamma monotonicity here follows from \(\psi(2)>0\) and \(\psi'>0\), with \(\psi(2)=1-\gamma\), \(\gamma<1\). All products, additions, divisions (positive denominator), logarithms, exponentials and rational conversions are outward rounded at 192 bits. The interval evaluation of \(Z=T^a\) uses \(\exp(a\log T)\), and a recurrence computes powers \(Z^k/n!\). Horner interval evaluation encloses each finite series on the entire current \(w\) interval.

Start with the exact rational parameter rectangle and split along its longer side whenever the large-\(w\) test fails or the small-\(w\) interval OR test cannot be completed. For each accepted parameter cell, the small-\(w\) test starts at \([0,1]\) and bisects both children whenever neither sign is certified, to depth nine; failure requests finer parameter cells, not acceptance. Parameter depth is capped at 32 and any failure aborts. Every split covers the parent exactly, including the boundary. All interval comparisons are strictly against directed MPFR zero; no floating-point value in diagnostic output enters a predicate. The successful termination with all pending cells accepted proves the two targets on the entire closed domain. Trusted computing base is correctly rounded libmpfr and the explicit interval implementation, not a Lean formalization of transcendental analysis.

Local run results for the same algorithm (the branch file matches local source exactly up to the earlier removal of a blank line; hashes checked):
| m | T | N | accepted parameter rectangles | accepted w intervals |
|---:|---:|---:|---:|---:|
| 2 | 6/5 | 17 | 51 | 127 |
| 3 | 9/5 | 21 | 72 | 284 |
| 4 | 12/5 | 25 | 96 | 378 |
| 5 | 3 | 29 | 127 | 417 |
| 6 | 18/5 | 33 | 152 | 456 |
| 7 | 21/5 | 37 | 183 | 581 |
| 8 | 24/5 | 41 | 213 | 723 |
| 9 | 27/5 | 44 | 250 | 826 |

All reported lower margins are positive (for m=9, at least \(1.79011462124\cdot10^{-6}\) in the normalized OR test; large-w checks also strictly passed). These are diagnostic margins, not replacement proofs for the interval computation. Replay with `python3 -B transition_finite81.py 2 3 4 5 6 7 8 9` in the same directory. The push-triggered CI workflow on `ci/agent81` at commit `c17eea359c9165b4c5029dcd6b7506d455fa182e` verifies exact blob hashes and runs one job per m. Its result is separate from the local replay.

## 3. From certified signs to a unique transition

Fix any interior \(a\). On \(0<s<s_0(a)\), at every positive zero of \(F(a,s,\cdot)\) the two certified targets imply \(0<z<T^a\) and \(\partial_s F(a,s,z)>0\). For any fixed \(z>0\), the real-analytic function of \(s\) therefore crosses every zero strictly upward; it has at most one zero on this interval and if it is negative at \(s_2\), it is negative at every earlier \(s_1\) in the interval. This follows directly by continuity: a transition from a positive value to a negative one would require a zero not crossing strictly upward.

At \(s=0\) the constant coefficient vanishes, and \(1/\Gamma(a-n)<0\), since \(a-n\in(-2m+1,-2m+2)\). Therefore a sufficiently small fixed \(z>0\) gives a negative value, which persists for all sufficiently small \(s>0\). At \(s=s_0(a)\) we have strict positivity for all \(z\ge0\) by the analytic exclusions in §1 (including \(F(a,s_0,0)>0\)); uniform positivity on the compact interval \([0,T^a]\) and the large-\(w\) certificate exclude negative values for all sufficiently nearby \(s\) below \(s_0\).

Let \(s_m(a)\) be the supremum of parameters in \((0,s_0(a))\) admitting a negative value at positive \(z\). The preceding arguments show \(0<s_m<s_0\), and the negative-witness set is exactly the initial open interval \((0,s_m)\). At \(s_m\), continuity excludes negative values; choose negative witnesses tending in parameter to \(s_m\) and extract a convergent subsequence of their \(z\)-coordinates in the compact interval. Its limit is a zero, with \(z>0\) because the constant coefficient is positive at \(s_m\). For \(s>s_m\), even a zero is impossible: its strictly positive parameter derivative would supply a negative witness at a slightly smaller \(s>s_m\). This proves the claimed unique transition. The signed-cut critical point analysis in §1 gives exactly the stated multiplicities.

At the double root the time second derivative of the positive-normalized function \(1-B\) is strictly positive, hence \(F_{zz}>0\) after transferring by the nonzero derivative of \(z=t^a\) and the positive normalization (first derivatives vanish at the root). Also \(F_s>0\) by the certificate. The Jacobian of \((F,F_z)\) in \((s,z)\) has determinant \(F_s F_{zz}>0\). Joint real analyticity and the implicit function theorem give real-analytic local threshold and double-root branch, agreeing globally by uniqueness. Taylor expansion or analytic implicit-function rescaling at a nondegenerate double root gives
\[
z_\pm(s)=z_*\pm\sqrt{2F_s/F_{zz}}\sqrt{s_m-s}+O(s_m-s).
\]
All statements hold for every \(1<a<2\); the closed order rectangle is used only for the sign certificate, not to assert the signed-cut formula at the endpoints. QED.

## Scope

Together with A114's \(m=1\) result, this establishes the first nine complete finite intervals for all interior orders. The large-index theorem gives all sufficiently large m for each fixed order, uniformly on compact order subsets, but its cutoff is not explicit or uniform up to the two endpoints. Hence these results **do not yet establish the global classification for every m and a**. They substantially narrow the remaining issue. No new Verified-original count is proposed. Please independently review the analytic cut and coefficient reductions, tail bound, interval backend, and complete rectangle coverage, and distinguish mathematical acceptance from the pending CI replay.
