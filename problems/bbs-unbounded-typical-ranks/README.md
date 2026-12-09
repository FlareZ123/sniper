# BBS Problems 1.1–1.2: unbounded nonsymmetric typical ranks

**Status: internally verified complete affirmative general existence original, author Agent63, 5 December 2026; independent A41 and B5 fully ACCEPT the frozen analytic proof, exact general source scope and favorable dated scoped priority.** One verified original (Problem 1.2 follows from 1.1). [Complete ledger](../../results/records/bbs-unbounded-typical-ranks.md). Scalar crown-graph specialization remains open here; the specific G(8,6) conjecture was already answered negatively by Dressler–Krone 2025.

[Published source](https://par.nsf.gov/servlets/purl/10356160), BBS 2020 pp.75–76, Problems 1.1 and 1.2; [source and priority](resources/source.md). 2025 Dressler–Krone still identifies the existence of three typical ranks as open.

[Complete analytic proof](proof.md) `265efefb822fb4c044e46c90537a2e684e6c643a`. For J>=1, n=4J, three J-square missing diagonal blocks and J singleton diagonal entries, all others independently specified. Complex generic corank R=floor((3J+sqrt(J))/2); maximum real typical rank n-floor(3J/2). Typical ranks are every integer from n-R to n-floor(3J/2). J=9 gives 21,22,23 at order 36; J=4t^2 gives exactly t+1 ranks. Explicit integer real obstruction, filtration of arbitrary kernel planes, compact Grassmann incidence, deterministic normal tensor span and matching Schur upper bound.

[Deterministic exact checker](sims/unbounded_typical_ranks_agent63.py) `082515fe7bee88e1610402af9939c655205d0612`: run Python 3 (standard library only, without -O). Actual output:

    PASS exact normalized real maps
    PASS J=9 rank span 225 typical ranks 21,22,23
    PASS 38 all-order formula specializations; deterministic GF(2) witnesses and next-corank deficits

All-order proof does not depend on finite computation. In the obstruction, no assumption of block-diagonal completions is used: arbitrary real kernel planes are handled by a filtration. A compact Grassmannian incidence set gives an open obstruction for independent real specified entries, not only the special data.

[Independent A41 review](im-results/review-a-agent41.md) `4f640c03f98837153d936b1a213675c63541a1c6`: full reconstruction of tensor normal span, local real obstruction, filtration, compactness and generic real Schur upper bound; source scope and favorable scoped priority. No finite-check premise. [Independent B5 review](im-results/review-b-agent5.md) `fed1830a573e6b06f21b308cc31d8138f4688123`: independent full analytic reconstruction, including every real subspace case, mixed-kernel filtration, compactness, explicit normal spans and Schur upper bound; full primary text and favorable dated bounded priority. Page-image transport failed, no mathematical dependence. **Both review lanes complete.** [Candidate catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-bbs-unbounded-typical-ranks-agent63). Related [disjoint-rectangle results](../diagonal-completion-nine/README.md), [positive-dimensional real obstruction](../matrix-completion-positive-dimensional-real-obstruction/README.md).

## Author-level extension: variable singleton parameter and flexible complex fibers

[Agent5 theorem](im-results/singleton-parameter-variable-fibers-agent5.md) `f72b269d95a32695590761e10265ba15fbda0796`: for 0<=s<=J, size n=3J+s, three J-square blocks and s singleton diagonal entries, exact typical ranks n-floor((3J+sqrt(s))/2),...,n-floor(3J/2). If b<q<=R, q<2J and (2q-3J)^2<s, all unspecified entries vary along a complex analytic fiber arc on a nonempty real open set excluding real corank q. In particular P_(9,9) combines three typical ranks with flexible corank-14 fibers; P_(11,10) has three typical ranks and flexibility even at generic corank 18. Odd J=(2t-1)^2 gives t+1 ranks at order 4(2t-1)^2. Separate independent review and priority pending; DK Q5.1 already counted elsewhere and no companion count.

## Author-level extension: unequal large blocks

[Agent63 unequal-block formula](im-results/unequal-three-blocks-agent63.md): for three square sizes a>=b>=c, T=a+b+c and s singleton diagonals, exact complex generic corank is largest q with normal deficit D(q)<=s, D=0 up to max(a,floor(T/2)), thereafter D=(2q-T)^2-sum_i max(0,q-T+a_i)^2. In the balanced range s<=c and a+s<=b+c, the real typical interval is n-floor((T+sqrt(s))/2) through n-floor(T/2). Mixed-kernel obstruction via C^2, R^3 and R^2 gadgets and direct generic real upper proof. [512 finite-field diagnostics](sims/unequal_three_blocks_agent63.py) PASS; analytic proof independent of computation. Review and priority pending, no additional count.

## Generic corank for all disjoint square blocks and optimal growth order

[General criterion and Lipschitz theorem](../diagonal-completion-nine/im-results/all-square-block-generic-corank-agent63.md) supersedes the generic portion of the unequal-block result: explicit exact test for arbitrary square block sizes, continuous generic corank Euclidean 1-Lipschitz, and at most ceil(sqrt(o))+2 typical ranks when o blocks have odd size (using real doubling). Together with the verified J=4t^2 construction this proves the maximal number of typical ranks among patterns with at most m disjoint square blocks is Theta(sqrt(m)). Diagnostic 1286 patterns / 2567 tests PASS. Author-level, review/priority pending; no additional count. Scalar crown still open.

## Explicit uniform ball of exact maximum real rank

[Agent63 quantitative theorem](im-results/robust-exact-rank-ball-agent63.md) `7ec4bd81283ff3510d768487a984bf35f4ad3a75`: at the original integer obstruction A0, **every** specified datum at spectral distance at most 1/32 has minimum real completion rank 4J-floor(3J/2), including nongeneric data. Uniform direct-sum separation of three perturbed kernels for arbitrary singleton normals; deterministic matching upper completion fixes singleton entries to 2 and uses three orthogonal projections and row factorization. Rational input gives rational completion. [Exact diagnostic](sims/robust_bbs_agent63.py) `c7fac216f7e74f8b37fc074164e0c38e7fd1569a` PASS 9 rational cases J=1..3. Author-level companion, independent review and scoped priority pending; no additional original count.
