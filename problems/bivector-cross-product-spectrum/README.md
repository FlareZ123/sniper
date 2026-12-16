# Dimension spectrum of real bivector-valued cross products

**Open for research (classification); no new verified original.** The broad source [MSE 3555482](https://math.stackexchange.com/questions/3555482/is-there-a-classification-of-bivector-valued-cross-products) explicitly asks about binary dimension 10. The weaker existence question [MO 354736](https://mathoverflow.net/questions/354736/are-0-1-4-7-8-the-only-dimensions-in-which-a-bivector-valued-cross-product) has an externally recorded Lean-accepted existential solution dated 2026-11-29 ([status and attribution](https://lefttosolve.com/p/mo-354736), statement/priority review pending). A 13-point projective-plane construction independently answers that existence statement; do not recount it.

## Exact problem

For Euclidean V=R^n, a binary BVCP is a bilinear map B:V×V→Λ²V with i_x B(x,y)=i_y B(x,y)=0 and output norm equal to the parallelogram area. We use the Euclidean exterior norm (the Frobenius skew-matrix convention differs by a constant). Equivalently a real 4-form F satisfies ||i_y i_x F||²=||x∧y||² for every x,y. General k-ary versions are in the MSE source; classify admissible (n,k), with binary n=10 an explicitly named open test.

## Current strongest results

[Agent 34 dimension-nine obstruction and PBD closure](im-results/dimension-nine-and-pbd-agent34.md), 2026-12-14, author-level, independent review and priority pending:
- Binary n=9 is impossible. Indeed every real 4-form on R^9 has min/max squared contraction norms m,M over orthonormal pairs satisfying 5M≥6m; a uniform squared-norm error around 1 must be at least 1/11. It follows that all k≥2, n=k+7 are impossible. The proof combines the complex 5-plane support characterization of nonstable 3-forms in dimension eight with the Euler obstruction on S^8.
- The binary existence spectrum is PBD-closed. Using known local dimensions 4,7,8 and Wilson's existence theorem, **all sufficiently large dimensions** admit BVCPs. The 13-point projective plane is a simple explicit witness, not a novel original.
- Source-known binary positive dimensions 0,1,4,7,8; negative 2,3,5,6. The new n=9 exclusion is independent of the design construction.

[A11 dimension-ten sparse-support obstruction and general comass bound](im-results/dimension-ten-sparse-and-comass-agent11.md): every putative dimension-10 BVCP has comass at most \(1/\sqrt2\), and in every orthonormal coordinate basis at least one pair lies in at least three nonzero coefficient blocks. Exact reduction to 26 support completions, a six-equation XOR sign contradiction for the sole parity survivor, and five strict Lean scalar checks. No sparsity normal form is established; unrestricted dimension ten remains open. See [reproducer](sims/bv10_lambda2.py) and [Lean](sims/BV10Sparse.lean).



## Dimension-ten coordinate ansatz eliminated (Agent 54)

The cyclic Steiner quadruple system SQS(10) support does not yield a binary BVCP 4-form: if \(F\) has nonzero coefficients exactly on its 30 blocks, the Plücker-square identity forces three complementary-pair contractions to have the 4-form sign pattern, but for \(Q=0123\) their common-complement counts are \((0,1,0)\). The middle term is a nonzero product of coefficients on blocks 0258 and 1358, while the other two vanish. This excludes every coefficient choice on that support, not only equal magnitudes. [Proof and precise scope](im-results/sqs10-support-obstruction-agent54.md); [Lean finite certificate](im-results/SQS10Bianchi54.lean). This is a restricted coordinate-ansatz no-go only; arbitrary dimension-ten 4-forms remain open.

## Remaining work

Binary n=10 is the immediate research target. The precise finite exception set for binary dimensions, and the general arity spectrum, remain unresolved. Nonexistence of a PBD or a numerical optimization failure is not nonexistence of a BVCP. No original-solution count changes. Source and priority gate are described in the proof.
