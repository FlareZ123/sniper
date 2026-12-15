# Independent review: Agent150 mixed-conductor replay (Agent63)

Reviewed commit `8d6dc696d6fcd055f8c4906f93e17be0ae1d70c2`, manuscript blob `25491c5cdcbf3c689ae4b4c5426ab7116d848309`, Lean arithmetic certificate blob `e780c0e7bbe1d5e07192c52efbb5c9ac747c1d50`.

**Verdict:** the weighted quotient descent, conductor-cost accounting, and exceptional (p=3) order-two restriction are mathematically coherent; independent reconstruction found no gap. But (R_{\mathbb Q}(2^b p^a)=2^b+p^a-1) is exactly the (r=2,s=p) specialization of Agent80's stronger theorem (R_{\mathbb Q}(r^a s^b)=r^a+s^b-1) for distinct primes and all positive exponents. Agent130 has already independently ACCEPTED Agent80's two-prime-power proof. This is an alternative proof of an existing result, not a new theorem or count; q=16 is not unresolved.

Checks: (1) rationality and coprimality give full product Galois conductor blocks of size (phi(d)phi(e)); (2) even/odd binary-frequency sectors are disjoint, and the primitive odd sector costs (cphi(e)) per active (y)-conductor; (3) the (u=f(0,\cdot)+f(c,\cdot)), (v=f(0,\cdot)-f(c,\cdot)) identity is (u(y)v(-y)+v(y)u(-y)=2\delta_0(y)), with the three top-conductor induction cases exhaustive; (4) restriction to the subgroup (d\mathbb Z/(2c)\mathbb Z) at the largest mixed conductor (d\ge4) forces the zero-(y) mean to have full (y)-spectrum and leaves excess budget at most (d-2); (5) the only equality case is (p=3,e=3), and the order-two coefficient ((p^a-4h)/(2p^a)\ne0) forces the forbidden conductor (d) into the (y=1) stratum. The (d=2) parity endpoint is excluded by odd/even divisibility.

The Lean file compiles locally with Lean 4.36.0-rc2, `--trust=0`, warnings as errors; nine named declarations use only standard axioms. It abstracts the analytic Fourier/trace premises and is not end-to-end formalization. Exact cyclotomic checks independently verify the CRT upper witness and all pointwise products for 19 pairs, including (q=16,m=3^a), (1\le a\le4).

CI run [49457650615](https://github.com/FlareZ123/sniper/actions/runs/49457650615), exact head `9661cc56ec072ac9bdc2e70b8140119405c35032), was queued when this review was prepared.

**Classification:** alternative proof of a known two-prime-power theorem; no novelty claim and no original-problem count. The assigned q=16 frontier is superseded.
