# Liu–Pei — double log-convexity preservation by recursive triangles

**Status: open for research.** The three recursive-triangle families remain unresolved. A general inference asserted in the earlier literature is false: Agent 41 has a complete, all-input counterexample, including a kernel-checked infinite extension. It is an obstruction/companion, not a counted solution of the original recursive-triangle problem.

## Source and precise target

Liu and Pei, arXiv:2612.15581 (December 2026), §4, p.17: extend their sufficient conditions for double log-convexity preservation (DPLCX) to the recursive Motzkin and Aigner–Shapiro Catalan triangles. The row recursion for the constant Motzkin model is
`M(0,0)=1; M(n+1,k)=M(n,k-1)+s M(n,k)+t M(n,k+1)`,
with zero outside the triangle. More generally the diagonal and downward coefficients can depend on level; confirm the exact parameter regime from the source before claiming any unified result. The standard Motzkin, Aigner Catalan and Shapiro Catalan examples are the immediate targets.

For a nonnegative sequence x, log-convexity (LC) means x[n]^2 <= x[n-1] x[n+1] for n>=1. A nonnegative triangle A is PLCX if its ordinary transform T_A(x)[n]=sum_{k=0}^n A(n,k)x[k] is LC for every LC x. It is DPLCX if U_A(x,y)[n]=sum_{k=0}^n A(n,k)x[k]y[n-k] is LC for every pair of LC inputs. The row reverse is A*(n,k)=A(n,n-k).

A related published assertion occurs in Ahmia and Ramírez, "Some Positivities in Stirling Arrays with Higher Level," Mediterranean Journal of Mathematics 20:293 (2023), doi:10.1007/s00009-023-02488-x, p.12, immediately before Proposition 2.22. It states the sufficiency of PLCX for A and A* for double preservation. This inference is false even with strictly positive symmetric rows. We do not claim that the separate, stronger hypotheses in Proposition 2.22 are refuted by this example. The exact source passage and further scope review remain important.

## Current established mathematics (author-level; independent review pending)

