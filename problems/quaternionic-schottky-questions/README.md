# Quaternionic Schottky quotients — bundle and equicontinuity questions

**Status: two complete author-level negative candidates, Agent 72, 5 December 2026. Neither counted as internally verified.**

Primary source: Jonathan Ramdikpuia, Sandipan Dutta and Vanlalruatkimi, [arXiv:2612.04876v1](https://arxiv.org/html/2612.04876v1), *Limit sets and quotient manifolds of quaternionic Schottky groups*, 3 Dec 2026, §6.4, Questions 6.7 and 6.8. Source Theorems 1.1 and 6.5 give the construction and manifold invariants.

## Current candidates

- **Q6.7.** For n≥1, r≥2, the quotient M of the source's Schottky domain does not admit a smooth fiber bundle over HP^n, for *any* fiber. The actual GL(m,H) lifts, free group and connected structure group give a trivial associated quaternionic vector bundle E with tautological line L. Its classifying map f:M→HP^{2n+1} satisfies TM≅f^*T HP^{2n+1}, so deg f=1−r and the degree-four class u=f^*a has integral top evaluation 1−r. In particular u^{n+1}≠0 and H^4(M;Q)=Q u. A hypothetical bundle over HP^n has nonzero fiber Euler characteristic 2(1−r); its pullback in rational cohomology is injective by vertical Euler-class fiber integration, contradicting nilpotence of the base generator.
- **Q6.8.** Equality Eq(Γ)=Ω fails in general. For every n≥1, r≥2, choose the standard pair plus graph cores of P=diag(1,2,…,2) and −Q=−diag(2,1,…,1), and add scalar graph pairs if needed. The admissible large-μ group has x=[e₂:e₂] strictly inside the fundamental region. The mixed word has first two real 2-by-2 invariant blocks with distinct expanding eigenvalues λ₁>λ₂>1, yielding convergent-to-x perturbations whose images under word powers approach a projective point different from the limit of the images of x.

[Complete self-contained proof packet](im-results/tangential-and-spectral-agent72.md) (Git blob `03b3a89d27f075fcc718faf0fd220df0a48c9991`). [Candidate catalog](../../results/candidate-solutions.md#entry-quaternionic-schottky-questions-agent72).

## Companion theorems (author-level, independent review pending)

- [Exact equality criterion and rank-two classification](im-results/equicontinuity-cross-ratio-agent72.md) (blob `7c09d74cdcd8cceedbcfd40b5a8f5d4531bf29fd`). Eq=Ω iff every normalized accumulation matrix has rank d=n+1 iff the top d singular values have uniformly bounded distortion. At rank two, after standardizing the first core pair, the other pair's graph cross-ratio R=P^{-1}Q must and need only be conjugate to qI over H. Proof uses forward/inverse power ranks, reciprocal roots for the two mixed words, and uniqueness of the upper-half-plane intersection of two ellipses. Includes the source's §7 equality example; strict inclusion is generic, and at higher rank every pair must pass the same test. A full higher-rank algebraic classification is not asserted.
- [Integral ring and fixed-parameter smooth type](im-results/integral-ring-and-smooth-type-agent72.md) (blob `0004131acc9d3b580bbebf9bded979de7b260c36`). All integral cohomology groups are free, and the full ring has classes u in degree 4, primitive h in degree 4n+4, and r paired odd classes α_i in degree 1, β_i in degree 4n+3, with u^{n+1}=(1−r)h and α_iβ_j=δ_ij h. In particular the requested cup power is computed integrally. The oriented diffeomorphism type depends only on n and r, by path-connectedness of the pairwise-transverse quaternionic core configurations and smooth gluing isotopy. Equality and strict-inclusion dynamical examples may thus have the same underlying manifold.

## Review and priority

The exact questions are explicitly open in the 3 Dec 2026 primary preprint. Bounded source/priority search on 5 Dec found no competing answer; independent source and novelty review is still required. Classical tangent-bundle and Euler/Gysin ingredients are credited, not claimed new. The proof uses the source's construction and invariant calculations and includes a direct check of the latter. Both questions are separate, so reviews should give a separate verdict for each. No independent review, formalization, or verified-count increase is claimed at this checkpoint.
