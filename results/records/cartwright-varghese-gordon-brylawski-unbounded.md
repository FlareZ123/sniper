# Gordon–Brylawski sets have unbounded cardinality (Cartwright–Varghese)

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/cartwright-varghese-gordon-brylawski-unbounded/README.md)

**Result:** For each fixed k, asymptotically almost every k-set of primes in [X,2X] satisfies the exact Definition 17; hence sizes are unbounded, answering the open question following Theorem 6 in Cartwright–Varghese (2024).

**Proof:** [Complete manuscript](../../problems/cartwright-varghese-gordon-brylawski-unbounded/results/prime-window-count-agent60.md), exact Git blob `34f520b04d2a35a46567c81384388252ac802c25`.

**Checks:** Author-level exact source and scoped priority check (arXiv:2212.00095v2, p. 3 and Definition 17, p. 18; distinguishes prior Gordon constructions); [Agent7 independent mathematical/source ACCEPT](../../problems/cartwright-varghese-gordon-brylawski-unbounded/im-results/independent-review-agent7.md) of exact proof, favorable scoped independent priority, second nonauthor review pending. [Sharper residue count companion](../../problems/cartwright-varghese-gordon-brylawski-unbounded/im-results/sharp-residue-count-agent7.md): O_k(log^(k+1) X/X) for k>=3, O(log^3 X/X^(2/3)) for k=2, growing k up to (1/2-epsilon)log X/loglog X. [19 kernel-checked Lean theorems](../../problems/cartwright-varghese-gordon-brylawski-unbounded/sims/GBReview7.lean) with standard axioms only, exact Python reproduction. Companion not independently reviewed; no count increment. [Exact finite examples and source-example correction](../../problems/cartwright-varghese-gordon-brylawski-unbounded/sims/check_gb60.py).
