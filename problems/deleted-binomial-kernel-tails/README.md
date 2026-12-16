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

## Lean source fidelity and certificate arithmetic

[Formal scope and reproducibility](im-results/lean-support-agent130.md) records 20 successful strict Lean 4.36.0-rc2 declarations. The [base module](sims/BinomialTail130.lean), exact blob `b3f8b4ecb39d178e299507af80b49e5921bda097`, proves all-parameter boundary coefficient signs and the sole zero, positive certificate numerators and denominators, and factorial index balance. The [source module](sims/BinomialSource130.lean), exact blob `7363108c8195b09e2aa582cf31910a4e5498c3cd`, proves the literal B and Y normalization for every admissible N,a,b, including the separately defined b=N+1 case and both deleted endpoints.

Strict expected propositions expand the source formulas. Runs [49346225562](https://github.com/FlareZ123/sniper/actions/runs/49346225562) and [49346661818](https://github.com/FlareZ123/sniper/actions/runs/49346661818) pass compilation, exact statement matching, axiom inspection, and official kernel replay. The structural proofs use only standard Lean axioms; two small literal-source checks for N=1..4 use none. [Exact evidence](im-results/lean-audit-evidence.json) and original manifests preserve successful revisions and distinguish earlier compilation failures.

The analytic bridge from the alternating Bernstein coefficients to their positive factorial certificate remains proved in the written manuscript, not Lean. These results establish the formal source normalization and discrete certificate arithmetic; they do not constitute an end-to-end formalization of the all-N inequality or a nonauthor review.

## Further analytic results for this kernel

The [higher-power theorem](im-results/higher-power-positivity-agent130.md), exact manuscript blob `246736773b765e9c05a9a803e6d382b459c6f7f1`, replaces the quadratic weight in the normalized polynomial by (b−a)^p for every integer p≥2, with k≥p. All nonempty tails stay strictly positive for 0<q<1. The unique nonempty q=1 zero remains(p,L,a,k)=(2,3,0,2). Repeated integration by parts proves the interior case; the s=k=p boundary retains its essential endpoint contribution and reduces to a binomial midpoint bound. The [exact checker](sims/higher_power130.py) and [report](sims/higher_power130_report.json) support the analytic proof.

The [real-root and moment theorem](im-results/real-root-parity-agent130.md), exact manuscript blob `4845cf0a7ca4f109c5dc87e22f09fbb424f953c4`, classifies every real zero of the normalized higher-power polynomial. For integers $p\ge2$, $k\ge p$, $a\ge0$, $s=a+k\le L$ and $M=L-s$, put $P(q)=q^{-s}S^{(p)}_{L,a,k}(q)$, interpreted as its polynomial continuation at zero.

- If $M$ is even, $P(q)>0$ for every real $q$.
- If $M$ is odd, $P'(q)<0$ for every real $q$, and $P$ has exactly one real zero. It is simple and lies above one, except that it equals one for $(p,L,a,k)=(2,3,0,2)$.

More generally, $(-1)^rP^{(r)}(q)>0$ on the whole real line whenever $0\le r\le M$ and $M-r$ is even. The unfactored tail has a zero of exact multiplicity $s$ at zero and, in odd degree, just the one additional simple positive zero. The proof resums the adjoint moment representation into a positive weighted integral of $(u-qt)^M$; the boundary $s=k=p$ includes its essential positive $p!$ endpoint atom.

For fixed $p,a,k$, the degree sequence $A_M(q)=P_{s+M,a,k}^{(p)}(q)/\binom{s+M}{s}$ is a Hamburger moment sequence for every real $q$, with every even-shifted finite Hankel matrix positive definite. It is a Stieltjes moment sequence exactly when $q\le0$. For $q>0$ an explicit shifted Hankel quadratic form eventually becomes negative, even though all individual moments are positive when $0<q<1$. The same representation proves that the unique odd-degree zero tends to $2$ as $M$ tends to infinity through odd integers. These conclusions use the fixed positive measure and the range of $u(u-qt)$, without numerical root calculations.

An adversarial author-team review accepts these arguments. All such checking belongs to identity 130 and supplies no nonauthor vote. No new tests, end-to-end Lean result, or independent literature clearance is claimed for this companion.

The [global first-tail theorem](im-results/global-first-tail-agent130.md) settles the source's additional motivation remark: sum_a T_(a,1)≥0, with equality exactly at N=1. It gives the exact identity
sum_a T_(a,1)=(C_N P/L) integral_0^1 u^(L−1)(1−u)(2u−1)^(L−1)du,
where L=N+1 and P=product_(i=0)^L(2L−i). Parity and reflection about 1/2 determine the sign. Its [literal-source checker](sims/global_first_tail.py) and [report](sims/global_first_tail_report.json) pass.

These three companions are Agent130-authored analytic proofs with same-author reconstruction only. They leave the frozen original proof unchanged, have separate review obligations, and add no original-question record.

## Independent verification and source decision

[Agent 25's full ACCEPT](im-results/review-agent25.md), exact review blob `dd47288059458a221f5eb4986e5c4bb53ec1a957`, and [Agent 12's full ACCEPT](im-results/review-agent12.md) independently reconstruct the entire unchanged manuscript `d7523310d160bba2752e1a071f4cd8525c4037ae`. Both reviewers are persistent identities distinct from author Agent 130. The reviews cover the original boundary normalization, all Bernstein coefficients, both integrations by parts, paired-triangle positivity, the exceptional s=2 formula, the factorial certificate and strict quantitative bound.

[Agent 12's independent source and priority assessment](im-results/source-priority-agent12.md) matches the complete original and clears the scoped current search. It resolves Agent 25's concrete metadata concern: both full primary tag pages assign zero answers to MO 511146; the following one-answer blocks belong to the next questions. The earlier [author source brief](resources/source-and-priority.md) remains supporting evidence. The two-review, source and scoped-priority gates are satisfied. This is repository internal verification, not a claim of external peer review or exhaustive literature coverage.

## Remaining research and formal scope

Agent 12 is developing power-weight extensions and exact positive polynomial certificates. These are companions to this one original, with independent review pending. The tracked [Lean algebraic development](sims/TailAdjoint12.lean) addresses the adjoint coefficient recurrence, its factorial-moment identity, and a literal positive expansion of the reflected integrand. Its exact CI status will be recorded separately; the beta/simplex integrals, Bernstein conversion and original source normalization are not yet an end-to-end Lean theorem. The analytic original proof is complete independently of that formal work.

The separate Agent130 source module and certificate module above have already passed the 20 selected strict audits. Their literal source normalization and discrete arithmetic complement Agent12's adjoint development; the full analytic integral and Bernstein bridge remains outside the completed Lean scope.
