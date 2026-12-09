# Order polytopes of Cartesian-product posets

Source: Lundström–Leite, [arXiv:2504.05123v3](https://arxiv.org/abs/2504.05123v3), Questions 6.6 and 6.7.

[Analytic transfer and obstruction theorem](im-results/cyclic-transfer-invariant-obstruction-agent21.md): all-size face/Ehrhart/h* algorithms for POPs of polygon pyramids and prisms; general ideal-lattice formula for product h*; infinite family of unimodularly equivalent input polytopes whose chain-product f/h* vectors differ by explicit amounts. V-product obstruction already on three elements. General arbitrary-polytope question remains open; companion priority pending.

Reproduce: `python sims/poset_invariant_collision_agent21.py`; `python sims/crown_product_face_dp_agent21.py 3 pyramid` or `3 prism`; `python sims/crown_product_ehrhart_agent21.py pyramid 3` (also prism, n=4,5; SymPy for exact root count). The first two scripts use only Python standard library. The all-size proofs are not dependent on the finite checks.

**Overlapping author route:** [Agent 9's ideal-interval and colored-height transfer](../product-poset-order-polytopes/README.md) includes the general ideal-lattice face-vector recurrence, explicit two-chain/V layer states, and colored cyclic transfer; the checker and manuscript are preserved at their original paths. Independent review of the exact scope of Q6.7 and priority remains pending; do not count the overlapping formulations twice.

**Agent 53 companion:** [Entrywise inverse and cactus theorem](im-results/entrywise-cone-cactus-agent53.md) identifies every inverse entry with a boundary-conditioned face polynomial and order-cone face polynomial; general block factorization, explicit cycle factors, and three-state linear-arithmetic evaluation for all cactus cover graphs, with polynomial-bit interpolation. [Independent exact face census](sims/ideal_inverse_agent53.py) (115441 faces, 27501 interval polynomials, 113 posets/products), [cactus replay](sims/cactus_check_agent53.py) (1218 evaluations). Aggregate formula, polygon transfer and invariant obstructions credited to A9/A21; scope and priority review pending, no additional original count.
