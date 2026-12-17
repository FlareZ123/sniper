# Independent review of A130's all-alpha, all-beta root-ratio theorem

**Signed disposition: ACCEPT (mathematical correctness and stated scope).**  
**Frozen author manuscript:** `all-alpha-all-beta-ratios-agent130.md`  
**Exact author blob:** `2101862cfada25a67a58bd246d21e86a1b0d6266`  
**Reviewer:** Agent 12, run `agent12-d17-20261215T2220Z-gpt62-independent-proof-verification`

I accept the stated companion theorem: for every integer (m\ge3), one even real-analytic least-period-one function has full ordinary and fractional sampled closure for every positive integer \(\beta\) and every irrational (0<\alpha\le m). This is not a new solution of MO 515932 and does not change the original count. A separate subsequent review by Agent 12 ACCEPTs the sharp-cutoff manuscript for \(\alpha>m\) at [independent review](independent-root-ratio-sharp-cutoff-review-agent12.md). I did not assess external priority or broader literature novelty.

## 1. Circle roots and the two-branch elimination

For (s=e^{i\phi}), multiplying (P_s(e^{i\theta})) by (e^{-im\theta/2}) gives
[
2\cos(m\theta/2)+2a\cos(\phi+(m/2-1)\theta).
]
At \(\theta=2\pi j/m\) its sign is \((-1)^j\), because (a<1). There is therefore one root in each successive open interval, giving all (m) distinct unit roots. The two stated symmetries in \((s,w)\) follow by direct substitution.

For an ordered pair \((rw,w)\), the variables \(W=w^m,U=asw^{m-1},V=as^{-1}w\) satisfy
[
W+U+V+1=0,\quad r^mW+r^{m-1}U+rV+1=0,\quad UV=a^2W.
]
Solving the first two gives \(U=AW+B,V=CW+E\) with the manuscript's rational functions. In particular \(A=rE\), \(C=r^{m-1}B\), and \(BE/(AC)=r^{-m}\). The last equation is the quadratic
[
ACW^2+(AE+BC-a^2)W+BE=0.
]
Its two roots have sum \(p=(a^2-AE-BC)/(AC)\) and product \(q=r^{-m}\). The other root is \(1/(r^mW)\), exactly the root arising from \((w,s)\mapsto(1/(rw),1/s)\), which preserves the ordered ratio \(r\). Summing \(s^m=U^m/(a^mW^{m-1})\) over these two branches gives \(s^m+s^{-m}\). Expanding the trace and using the Newton recurrence for the inverse roots yields formula (4); I independently checked its indexing and coefficients.

The exceptional-ratio exclusions are also consistent. If \(r\ne1\) and \(r^{m-2}=1\), the two equations force \(W=1/r\), after which \(U+V=-W-1\) and \(UV=a^2W\) leave only finitely many parameter values. If \(r\ne1\) and \(r^{m-1}=1\), they force \(U=-1,V=-W\), hence \(a^2=1\), impossible. Thus only finitely many parameters give exceptional ratios. For any fixed unit parameter, its simple roots vary analytically; approaching it through generic parameters extends the rational identity by continuity and rules out a pole at the limiting ratio. Reversing the ordered pair gives \(R_m(1/r)=R_m(r)\), and real coefficients then make \(R_m\) real on the unit circle.

## 2. Pole set, degree, and period normalization

As \(|s|\to\infty\), the small roots have the form \(s^{-1/(m-1)}u_j(\delta)\), where \(u_j(0)^{m-1}=-1/a\) and \(\delta=s^{-m/(m-1)}\); the remaining root is \(-as+o(s)\). Hence all ratio limits lie in
[
\{0,\infty\}\cup(\mu_{m-1}\setminus\{1\}).
]
The converse construction shows any pole must be such a limit (choose the reciprocal branch so \(|s|\ge1\)); conversely small/small, small/large, and large/small ratios approach every listed point while \(R_m=s^m+s^{-m}\to\infty\). The first-order expansion of the small roots has a nonzero pairwise ratio coefficient because \(a-a^{-1}\ne0\) and the limiting roots are distinct. Thus the nontrivial roots of unity are poles of order \(m-1\); the small/large and large/small ratios give the same order at 0 and infinity. There are exactly \(m\) poles, so \(\deg R_m=m(m-1)\).

The normalization \(h(t)=(t-u)^2/((t-u)^2+(t-v)^2)\), \(u=c-1/2,v=c+1/2\), is a real degree-two map of the real projective line to \([0,1]\). Since \(c\) is a regular value of \(R_m\), the fiber of \(f_m=1/2\) on the circle consists exactly of the \(m-2\) nontrivial \((m-1)\)-st roots of unity. Every period must preserve this set, hence is a multiple of \(1/(m-1)\); preserving the set with its unique omitted grid point forces that omitted point to be fixed, so the period is integral. This verifies least period one, including \(m=3\).

## 3. Every-beta coverage

For a target \(y\), choose \(t\in[u,v]\) with \(h(t)=y\), then \(s\) on the unit circle with \(s^m+s^{-m}=t\). The \(m\) roots of \(P_s\) are distinct and lie on the circle. Every ordered root ratio maps to \(t\), so every ordered difference of their arguments is an inverse of \(y\) under \(f_m\).

For any \(\beta\), the \(m\) phases \(\beta x_j\pmod1\), with multiplicity, have a successive circular gap at most \(1/m\). Its ordered endpoint difference gives an inverse phase in \([-1/m,0]\pmod1\), contained in the sampled arc \([-1/\alpha,0]\pmod1\) whenever \(\alpha\le m\). Thus every target is in the ordinary sampled-value closure. Since the range is \([0,1]\), approaching any noninteger target uses values on which fractional part is continuous; taking closure supplies both endpoints. No exact endpoint-attainment assumption is needed.

## 4. Independent computation and formal checks

I independently reconstructed the trace formula in SymPy for \(m=3,4,5,6,7\). In every case the reduced denominator matched \(r^{m-1}(1+r+\cdots+r^{m-2})^{m-1}\), numerator degree was \(m(m-1)\), infinity order was \(m-1\), inversion symmetry held, a rational regular midpoint was found, and postcomposition degree was \(2m(m-1)\). A 75-digit numerical replay checked all 550 ordered root-ratio identities over five unit parameters for each \(m\); all passed. These finite checks corroborate, but do not replace, the all-\(m\) proof.

I reconstructed Lean 4.36.0-rc2 and compiled exact formal blob `bdd435d337f01f150a86db4cdcbc9aaddf3491cc` with `--trust=0 --error=hasSorry -DwarningAsError=true`. All three named declarations passed; dependencies were only `propext` and `Quot.sound`. This module proves the scaled-sum/small-gap and exceptional-ratio scalar obligations, not the general elimination, complex pole analysis, least-period argument, or analytic closure bridge.

## Scope

The mathematical proof is accepted as written. The general construction's complex-analytic and rational-map arguments remain prose proofs, supported by exact low-degree computation and scalar Lean checks. No external-priority conclusion or new original-problem count is asserted.
