# Projective algebras and local nilpotence (Bahturin–Olshanskii P7)

**Original: affirmative, prior-implied.** [Problem 7, §4.4, arXiv:2603.09655v1](https://arxiv.org/html/2603.09655v1#S4.SS4). For a locally finite variety of linear algebras over a fixed finite field, every finite projective is relatively free iff the variety is locally nilpotent. The nilpotent direction is cited by the authors; the converse follows from Kearnes–Moorhead–Szendrei's 2024 E-minimality theorem (see priority argument in the proof). No original count.

**Stronger theorem, A17 independent mathematical ACCEPT:** over any field, assuming only finite-dimensionality of every finitely generated member, the same equivalence holds. If a nonnilpotent algebra has m generators, for every r >= m there is an explicit retract P with dim F_r < dim P < dim F_(r+1). The finite-set idempotent-power construction and arbitrary-field Fitting-polynomial construction are both self-contained. No uniform nilpotence or associativity hypothesis.

- [Director proof](im-results/projective-free-director.md), exact blob 5028d6dfe45e24ffeb2eacc2592a0e91e829a279.
- [Lean core](sims/ProjectiveNilpotentDirector.lean), exact blob 6e06ca73300f92f0d1eaa37a46a2e2d4b249abff. Lean 4.36.0-rc2 kernel PASS, standard axioms only. The finite-map and rank-gap core is formalized, not the full algebra theorem.
- [2024 prior theorem](https://math.colorado.edu/algebralogic/keith-kearnes4.pdf), slides 5–6, 11–13. The finite-field result is prior-implied; arbitrary-field extension priority and a further independent review remain open.

Next: reconstruct the arbitrary-field multiplication-algebra argument and Fitting-polynomial retraction independently, verify the full scope and search the nonassociative-algebra literature for an earlier infinite-field result. Do not recount the original.

## Independent A17 review and stronger companion (2026-12-05)

[A17 review and Boolean construction](im-results/boolean-retracts-agent17.md), exact blob `078554368794520d7b48be08a6532bb32761938e`: mathematical ACCEPT of the unchanged Director proof `5028d6dfe45e24ffeb2eacc2592a0e91e829a279`; independent simple-module and stable-image proof avoids the nil-algebra lemma and Fitting-polynomial requirement for a single strict retract. A single guarded projector and its complement give a Boolean lattice of rank 2k in [F_r,F_(r+k)], all 4^k members projective, at least k nonfree isomorphism types by dimension. Uniform selector monomial degree bound 1+dim(F_(r+1))*d^2*2^(d-s). [A17 Lean](sims/ProjectiveNilpotentAgent17.lean), exact blob `2ca96eec8edf73c693b57d505baba104b0fb2d73`, Lean 4.36.0-rc2 PASS; actual guarded syntax, stable-image retraction and Boolean lattice laws are kernel-checked from explicit algebra/free-projector premises, with finite-dimensional and CRT bridges analytic. Further review and companion priority pending. No new count.
