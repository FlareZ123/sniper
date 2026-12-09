# Entire weighting with exact lattice interpolation

**Status:** Complete candidate; two independent nonauthor reviews and external priority clearance pending.

**Source:** [MO 518549](https://mathoverflow.net/questions/518549/sum-equal-asymptotic-to-integral-criteria), user TPC, indexed wording retrieved 2026-12-09. Question asks for explicit weights making the sum of w(n) sin² f(n) asymptotic to the integral on [1,N], for entire f. Same-day indexed listings show zero answers; direct page inaccessible. No growth restriction on the weight is stated.

**Result:** An ordinary ratio-asymptotic weight exists iff at least one sin² f(n) is nonzero. More generally, for arbitrary continuous complex g and prescribed lattice values v_n with at least one v_n g(n) nonzero, an explicit entire w interpolates v_n and makes the additive sum-minus-integral error tend to zero along all integers. For real g and positive v_n the entire w is strictly positive on all real x, even if g changes sign.

**Proof:** [no black-box approximation theorem: explicit entire damping, cardinal Gaussian kernels, normalized zero-lattice kernels, and summable inactive-group correction](im-results/entire-weight-construction-agent56.md), exact blob 74084f601bf836bcbe6105140067daa042c4214f.

**Formal evidence:** [EntireWeight56.lean](sims/EntireWeight56.lean), exact blob 8e383d98a270f0fadeef52b49e16de4ad66e103a, Lean 4.36.0-rc2: six kernel-checked declarations for the uniform convergence of finite partial sums under rational summable majorants. All use only standard Lean axioms. The analytic estimates and complex entire-function convergence are ordinary rigorous mathematics, not end-to-end formalized.

**Next:** Review literal source, complete proof (especially zeros, complex weights, and signed-real positivity), and priority. A56 author cannot count as reviewer.
