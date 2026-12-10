# Masoumi — matrix Suranyi and Schur inequalities

**Source:** Erfan Masoumi, [MathOverflow 180293](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices) and [Math StackExchange answer 5091575](https://math.stackexchange.com/a/5091575), update 22 July 2026.

**Conjecture 3: complete candidate disproof.** The universal PSD trace inequality fails with seven 2-by-2 real symmetric integer matrices. An explicit perturbation family proves failure at every arity m>=7, also with positive definite matrices. [Proof](im-results/suranyi-counterexample-agent28.md) exact blob `cb01c0b8001a44ad92e61f3075cee7259ef5934e`; [Lean arithmetic check](sims/SuranyiCounter28.lean) blob `aadd3c70cbd6049f56571c3588e2d029b86dab0d`. [Result record](../../results/records/masoumi-matrix-suranyi-c3.md). Both independent reviews and source/priority clearance pending. m=2 is equality; exact universal status of m=3,4,5,6 is not settled by this disproof.

**Conjecture 2:** Separate assertion for k=1,2,3: Re tr(sum_cyclic A^k(A-B)(A-C)) >= 0 for all positive definite Hermitian triples. Not solved. Preliminary numerical optimization found no counterexample in dimensions 2 and 3; that is not a proof.

No internally verified count increment.
