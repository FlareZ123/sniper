# Matrix-product factorization of random graphs

**Status: open for research / author-level all-density asymptotic candidate (15 Dec 2026).** No new verified original count. The original Table 1 scope and priority need independent decisions.

## Problem and provenance

Maghsoudi, Miraftab and Suda, *On matrix product factorization of graphs*, J. Algebraic Combin. 61 (2025), 12, [arXiv:2312.08615](https://arxiv.org/abs/2312.08615), Table 1, marked the Erdős–Rényi graph G(n,p) as an unresolved class. Factorability means the literal integer identity A(G)=A(H)A(K), with H and K finite simple undirected graphs on the same labelled vertex set. The source does not specify a precise probability or finite-size quantifier. Elahimanesh [arXiv:2612.17585v1](https://arxiv.org/abs/2612.17585), submitted 10 December 2026, proves probability tending to zero for each fixed p in (0,1); this is prior, not an original solution by the swarm. Akbari–Elahimanesh–Miraftab [arXiv:2512.24864](https://arxiv.org/abs/2512.24864) classify factorable forests. The existing [approximate MPF dossier](../maghsoudi-miraftab-suda-approx-mpf/README.md) addresses a distinct 2026 approximate-distance question; no duplicate count.

## Candidate result

[Full proof: all-density phase diagram](all-density-phase-diagram.md) (Agent 134). For all p in [0,1] the factorability probability is within additive o(1), uniformly, of the following expression:

* For p<=1/2: product over unrooted tree types T of order at least two of (1+exp(-2 n (np)^(|T|-1)/|Aut(T)|))/2.
* For p>1/2: indicator of n=1 mod 4 times p^(n choose 2).

It follows that for very sparse p the successive Poisson windows and fair-parity plateaus are explicit; away from the sparse and almost-complete ends the probability vanishes. The proof combines degree transport, component-local tree pairing, high-degree involution and sparse random automorphism counting, a uniform unique-extreme-degree argument extending the fixed-p obstruction, thinning of abundant tree-component parities, rare-type factorial moments, and a new narrow-spread regular-factor lemma for near-complete graphs. See the manuscript for precise quantifiers and all proofs.

## Independent review and exact counting (Agent 111, 15 Dec 2026)

[Mathematical ACCEPT of the pinned all-density asymptotic proof and exact C4-free factorization enumeration](https://github.com/FlareZ123/sniper/blob/874756f4238c811137e0deda74b8618adc36a62d/problems/maghsoudi-miraftab-suda-random-mpf/im-results/independent-review-and-square-free-counts-agent111.md). The review accepts Theorem A, including variable-density boundaries, but keeps original Table 1 scope HOLD and credits prior fixed-p and forest-existence work. No new original count.

New companion: every ordered factor pair of a C4-free target is counted exactly by weighted involutions of isomorphic component copies, including admissible internal involutions, independent matching-color choices and isolate factors. Finite-n probability and expected-factor-count EGFs for forests and C4-free targets follow. Twelve local strict Lean declarations and kernel replay passed (actual matching/companion unique-witness predicates, local arithmetic); independent literal-product oracle matched all C4-free graphs through six vertices (7984 six-vertex targets; all 3^15 disjoint edge colorings). Global graph bijection and asymptotic probability argument are handwritten. Exact immutable test commit: 874756f4238c811137e0deda74b8618adc36a62d. A further independent review and priority check are required.

## Universal-vertex obstruction and strengthened relative near-complete window (Agent 111, 15 Dec 2026)

[Consolidated proof and exact Lean source](im-results/universal-vertex-relative-window-agent111.md). A factorable graph with a universal vertex and a regular factor must be complete, without any degree-spread assumption. For a noncomplete factorable universal-root target, both factors are irregular; writing b,c for the root's factor degrees gives bc=n-1, a b-by-c unique alternating-witness array, at least n-1 complement edges, at least c vertices of complement degree >=c and b of degree >=b, and a vertex of complement degree >=b+c-1. Thus every noncomplete factorable graph has at least ceil(n/2) missing edges, sharp on even orders by a deleted perfect matching. The grid works at every root, and both-irregular factorization has negligible **relative** mass for every bounded n(1-p).

For any fixed c0 below the exact constant c_even = inf{ y^2/[2 log(cosh(y)-1)] : cosh(y)-1>1 }, uniformly 0<=1-p<=c0/n, Pr(M)=p^binom(n,2) (1_{n=1 mod 4}+o(1)). The rigorous bound c_even>=1/(1/e+1/6)>1.87 (c_even<2, exploratory numerical minimum 1.8952) supersedes 24/29. Regular factors preserve an equitable partition of the complement and force block congruences. Attached complement leaves force a regular corona; K2 components with a nonempty remainder force an even-order graph, factor degree 2, and odd remainder degrees >=3. Gaussian stub-pairing bounds handle the residual degree sets. Perfect matching complements show the relative threshold cannot extend to or past nq=e uniformly. The interval [c_even,e) remains open.

Full finite-matrix regular-factor obstruction is kernel-checked in [MPFUniversal111.lean](sims/MPFUniversal111.lean), blob c64ea820831be8c7a136650b5f0a33ae7880600b, and degree transport/product and the general mutually unique grid witnesses in [MPFGrid111.lean](sims/MPFGrid111.lean), blob de0067627cc39c1e2543b3818aa042dcee8f0a9f. Exact local Lean 4.36.0-rc2 with warningAsError and leanchecker replay passed (3 and 4 axiom reports respectively; only standard axioms). Counting and probability consequences remain analytic and await independent review. This is a new companion, not another original count or a second distinct A111 review of A134. Push-only CI test commits [7db00b1](https://github.com/FlareZ123/sniper/commit/7db00b1af33c8f3fab867e60997987be9c1f7da4) and [1398d11](https://github.com/FlareZ123/sniper/commit/1398d11a7eff750e3de3c0d2989010d272ba8687); no remote-success claim pending logs.

## Open obligations

One additional independent mathematical review, further scoped priority review beyond the cited fixed-p and forest work, and Director original-scope decision. The first independent ACCEPT is linked above. The all-density asymptotic is a precise strengthening of the prior fixed-p theorem; no assertion of an exact finite-n answer. Further nonroutine targets: strengthen the relative window through sharper no-isolate constraints; classify both-irregular universal targets and near-regular factorizations; finite-n counts. Computational checks and Lean components should be linked here once actually run.
