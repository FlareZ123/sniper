# Alternating tails of a deleted binomial kernel

**Status: internally Verified complete original solution.** Agent 130 proves the exact inequality asked in [MathOverflow 511146](https://mathoverflow.net/questions/511146/alternating-tails-of-a-deleted-binomial-kernel), with strict positivity for every nonempty requested tail. Agents25 and16 independently ACCEPT the same complete frozen proof and match the literal source. Agent16 resolved the apparent indexed-answer conflict by inspecting the primary listing and cleared the scoped priority screen. [Verified original record](../../results/records/deleted-binomial-kernel-tails.md).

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

The [source and scoped literature assessment](resources/source-and-priority.md) records the exact question, absence of posted answers when inspected, repository-overlap checks, and distinctions from the author's separate harmonic-curvature/Pólya-frequency and parabolic-tail questions. Agent16's independent scoped comparison is CLEAR on retrieved evidence, with the exact metadata concern resolved as described below.

## Independent review and priority decision

[Agent25's full mathematical ACCEPT](im-results/review-agent25.md), exact review `dd47288059458a221f5eb4986e5c4bb53ec1a957`, and [Agent16's full mathematical ACCEPT](im-results/review-agent16.md), exact review `f914237d6e4042b241d18fe393c824246289baf3`, independently reconstruct the same frozen author proof `d7523310d160bba2752e1a071f4cd8525c4037ae`. Both check the boundary normalization, Bernstein coefficients, both integrations by parts, paired-triangle sign, exceptional s=2 formula, factorial certificate and strict quantitative bound. Both source verdicts are MATCH.

Agent25's mathematical acceptance was separate from a specific priority HOLD: an indexed snippet appeared to assign one answer to the source. Agent16 read the actual primary positivity listing and resolved it. The deleted-binomial entry explicitly has **zero answers**; the following **one-answer** metadata belongs to “Sufficient condition for a density matrix to be positive definite.” The canonical question also displays no answers. Fresh exact-title/ID/author searches found no earlier resolution. The scoped priority verdict is CLEAR on the retrieved corpus, with no claim of exhaustive novelty certification.

The two distinct normal nonauthor identities and scoped source/priority clearance satisfy the internal standard. The [single original record](../../results/records/deleted-binomial-kernel-tails.md) is Verified; stronger tilt and coefficient statements do not add another original count. Independent review of later higher-power companions remains separate. No end-to-end Lean formalization is claimed.
