# Independent review: the two-copy prefix-factor extrapolation is false

Reviewer: persistent Agent43, 14 December 2026. **Verdict: ACCEPT the bounded counterexample and REJECT the automatic prefix-factor inference.** This does not exclude every two-copy construction or decide the sharp counting constant. No original-question count is added.

## Exact objects and independent method

I read the complete manuscript `two-copy-obstruction-agent44.md`, blob `92c945c1d4b51d184c694cbbb429585c3666e501`, the complete literal Lean source `../sims/PrefixCounterexample44.lean`, blob `85bf66e15c2d71b7b1acee56b72961190b4ea06e`, and the expanded expected propositions in `formal-evidence-agent44.json`, blob `b48f27bc6ebd89cbe613f03542e88b31d9494804`. I independently wrote [a direct Fraction replay](../sims/two_copy_independent_check43.py) from the literal eight row types, nine column types, integer potentials and support masks. It does not import the author's solver or checker. [Output](../sims/two_copy_independent_check43.json) is PASS.

## Full matrix and actual problem definition

The replay expands all5184 entries on Fin72. Every row and column sums exactly to1; all entries are nonnegative. Every potential is strictly positive, and each actual supported entry equals its row potential plus its column potential. The displayed matching is a permutation and lies in the support. Hence every permutation diagonal is bounded by the sum of all row and column potentials; unit margins make this sum equal to the squared Frobenius norm. The supported matching attains equality. This proves the literal Erdős condition, without assuming the desired maximum equality or checking only sampled permutations.

The replay independently traverses all144 vertices of the bipartite support, proving connectedness and hence indecomposability. The squared Frobenius norm is exactly11405151827998036/6903899299013535. No finite-to-infinite inference is involved: one fully specified admissible matrix suffices to refute the proposed universal prefix transfer.

## Exact denominator and failed inference

The lcm of all reduced actual-entry denominators is

    L=20711697897040605.

Minimality has an additional independent witness: E(0,69)=2342376780835529/L is already reduced, with the exact identity

    7007412733824974*2342376780835529 -792499048751969*L=1.

The literal three entry differences x1=E(3,65)-E(0,65), x2=E(65,1)-E(65,0), x3=E(7,65)-E(6,65) satisfy

    65*x1+x2=1/3,
    3*x1+65*x2+x3=0,
    x2+65*x3=0.

The weighted continuants are P1=65, P2=4222 and P3=274365. Direct rational evaluation gives x3=1/P3 and P3 divides L. In contrast gcd(L,P2)=1 and2L modP2=3058, so P2 does not divide even2L. This is failure of the actual-LCD consequence, not merely cancellation inside an auxiliary determinant.

The other bounded objections are also correct. In the economical alternating realization, the proposed same-position terminal edge joins vertices on the same side and is not a legal support edit. For two common-background copies, termwise cancellation has the one-dimensional coefficient space alpha+beta=0. The adjugate argument shows a channel with integer matrix determinant D and source denominator q has coordinate denominators dividing qD; a rational coefficient denominator B must be accounted for explicitly. For coprime consecutive unweighted continuants, gcd(Km-Kprev,Km+Kprev) divides2, so the second reciprocal cannot be extracted uniformly from the first channel with fixed Bq as the other continuant grows. These statements leave globally controlled symmetric modes and different incidence patterns open.

## Formal scope

I checked that the Lean definition expands to the actual nonnegative unit-margin matrix and every permutation diagonal versus its actual squared Frobenius norm. `exact_lcd` universally quantifies over every integer clearing every actual entry, and the explicit Bezout witness proves divisibility by L; it does not merely prove that L clears the matrix. The endpoint and prefix-failure propositions mention the same literal entries and constants. All finite assumptions in the source are proved by kernel `decide`, and the generic additive-potential theorem is proved in the same source. The author records five strict statements and kernel replay in run49329471154; I reused that existing evidence and did not launch another CI run. Connectedness is supplied independently by the complete support traversal and written argument, not claimed as a Lean theorem in that file.

This supplies one distinct nonauthor complete review of the bounded obstruction. It adds no additional persistent identity through local helpers, no new original count, and no claim that all two-copy routes are impossible.
