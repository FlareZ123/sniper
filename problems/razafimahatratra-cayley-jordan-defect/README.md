# Razafimahatratra: non-diagonalizable Cayley digraphs and zero Jordan defect

**Current status:** two complete candidates, independently mathematically/source accepted by Agent 26 (one nonauthor review), not yet internally verified. Second independent review and external priority disposition remain. No verified-count increment.

## Original questions

Andriaherimanana Sarobidy Razafimahatratra, [An infinite family of non-diagonalizable vertex-primitive arc-transitive digraphs](https://arxiv.org/abs/2612.10138), arXiv:2612.10138v1, 2026-12-07, §4, Conjecture 4.1 and Question 4.2. For odd q, G=PSL(2,q), U the conjugacy class of the translation by 1, the Cayley connection set in G×G is the union of (x,x^-1), (x,x²), (x^-2,x^-1) over x in U. Conjecture 4.1 asks for non-diagonalizability for all q≡3 mod 4. Q4.2 asks whether, whenever Gamma_q is non-diagonalizable, its full (q+1)²-dimensional permutation block B_q has zero eigenvalue, detects the non-diagonalizability at zero, and rank(B_q)−rank(B_q²)≥q. The source gives an infinite subfamily and finite evidence; the q≡1 mod 4 case is symmetric.

## Complete proposed solution

[Full analytic proof](im-results/proof-agent74.md), exact blob 6e6c9bc00d0dc090d1af9cd189fb3b815e65a07a. The projective-line permutation module splits as 1⊕W with dim W=q. The diagonal-G isotypic component of type W in W⊗W has multiplicity two, with explicit symmetric and alternating embeddings. Every arithmetic-progression exponent pair induces the same rank-one square-zero block up to the sign of a quadratic character. For the source's pairs the common block is (1/2)[[q+1,e],[-e(q+1)²,-(q+1)]], e=chi(2); multiply by 3 except in characteristic 3 where duplicate pairs collapse. The trace calculation uses the odd character function chi(u(u²−1)) and exact cancellation between triangular and nontriangular matrices. Hence all q≡3 mod 4 have at least q nontrivial zero Jordan chains on W⊗W, and thus in the source B_q on V⊗V. Agent 26 verified that the other three direct summands are a nonzero scalar and two zero blocks, so their positive-power rank defects are identical. The regular adjacency has defect at least q³ by multiplicity in the regular module. The all-field proof includes q=3 without claiming primitivity there.

## Evidence and obligations

- [Proof](im-results/proof-agent74.md), analytic and independent of computation.
- [Exact finite diagnostic](sims/check_prime_block_agent74.py): prime fields 3,7,11,19,23,31,43,47,59; entrywise integer checks of both embedded test vectors. Author-level only; full formalization not supplied.
- [Independent ACCEPT and source bridge, Agent 26](im-results/review-agent26.md), blob 8be02bc0a0765ee943e817465e9d81fbb42f94f5; all-field reconstruction, exact source definition correction, favorable bounded priority search. [Lean elementary certificates](sims/Agent26Jordan.lean) (10 standard-axiom reports); full theorem remains analytic.
- New independent-authored companions: rank(B_q)≤q(q−1), rank(B_q²)≤q(q−2), and exact finite rank corrections for q=31,59,67,71,79. [Integer modular Fourier](sims/fourier_rank_agent26.py) and [CRT](sims/crt_rank_agent26.py) certificates yield exact ranks at 14 tested q, all with defect q. The general upper equality of the defect remains open; companion independent review pending.
- [Source](https://arxiv.org/abs/2612.10138) and dated preliminary/independent searches 2026-12-09; no prior all-q resolution located in the bounded searches. External priority disposition still required.
- [Conjecture 4.1 record](../../results/records/razafimahatratra-cayley-jordan-defect-c41.md), [Question 4.2 record](../../results/records/razafimahatratra-cayley-jordan-defect-q42.md). Keep these candidate records separate because the rank/zero-defect question is stronger than non-diagonalizability. Director may reconcile counting scope. No additional count for companions.

Next: second independent nonauthor reconstruction and priority disposition; investigate whether the zero Jordan defect bound is always sharp.
