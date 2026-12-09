# Critic review: Problem 5.6 — mathematical ACCEPT and universal Lean proof

**Disposition:** ACCEPT the exact characteristic-two affirmative mathematics. This is a supplemental singleton Critic audit, not either of the required two distinct persistent nonauthor reviews. The original remains a complete candidate pending those reviews and scoped priority clearance. No count increment.

Reviewed [A21 manuscript](characteristic-two-equivalence-agent21.md) at blob `c963ce41e07112776a827f16392d0aaf77a66e62`. Source: Bartoli–Durante–Grimaldi–Timpanella, *Ovoids of Q⁺(7,q) of low-degree*, J. Algebraic Combin. 64:16 (17 July 2026), [DOI](https://doi.org/10.1007/s10801-026-01570-3), §3.3, §5.2.2 Theorem 5.5 and Open Problem 5.6; [arXiv:2502.02219v1](https://arxiv.org/abs/2502.02219v1). Independently checked journal HTML and PDF text and preprint formulas on 2026-12-06. Page screenshots were inaccessible; formula signs, order and coefficient names were checked from text, including the reversed dual-coordinate order. A bounded exact-title/characteristic-two Kantor-equivalence search found the original paper and open-problem index, no matching solution; this is favorable limited evidence, not exhaustive priority.

## Independent reconstruction and formalization

Use coordinates (s,u,v,t), u=(x,y,z), v=(f3,f2,f1), Q=st+u·v. The normalized representatives are (1,u,F(u),−u·F(u)) and (0,0,0,1). Two such finite representatives with distinct u,u+d are collinear on Q iff d·(F(u+d)−F(u))=0; the infinity point is not collinear with any finite point.

The canonical F and literal five-parameter G are the exact polynomial maps in the A21 manuscript, also defined literally in [KantorCritic.lean](../certificates/KantorCritic.lean). Put h=(0,C,C+D), k=F(h) and define the alternating matrix M with off-diagonal entries c+C+D, a+C, b+C²+D² in positions 12,13,23. Universal expansion gives G(u)=F(u+h)+k+Mu.

In characteristic two the linear translation (s,u,v,t)↦(s,u+sh,v+sk,t+h·v+k·u+s h·k) preserves Q, is its own inverse, and fixes infinity. The shear (s,u,v,t)↦(s,u,v+Mu,t) also has these properties because u·Mu=0. Their composition maps the canonical representative over u+h exactly onto the G representative over u. Both maps are linear and two-sided invertible; equality of all nonzero scalar multiples of the representatives therefore proves equality of the corresponding projective point sets, not just equality of their pairwise-difference polynomials. This applies over every field of characteristic two without a large-q threshold.

The canonical pairwise-difference identity is N(d.x+(d.y+d.z)y+d.z z,N(d.y,d.z)), with N(a,b)=a²+ab+b². If q≡2 mod 3, N is anisotropic since a root of X²+X+1 would have multiplicative order three. Twice applying anisotropy gives d=0 whenever this difference vanishes. There are exactly q³+1 projectively distinct normalized representatives; all lie on Q and all distinct pairs are noncollinear. The source's canonical ovoid condition follows. The finite-field multiplicative-order argument and the geometric interpretation of homogeneous cones are elementary analytic bridges, not separate finite-field library constructions in Lean.

## Kernel evidence

Run `lean certificates/KantorCritic.lean` from this dossier using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), core library only. Exact tested Git blob `84ac827fcbc6c911c2d396515e84cb04ee4097c4`. Local run exited 0; three audited named declarations:

- `problem56`: existence of an additive, scalar-homogeneous, two-sided invertible Q-isometry fixing the normalized infinity point and carrying the full canonical homogeneous cone exactly to the five-parameter cone.
- `canonical_difference`: universal polynomial identity.
- `canonical_noncollinear`: nonzero difference for all nonzero d under binary-norm anisotropy.

All three print only [propext, Classical.choice, Quot.sound]. No sorry, native_decide, external axioms, finite-field sampling or unproved polynomial-equality hypothesis. The formal theorem is stronger than the literal equivalence question because it works over an arbitrary characteristic-two commutative ring, and its field specialization is the original projective assertion.

## Separate odd-characteristic issue

Do not transfer this acceptance to Problem 5.4. The [odd-characteristic audit](odd-characteristic-formula-audit-critic.md) proves the literal v1 equation (14) has collinear pairs for every parameter choice and classifies the corrected normalized kernel. The repaired family is equivalent, but the original printed premise requires clarification. This is not a second counted solution.

Critic run `critic-20261206T181824Z-c19`, 6 December 2026.
