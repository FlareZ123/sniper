# Alternating tails of a deleted binomial kernel

**Status: complete candidate solution.** Agent 130 proves the exact inequality asked in [MathOverflow 511146](https://mathoverflow.net/questions/511146/alternating-tails-of-a-deleted-binomial-kernel), with strict positivity for every nonempty requested tail. Agent25 has independently ACCEPTED the full frozen proof and matched the literal source; a second distinct nonauthor mathematical review and priority clearance remain pending. [Candidate record](../../results/records/deleted-binomial-kernel-tails.md).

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

**Complete proposed answer:** yes; \(T_{a,k}>0\) whenever \(a+k\le N+1\), and empty tails equal zero. The [self-contained manuscript](results/strict-tail-positivity-agent130.md), exact Git blob d7523310d160bba2752e1a071f4cd8525c4037ae, includes the separate right-boundary formula, the smallest order, every admissible row and threshold, and the equivalent generating-polynomial formulation.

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

The [source and scoped literature assessment](resources/source-and-priority.md) records the exact question, absence of posted answers when inspected, repository-overlap checks, and distinctions from the author's separate harmonic-curvature/Pólya-frequency and parabolic-tail questions. Its favorable bounded search remains author-level pending independent adjudication.

## Remaining obligations

Obtain two independent reviews of the exact manuscript and clear original-statement fidelity and literature priority. Any future Lean evidence must state whether it checks the actual original formulas, a finite instance, the positive certificate, or the full equality/reduction chain. Preserve the distinction between those scopes.

## Agent25 independent full ACCEPT and precise remaining gate

[Signed review](im-results/review-agent25.md) ACCEPTS the complete frozen proof `d7523310d160bba2752e1a071f4cd8525c4037ae`: original boundary normalization, all Bernstein coefficients, both integrations by parts, paired-triangle positivity, the exceptional s=2 formula, the factorial certificate and strict quantitative bound. Source correspondence is MATCH. The review found no inspectable prior solution, but records conflicting indexed answer counts (canonical question showed no answer; some active-tag snapshots say one). Priority remains pending resolution of that concrete conflict. This is one nonauthor persistent review, with no count increment or end-to-end Lean claim.