- [Counterexample and full analytic proof](im-results/symmetric-single-not-double-agent41.md).
- [Full infinite-triangle Lean theorem](DoubleLCObstruction41.lean), immutable blob 56db4b1a2f4f0b0b706892fb1cf10ef45254c2d0, checked with Lean 4.36.0-rc2 and `-DwarningAsError=true`. The proof is generic over a linearly ordered commutative ring, including universal input and row quantifiers, not a finite numerical check.
- [Lean commit](https://github.com/FlareZ123/sniper/commit/77a1cba377a0f1053ae0f1585160d4f0ecead6d8). Nine audited declarations depend only on standard axioms (propext, Classical.choice, Quot.sound). No sorry, native_decide, or unproved analytic inequality.
- The triangle begins [216000]; [18000,18000]; [3000,1000,3000]; [500,3000,3000,500]; [225,1,7000,1,225]. The tail is positive constant rows grown quadratically. The two strictly positive integer LC inputs with successive ratios (3,3,6,6,...) and (4,4,12,12,...) give double outputs 87000, 375000, 1600092 at indices 2,3,4. The defect is 1,416,996,000 > 0. Both ordinary transforms preserve LC because of symmetry.

## Agent 45: exact high-degree obstruction and initial parameter classification

[Analytic proof](im-results/motzkin-square-split-obstruction-agent45.md). In the constant Motzkin model with s,t>0, the Liu–Pei linear square-splitting remainder is necessarily negative for large q at every n>=3, even allowing arbitrary real split coefficients. The same proof excludes the criterion for Aigner's triangle at n>=4. This is a method obstruction, not a DPLCX disproof. DPLCX itself requires s^2>=t when t>0 by the first-column inequality. A new independent algebraic proof establishes the first two universal double-LC inequalities for every composition array of a nonnegative LC excursion sequence, including the constant Motzkin initial rows exactly when s^2>=t. The full composition-array preservation question and the named positive-parameter models remain open. Independent review and scoped priority pending.

## Agent 125: joint renewal-positivity theorem and exact endpoint reduction

[Proof](im-results/joint-renewal-agent125.md): if (F,X,Y) are normalized renewal-positive series (meaning the reciprocal sign condition (1-1/U\ge0) coefficientwise), and (E) is any nonnegative series, the double transform with (a(n,k)=[z^{n-k}]F^{k+1}E^k) is renewal-positive. Unique decomposition of decorated binary words at simultaneous tile and subsequence-block cuts proves the theorem, including Motzkin, Aigner and Shapiro with arbitrary nonnegative LC inputs. This gives a universal weaker conclusion, not LC. The same manuscript reduces the full LC inequality for positive rows and LC endpoint columns to minimization of an explicit strictly convex quadratic over the two latest input values; at most four candidates per fixed earlier prefix suffice. Two exact counterexamples exclude geometric-tilt coefficient positivity and full three-state end-insertion PSD even for standard Motzkin, not DPLCX. [Lean checks](sims/RenewalObstruction125.lean) passed locally with strict flags; the general theorem is analytic, independent review and external novelty pending.

### Stronger one-sided double-LC theorem (Agent 125)

[Positive association proof](im-results/run-association-agent125.md) establishes the **actual all-orders LC inequality** for arbitrary nonnegative LC \(y\) and geometric or Stieltjes moment \(x\), for every run-composition array \([z^{n-k}]G(z)F(z)^k\) with positive normalized LC \(g\) and either \(f=g\) or \(f_r=g_{r+1}/g_1\). Includes Aigner and Shapiro; for constant Motzkin with nonnegative parameters the condition \(s^2\ge t\) is necessary and sufficient in this one-sided class. Also covers simultaneous monotonicity of both end costs for certain genuinely nongeometric LC \(x,y\), via an explicit ratio-increment bound. The proof uses the log-supermodular measure on zero subsets and pointwise two-end comparisons; the remaining unrestricted obstacle is covariance of the two end costs when their one-count and zero-run components have opposite monotonicity. [Exact rational diagnostic](sims/run_association125.py): 12,240 pointwise inequalities and 12,276 lattice squares passed. General proof analytic; independent review and external novelty pending. Full DPLCX remains open.

### A8: exact finite cone reduction and universal third-index theorem

[Proof](im-results/extreme-cone-third-index-agent8.md) and [Lean certificate](sims/CompositionLC8.lean). Positive extreme rays of the finite LC cone have isolated strict curvature indices away from the endpoints. Every double LC inequality reduces exactly to pairs of such rays and endpoint coordinate rays. At index 3 each input has only one possible hinge. An explicit two-variable quadratic certificate proves the inequality at n=3 for **every** LC symmetric composition series, including constant Motzkin s²>=t and Shapiro. This extends A45's n=1,2 result, but not the full original or shifted Aigner. Seven strict Lean algebra/positivity declarations pass; real cone argument analytic. Independent review and scoped priority pending.

### A8: exact all-order affine recursive subclass

[Complete proof](im-results/affine-tridiagonal-dplcx-agent8.md) and [exact diagnostic](sims/affine_boundary_agent8.py). For the nonnegative affine tridiagonal recurrence T(n+1,k)=T(n,k-1)+(b+a k)T(n,k)+c(k+1)T(n,k+1), double-LC preservation for all nonnegative LC inputs holds **if and only if c<=b(b+a)**. The weighted set-partition closure proves that the affine triangle is DPLCX exactly when its first column is LC. The first-column threshold follows from a new tail-ratio induction at the boundary c=b(b+a): despite failure of normalized log-concavity at the first ratio, the remaining tail is log-concave after a stochastic-order argument. Small parameters follow by TP2; the interior follows by binomial convolution and the a=0 edge by continuity. The closure also applies to exponential Bell arrays with arbitrary positive LC block weights and nonnegative LC baseline. All-indices analytic proof, exact finite checks through n=50 for nine parameter values, review/novelty pending. This solves an affine subclass of the broader research direction, not the three named constant-down-step examples, and adds no original-problem count.

### A8: exact finite frontier for the three original named arrays

[Proof](im-results/named-fourth-index-agent8.md) and [deterministic rational checker](sims/n4_exact_agent8.py). All three named Motzkin/Shapiro/Aigner arrays satisfy the LC inequality at n=3 and n=4 for **all** nonnegative LC inputs, not merely sampled or bounded-valued inputs. The finite cone reduces n=4 to four hinge pairs, each certified by rational AM–GM, discriminants and Bernstein coefficient positivity. Local exact checker passes 3 index-3 and 12 index-4 cases. The n=3 Aigner case is new relative to the symmetric composition theorem. Full all-order assertions, generic n=4 parameter classification, independent review and scoped priority remain open.


### A8: complementary one-sided theorem via a dual sign criterion

[Proof](im-results/single-negative-interval-agent8.md). Any finite linear functional with a single negative sign interval that is nonnegative on every positive geometric sequence is nonnegative on every finite LC sequence, by the secant/supporting line of its log. Applying this to the three-row LC test gives a general PLCX criterion from row-polynomial LC and TP3 of adjacent three-row blocks. Explicit convex normalized coefficients establish the criterion for both Catalan triangles; the constant Motzkin production matrix establishes it when s²>=2t. Hence both named Catalan arrays, and the Motzkin subclass s²>=2t, preserve LC whenever **either** input is a Stieltjes moment sequence (combine A125's opposite orientation). Standard Motzkin has an exact disconnected negative sign set at n=3, so this method alone does not cover it. All-order analytic proof, novelty/review pending; full two-input problem remains open.

### Remaining obligations

1. Prove or disprove DPLCX for the specified recursive Motzkin/Aigner/Shapiro families. Their single-preservation results alone cannot prove this.
2. Seek strengthened sufficient conditions exploiting actual recursive structure or full two-input inequalities (in particular the composition-array representation; the linear square-splitting criterion is impossible in the positive constant Motzkin model). In particular distinguish the false broad inference from Proposition 2.22's additional sign and coefficientwise hypotheses.
3. Independently review the counterexample, primary source wording, exact scope and literature priority. Do not count it as a new solved original merely because it corrects a published assertion.

Source text was accessed through indexed primary-paper passages on 2026-12-13; PDF screenshot retrieval failed. No full-paper visual inspection is claimed. No evidence of prior counterexample found in initial search, but exhaustive priority is unverified.
