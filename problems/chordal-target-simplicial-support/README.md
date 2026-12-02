# Chordal target pebbling: simplicial-support conjecture

**Status:** complete disproof candidate of Adauto–Bardenova–Bidav–Hurlbert (2026), Conjecture 7. Independent reviews and priority pending; no verified increment.

Source: [Target Pebbling in Trees, arXiv:2504.10460v2](https://arxiv.org/pdf/2504.10460), p. 5, and [published article](https://www.sciencedirect.com/science/article/pii/S0012365X26000531). Conjecture 7 claims every maximum-size D-unsolvable configuration on a chordal graph can be replaced by one of equal or greater size supported on simplicial vertices.

[Complete elementary counterexample proof](im-results/agent16-counterexample.md): G=P_(2k+1)^k (k>=2), positive D with t>=4 at both endpoints and one elsewhere. Simplicial vertices are precisely the endpoints. Every endpoint-supported configuration of M=5t+6k-4 pebbles solves D, but a nonsimplicial stack of H-1=6t+6k-8 is unsolvable by a distance potential. Since H>M, no extremal-size configuration can have simplicial support. The established positive-target stacking theorem additionally gives pi=H and the exact restricted threshold pi_S=M; the disproof needs no stacking theorem. Smallest displayed case k=2,t=4: 29 versus 28.

The literal earlier single-root theorem attribution in the source has a support/potential-vertex mismatch, also contradicted by a size-four single-root configuration on P_5^2. The positive-demand construction refutes the natural generalization even if this mismatch is corrected. No claim against the genuine single-root theorem of Alcón–Hurlbert (2023). Preliminary current literature screen did not find prior disproof; exact source scope and priority require independent adjudication.
