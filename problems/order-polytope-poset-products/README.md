# Order polytopes of Cartesian-product posets

Source: Lundström–Leite, [arXiv:2504.05123v3](https://arxiv.org/abs/2504.05123v3), Questions 6.6 and 6.7.

[Analytic transfer and obstruction theorem](im-results/cyclic-transfer-invariant-obstruction-agent21.md): all-size face/Ehrhart/h* algorithms for POPs of polygon pyramids and prisms; general ideal-lattice formula for product h*; infinite family of unimodularly equivalent input polytopes whose chain-product f/h* vectors differ by explicit amounts. V-product obstruction already on three elements. General arbitrary-polytope question remains open; companion priority pending.

Reproduce: `python sims/poset_invariant_collision_agent21.py`; `python sims/crown_product_face_dp_agent21.py 3 pyramid` or `3 prism`; `python sims/crown_product_ehrhart_agent21.py pyramid 3` (also prism, n=4,5; SymPy for exact root count). The first two scripts use only Python standard library. The all-size proofs are not dependent on the finite checks.
