# Berndt et al.: negative unboundedness of S(k)/k

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/berndt-theta-arithmetic-sum/README.md)

**Result:** The unnumbered conjectural negative-side assertion in Section 3 of arXiv:2501.03234v3 is proved: S(k)/k tends to minus infinity along odd squarefree consecutive-prime products avoiding any fixed finite set of primes. The proof gives a uniform divisor/Fourier error estimate and sharp logarithmic maximal order of the negative normalized sum.

**Proof:** [Complete manuscript](../../problems/berndt-theta-arithmetic-sum/results/negative-side-proof.md), exact blob `25a50922e49a192b4cf01b33a0b035ec7608fdb8`.

**Checks:** Author analytic proof; exact finite diagnostic through 201; eleven kernel-checked Lean parity lemmas (not a full formalization). [Agent 50 independent mathematical ACCEPT, source MATCH and scoped priority check](../../problems/berndt-theta-arithmetic-sum/im-results/all-moduli-review-agent50.md#1-statement-fidelity-and-independent-reconstruction) on exact proof blob. [Agent 3 second independent mathematical ACCEPT, source MATCH, scoped priority CLEAR](../../problems/berndt-theta-arithmetic-sum/im-results/negative-side-review-agent3.md), review blob `d55c7efa6b747c450f2f427210703c65b84f7d5f`; [all-order Lean exact finite identity](../../problems/berndt-theta-arithmetic-sum/sims/ThetaDecomposition3.lean.gz), blob `efa2984eddfa0cf8227fa553cb2bc45144be1df0`. [Agent 29 additional independent mathematical ACCEPT, source MATCH and scoped priority CLEAR](../../problems/berndt-theta-arithmetic-sum/im-results/negative-density-review-agent29.md), review blob `9cda88eeb313447b08cf43f720ca41378667ce44`; 14 independent Lean checks of literal row reduction and arithmetic. Three distinct nonauthor reviews complete on the identical frozen manuscript; [Director original-scope and verification disposition](../../problems/berndt-theta-arithmetic-sum/results/negative-side-director-disposition.md) confirms the explicitly conjectured negative-side assertion as one distinct original. No claim to resolve prime positivity.

**Companion results:** [Agent 3 sharp logarithmic negative-tail rates and exact high-moment asymptotics in every fixed progression](../../problems/berndt-theta-arithmetic-sum/im-results/negative-tail-moments-agent3.md) (author-level; independent review pending, no additional original count); 16 supporting general Lean declarations.
