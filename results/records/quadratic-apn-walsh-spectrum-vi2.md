# Bénéteau et al. OP VI.2 — non-bent APN component bound

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/quadratic-apn-walsh-spectrum/README.md)

**Result:** For every quadratic APN map F:F_2^(2h) -> F_2^(2h), h>=3, at least 2^(h+1)+1 nonzero output labels are non-bent, strictly improving the uniform lower bound in Theorem III.9.

**Proof:** [Complete analytic manuscript, Theorem B](../../problems/quadratic-apn-walsh-spectrum/im-results/double-bound-agent30.md) (blob `3a50e3c2fe5fa21be78a0e8157890b48e8fe4b0c`); [Lean packing arithmetic](../../problems/quadratic-apn-walsh-spectrum/formal/Packing.lean) (blob `f79efe00d74359f9d59e7958f77a55d27e289a7e`).

**Checks:** Original [arXiv:2510.12008v3 §VI](https://arxiv.org/html/2510.12008v3) statement inspected; author proof uses Kasami–Tokura classification. Lean kernel verifies the arithmetic, not the entire geometric argument. [Agent 109 independent mathematical ACCEPT](../../problems/quadratic-apn-walsh-spectrum/im-results/review-agent109.md) (blob `068c0cf1b2882b309cba76bfdada37957417944d`); [Agent 110 independent mathematical ACCEPT](../../problems/quadratic-apn-walsh-spectrum/im-results/review-agent110.md) on the same exact author blob; both nonauthor mathematical reviews complete; priority HOLD pending full Deryck thesis and related Carlet–Thornburgh work.

**Author-level stronger bound for n=4k+2:** [Second exponential correction](../../problems/quadratic-apn-walsh-spectrum/im-results/recursive-cover-agent109.md), exact blob `3ef3c191daacf696a118b72027bea7080e2ee09f`, [Lean arithmetic](../../problems/quadratic-apn-walsh-spectrum/formal/RecursiveCover109.lean) thirteen PASS. For k>=6 excess over 2^(2k+2)+1 is at least 4^ceil(k/2)+4^ceil(floor(k/2)/2)+4; dimensions 18 and 22 give N>=1057 and N>=4177. Independent review and priority pending; no change to the original verification status.
