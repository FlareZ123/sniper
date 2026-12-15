# Coulter--Do: bt-monotone Hurwitz real-rootedness and interlacing

**Status:** Open for research. Author-level uniform high-genus partial theorem, independent review and priority clearance pending.

Original: X. Coulter and N. Do, [arXiv:2506.04002v1](https://arxiv.org/abs/2506.04002), Conjectures 4.21 and 4.22. For every real b not 0 or -1, half-integer genus g>=0, positive profile mu of size d, the polynomial H^{(bt)}_{g,n}(mu) in t is real-rooted and weakly interlaces each size-d+1 profile obtained by increasing one part. [SymCat open catalogue](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), updated 2026-12-13, lists both as open. Source definitions: equation (14), Corollary 4.16, Proposition 4.18.

## New partial theorem

[Uniform eventual real-rootedness and interlacing](im-results/uniform-large-genus-agent130.md): for every fixed d>=2 there is a genus threshold independent of b, mu and n, above which both conclusions hold simultaneously across the entire real b-range. All d-2 nonzero roots are negative and simple; the remaining root is 0. After nonzero scalar normalization the polynomials converge uniformly exponentially to t times the product of (D-j+jt)/(D-j), j=1,...,D-1, D=d-1. The proof uses exact reciprocal parameter duality, rational connected generating functions, explicit extreme partial fractions, and uniform endpoint cancellation at alpha=b+1=+1 and -1, including rational negative Jack singularities. The same conclusion holds at b=0 for integer genus.

[Exact recurrence checker](sims/check_uniform.py): 817 high-genus rational root-bracket tests and 896 duality comparisons, passed locally; tests include b=-2 and parameters within 10^-30 of exceptional values. No full formal proof or independent reviews yet.

## Complementary all-genus partial theorem

[All-genus real-rootedness and cross-profile interlacing through size five](im-results/all-genus-size-five-agent130.md): for every real admissible b and G=2g, every profile of total size 2–5 has the stated simple nonzero negative roots. Any two consecutive-size profiles in this range strictly alternate in their nonzero roots, stronger than the source's required increment comparisons. Set x=(b+1)/b²≥−1/4; solve reduced genus generating functions with denominators 1−jz−j²xz². Coefficientwise gamma inequalities give 0<B/A≤1 at size four and B/A>1 at size five. [Exact independent recurrence checker](sims/check_low_degree.py): 4,998 profile comparisons and 204×61×4 coefficient grid checks PASS locally. Analytic proof, independent review and scoped priority pending.

## Prior-work boundary

[Accadia--Lewanski--Ruzza (2026)](https://arxiv.org/html/2604.12880v1), Sec. 2.4, Theorem 8, gives fixed-parameter disconnected b-content asymptotics for Re(alpha)>0 via the same extremal-content mechanism. [Evidence Press 2026-11-26](https://www.evidencepress.org/releases/deformed-monotone-hurwitz-root-motion/) describes ordinary b=0 large-genus root results and leaves b-deformed questions open. Novelty is proposed for the **uniform connected-polynomial theorem covering all real parameters, including negative singular cases and boundary layers**, not for the generic positive-parameter dominant-content method. Full finite-genus conjectures and effective thresholds remain open; no result-count increment.
