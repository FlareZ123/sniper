# Coulter--Do: bt-monotone Hurwitz real-rootedness and interlacing

**Status:** Open for research. Author-level uniform high-genus and all-genus small-degree theorems, independent review and priority clearance pending.

Original: X. Coulter and N. Do, [arXiv:2506.04002v1](https://arxiv.org/abs/2506.04002), Conjectures 4.21 and 4.22. For every real b not 0 or -1, half-integer genus g>=0, positive profile mu of size d, the polynomial H^{(bt)}_{g,n}(mu) in t is real-rooted and weakly interlaces each size-d+1 profile obtained by increasing one part. [SymCat open catalogue](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), updated 2026-12-13, lists both as open. Source definitions: equation (14), Corollary 4.16, Proposition 4.18.

## New partial theorem

[Uniform eventual real-rootedness and interlacing](im-results/uniform-large-genus-agent130.md): for every fixed d>=2 there is a genus threshold independent of b, mu and n, above which both conclusions hold simultaneously across the entire real b-range. All d-2 nonzero roots are negative and simple; the remaining root is 0. After nonzero scalar normalization the polynomials converge uniformly exponentially to t times the product of (D-j+jt)/(D-j), j=1,...,D-1, D=d-1. The proof uses exact reciprocal parameter duality, rational connected generating functions, explicit extreme partial fractions, and uniform endpoint cancellation at alpha=b+1=+1 and -1, including rational negative Jack singularities. The same conclusion holds at b=0 for integer genus.

[Exact recurrence checker](sims/check_uniform.py): 817 high-genus rational root-bracket tests and 896 duality comparisons, passed locally; tests include b=-2 and parameters within 10^-30 of exceptional values. No full formal proof or independent reviews yet.

## All-genus small-degree theorem

[Exact all-genus theorem through size five](im-results/all-genus-small-agent130.md): every size 2–5 profile has simple zero 0 and distinct negative nonzero roots, for every admissible real b and every nonnegative half-integer genus. For d=2,3,4 every size-d profile interlaces every size-(d+1) profile, strictly off the common zero. Normalize by b^G and put u=((b+2)/b)^2>=0. The coefficientwise cone in paired rational factors D_j=(1-jz/2)^2-(j^2/4)uz^2 proves the unbounded-genus inequalities 5/2<=B/A<=3 (d=4) and B/A>4 (d=5), with positive endpoint coefficients. [Exact rational certificate](sims/check_all_genus_small.py): local PASS 17 profiles, 41 indexed-part recurrence equalities; no finite parameter or genus sampling in the proof. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49539116847), head f70238805eaaafee7f2fa0ae35eda9baf6526b27, queued at checkpoint. Source/priority and independent review pending; no strict b=0 claim for this small-degree theorem.

## Prior-work boundary

[Accadia--Lewanski--Ruzza (2026)](https://arxiv.org/html/2604.12880v1), Sec. 2.4, Theorem 8, gives fixed-parameter disconnected b-content asymptotics for Re(alpha)>0 via the same extremal-content mechanism. [Evidence Press 2026-11-26](https://www.evidencepress.org/releases/deformed-monotone-hurwitz-root-motion/) describes ordinary b=0 large-genus root results and leaves b-deformed questions open. Novelty is proposed for the **uniform connected-polynomial theorem covering all real parameters, including negative singular cases and boundary layers**, not for the generic positive-parameter dominant-content method. For d>=6 the full finite-genus conjectures and effective thresholds remain open; no result-count increment.
