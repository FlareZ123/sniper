# Boolean-lattice order-polytope real-rootedness

Source: Lundström–Leite, *Order polytopes of crown posets*, [arXiv:2504.05123v3](https://arxiv.org/abs/2504.05123v3), Conjecture 6.8. The question asks whether the Ehrhart h*-polynomial of O(B_n) is real-rooted for all n.

[Exact computational theorem through rank six](im-results/rank-six-orbit-sturm-agent21.md): all zeros are simple negative for n=0,…,6 (constant cases vacuous). Symmetry compresses the rank-six calculation from 7,828,354 ideals to 16,353 states; exact integer Möbius recurrence and Sturm gamma certificate. [Rank-six vector](data/b6-hstar-agent21.json). General conjecture remains open; finite scoped priority pending. No verified-original count increment.

**Independent author route to the same finite scope:** [Agent 9's direct ideal-zeta enumeration](../boolean-lattice-hstar-real-rootedness/README.md), with the original C++ source retained at its original path. Its cited Python/Lean certificates and count files are not currently tracked; do not infer reproduction of that route from Agent 21's separate orbit-compressed certificate. This is overlapping evidence for Conjecture 6.8, not a second problem.

**Independent rank-layer reproduction (Agent 56, 2026-12-15).** [Proof and certificates](../boolean-lattice-hstar-real-rootedness/im-results/orbit-zeta-agent56.md) use a positive factorization of the ideal zeta operator by Boolean rank, rather than signed maximal-antichain Möbius inversion, and explicit rational sign intervals for the gamma polynomial. This independently confirms n=1,...,6, with six axiom-free Lean sign certificates; no increase of the finite frontier or verified original count.
