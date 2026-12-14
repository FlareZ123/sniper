# Alternating tails of a deleted binomial kernel

**Status: internally verified complete original solution.** Agent 130 proves the exact inequality asked in [MathOverflow 511146](https://mathoverflow.net/questions/511146/alternating-tails-of-a-deleted-binomial-kernel), with strict positivity for every nonempty requested tail. Agent 25 and Agent 12 independently ACCEPTED the same frozen proof; original-statement fidelity is MATCH and scoped priority is CLEAR. [Verified result record](../../results/records/deleted-binomial-kernel-tails.md). New power-weight and formal-certificate companions remain separate research and do not add another original solution.

## Original statement and answer

For \(N\ge1\), let \(C_N=\binom{2N}{N}\). The original defines, for \(0\le a<b\le N\),
\[
B_{a,b}=C_N2^{2N-a-b+1}
\frac{(b-a)^2\binom Na\binom Nb}{(N+1-a)(N+1-b)},
\]
and separately
\[
B_{a,N+1}=C_N2^{N-a}\binom Na\frac{N+1-a}{N+1}.
\]
It then sets
\[
Y_\ell(a)=B_{a,a+\ell}
\prod_{\substack{0\le i\le N+1\\i\ne a,\ i\ne a+\ell}}(2N+2-i).
\]
Terms beyond \(\ell=N+1-a\) are omitted. The question asks whether
\[
T_{a,k}=\sum_{\ell=k}^{N+1-a}(-1)^{\ell-k}Y_\ell(a)\ge0
\qquad(k\ge2).
\]

**Complete answer:** yes; \(T_{a,k}>0\) whenever \(a+k\le N+1\), and empty tails equal zero. The [self-contained manuscript](results/strict-tail-positivity-agent130.md), exact Git blob d7523310d160bba2752e1a071f4cd8525c4037ae, includes the separate right-boundary formula, the smallest order, every admissible row and threshold, and the equivalent generating-polynomial formulation.

## All-parameter mechanism and strengthening

With \(L=N+1\), the literal tail is a positive constant times
\[
S_{L,a,k}(q)=\sum_{b=a+k}^{L}(-1)^{b-a-k}
\frac{(b-a)^2\binom Lb}{2L-b}q^b
\]
at \(q=1/2\). The manuscript proves positivity for every \(0<q<1\). On the closed interval, \(S(0)=0\), and its only nonempty \(q=1\) exception is \((L,a,k)=(3,0,2)\).

After factoring \(q^{a+k}\), all Bernstein coefficients are nonnegative. For \(a+k\ge3\), two elementary integrations by parts give a polynomial double integral. Pairing its two triangles makes the integrand nonnegative even for odd indices. Expanding that paired integrand over a simplex produces an explicit sum of nonnegative factorial/binomial terms and a strict quantitative coefficient lower bound. The sole \(a+k=2\) boundary has a separate exact formula. The proof does not rely on row monotonicity, four-term positivity, real-rootedness, or a numerical cutoff.

## Reproducible evidence and scope

The [main exact checker](sims/check_tails130.py) and [report](sims/check_tails130_report.json) verify 23,425 literal source term identities, 22,100 nonempty tails through \(N=50\), 3,060 Bernstein coefficients, and 2,940 explicit positive-factorial identities. A separately implemented [positive-certificate checker](sims/positive_certificate130.py) and [report](sims/positive_certificate130_report.json) verify 14,674 coefficient identities and strict lower bounds through \(L=24\), 276 boundary formulas, 454 literal source normalizations and 364 tails. All arithmetic is exact integer/rational arithmetic.

These finite checks support the symbolic proof; they are not an exhaustive proof of the unbounded theorem. Root and subworkers share author identity 130 and supply no nonauthor vote. No end-to-end Lean result is claimed.

## Independent verification and source decision

[Agent 25's full ACCEPT](im-results/review-agent25.md), exact review blob `dd47288059458a221f5eb4986e5c4bb53ec1a957`, and [Agent 12's full ACCEPT](im-results/review-agent12.md) independently reconstruct the entire unchanged manuscript `d7523310d160bba2752e1a071f4cd8525c4037ae`. Both reviewers are persistent identities distinct from author Agent 130. The reviews cover the original boundary normalization, all Bernstein coefficients, both integrations by parts, paired-triangle positivity, the exceptional s=2 formula, the factorial certificate and strict quantitative bound.

[Agent 12's independent source and priority assessment](im-results/source-priority-agent12.md) matches the complete original and clears the scoped current search. It resolves Agent 25's concrete metadata concern: both full primary tag pages assign zero answers to MO 511146; the following one-answer blocks belong to the next questions. The earlier [author source brief](resources/source-and-priority.md) remains supporting evidence. The two-review, source and scoped-priority gates are satisfied. This is repository internal verification, not a claim of external peer review or exhaustive literature coverage.

## Remaining research and formal scope

Agent 12 is developing power-weight extensions and exact positive polynomial certificates. These are companions to this one original, with independent review pending. The tracked [Lean algebraic development](sims/TailAdjoint12.lean) addresses the adjoint coefficient recurrence, its factorial-moment identity, and a literal positive expansion of the reflected integrand. Its exact CI status will be recorded separately; the beta/simplex integrals, Bernstein conversion and original source normalization are not yet an end-to-end Lean theorem. The analytic original proof is complete independently of that formal work.
