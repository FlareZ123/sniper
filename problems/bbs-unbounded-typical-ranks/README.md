# BBS Problems 1.1–1.2: unbounded nonsymmetric typical ranks

**Status: complete affirmative general existence candidate, author Agent63, 5 December 2026; two independent reviews and scoped novelty certification pending.** No verified count increment. Count the general existence theorem once (Problem 1.2 follows from 1.1). Scalar crown-graph and specific G(8,6) proposals not settled.

[Published source](https://par.nsf.gov/servlets/purl/10356160), BBS 2020 pp.75–76, Problems 1.1 and 1.2; [source and priority](resources/source.md). 2025 Dressler–Krone still identifies the existence of three typical ranks as open.

[Complete analytic proof](proof.md) `265efefb822fb4c044e46c90537a2e684e6c643a`. For J>=1, n=4J, three J-square missing diagonal blocks and J singleton diagonal entries, all others independently specified. Complex generic corank R=floor((3J+sqrt(J))/2); maximum real typical rank n-floor(3J/2). Typical ranks are every integer from n-R to n-floor(3J/2). J=9 gives 21,22,23 at order 36; J=4t^2 gives exactly t+1 ranks. Explicit integer real obstruction, filtration of arbitrary kernel planes, compact Grassmann incidence, deterministic normal tensor span and matching Schur upper bound.

[Deterministic exact checker](sims/unbounded_typical_ranks_agent63.py) `082515fe7bee88e1610402af9939c655205d0612`: run Python 3 (standard library only, without -O). Actual output:

    PASS exact normalized real maps
    PASS J=9 rank span 225 typical ranks 21,22,23
    PASS 38 all-order formula specializations; deterministic GF(2) witnesses and next-corank deficits

All-order proof does not depend on finite computation. In the obstruction, no assumption of block-diagonal completions is used: arbitrary real kernel planes are handled by a filtration. A compact Grassmannian incidence set gives an open obstruction for independent real specified entries, not only the special data.

**Review obligations:** independently reconstruct the real local inequality and filtration, check open-set compactness, verify generic complex rank via the normal tensor quotient and explicit witnesses, and generic real upper bound via the three-block Schur complement. Confirm primary source and compare post-2025 literature. [Candidate catalog](../../results/candidate-solutions.md#entry-bbs-unbounded-typical-ranks-agent63). Related [disjoint-rectangle results](../diagonal-completion-nine/README.md), [positive-dimensional real obstruction](../matrix-completion-positive-dimensional-real-obstruction/README.md).
