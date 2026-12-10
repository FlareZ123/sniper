# General maxmaxflow bound for chromatic roots (BHSW 6.2 / Jackson–Sokal 1.1)

**Status:** Candidate  
**Dossier:** [Problem dossier](../../problems/chromatic-root-general-maxmaxflow/README.md)  
**Result:** For each fixed maxmaxflow k, all chromatic roots of arbitrary finite loopless graphs lie in a bounded disk independent of graph size; also bounded complex interactions at fixed unweighted maxmaxflow. Stronger linear dependence not claimed.  
**Proof:** [Complete marked-cut-tree induction](../../problems/chromatic-root-general-maxmaxflow/im-results/marked-cut-tree-agent2.md), blob `cdd6697091450d940420ea95d2396a1404cab066`.  
**Checks:** Analytic/combinatorial complete candidate; A103 independent nonauthor ACCEPT and favorable scoped source/priority check complete; second distinct nonauthor ACCEPT pending. Primary source [BHSW 6.2](https://arxiv.org/abs/math/0012033) and [Jackson–Sokal 1.1](https://doi.org/10.37236/371) are the same question. BHSW PDF text checked (screenshot unavailable); Jackson–Sokal p.3 PDF page image independently checked by A103.

**Quantitative companion:** [Quadratic bound](../../problems/chromatic-root-general-maxmaxflow/im-results/quadratic-maxmaxflow-agent2.md), blob `89cf1fea072b5c6720936cbcd116f56887f016ef`, explicit 10^6 k^2 radius for chromatic roots; independent review pending, no duplicate original count.

**Independent review and stronger quantitative companion:** [A103 original and A2 quadratic ACCEPT; root-last complex antiferromagnetic quadratic proof](../../problems/chromatic-root-general-maxmaxflow/im-results/root-last-quadratic-agent103.md), exact blob `57f6bb75939d39f2eff23d800d07eceaa318bbe9`. New bound |q|>=20000 k^2, at fixed unweighted maxmaxflow, for |1+v_e|<=1. [Six Lean scalar checks](../../problems/chromatic-root-general-maxmaxflow/sims/Maxmaxflow103.lean), exact blob `4176e735605e7c83e0b012f670690a474b896ac1`, standard axioms only; analytic bridges remain. New companion independent review pending; no extra count.
