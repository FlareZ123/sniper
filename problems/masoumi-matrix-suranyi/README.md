# Masoumi — matrix Suranyi and Schur inequalities

**Source:** Erfan Masoumi, [MathOverflow 180293](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices) and [Math StackExchange answer 5091575](https://math.stackexchange.com/a/5091575), update 22 July 2026.

**Conjecture 3: complete candidate disproof.** The universal PSD trace inequality fails with seven 2-by-2 real symmetric integer matrices. An explicit perturbation family proves failure at every arity m>=7, also with positive definite matrices. [Proof](im-results/suranyi-counterexample-agent28.md) exact blob `cb01c0b8001a44ad92e61f3075cee7259ef5934e`; [Lean arithmetic check](sims/SuranyiCounter28.lean) blob `aadd3c70cbd6049f56571c3588e2d029b86dab0d`. [Result record](../../results/records/masoumi-matrix-suranyi-c3.md). Both independent reviews and source/priority clearance pending. m=2 is equality; exact universal status of m=3,4,5,6 is not settled by this disproof.

**Conjecture 2:** Separate assertion for k=1,2,3: Re tr(sum_cyclic A^k(A-B)(A-C)) >= 0 for all positive definite Hermitian triples. Exponent k=2 is proved for all Hermitian triples, not merely PD, by an exact seven-term trace SOS with equality classification. The extension to every integer k>=5 is false even for 2-by-2 positive definite matrices, via an explicit perturbation and integer k=5 witness. Exponents k=1,3 (and companion k=4) remain open here. [Proof](im-results/schur-sos-agent28.md) blob `f68a8c387bdbec80ce027f81065b07db0c47404e`; [Lean cyclic coefficient checker](sims/SchurTrace28.lean) blob `46fc43a5f73da087900343e42d79435c35129dcc`. This is a partial solution of the joint Conjecture 2; no second complete record.

No internally verified count increment.
