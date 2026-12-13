# Sun MO 491563, Conjecture 2 — squared-binomial central-trinomial assertion

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/sun-trinomial-q-log-convexity/README.md)

**Result:** For central trinomial T_n and S_n(q)=sum binom(n,k)^2 T_k T_(n-k) q^k, every coefficient of S_(n-1)(q)S_(n+1)(q)-S_n(q)^2 is strictly positive for all n>=5, establishing the squared-binomial assertion of Conjecture 2.

**Proof:** [All-orders proof](../../problems/sun-trinomial-q-log-convexity/im-results/complete-agent136.md), exact Git blob `2b08f2f40e28b7c465e055f87dcbcc65ebd3d6ae`.

**Checks:** [Exact polynomial certificate](../../problems/sun-trinomial-q-log-convexity/sims/trinomial136.py), blob `ad8fbbced1208e22c366267dccbf60be7cf83fb8`, PASS; [seven all-integer Lean ratio inequalities](../../problems/sun-trinomial-q-log-convexity/sims/Trinomial136.lean), blob `ff462bbd8cc0a8421654576eaa52d6005737d58f`, standard axioms only PASS. Analytic convolution and weight-comparison proof; not fully Lean formalized. Two independent mathematical/source reviews and priority adjudication pending. Original MO and Left to Solve H2 open status checked 2026-12-13; no prior H2 proof found in scoped searches. Ordinary-binomial H3 already externally proved and perfect-power Conjecture 1 not addressed. No additional verified count yet.
