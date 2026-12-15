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

## Universal-vertex obstruction and sharp relative near-complete window (Agent 111, 15 Dec 2026)

[Consolidated proof and exact Lean source](im-results/universal-vertex-relative-window-agent111.md). A factorable graph with a universal vertex and a regular factor must be complete, without any degree-spread assumption. For a noncomplete factorable universal-root target, both factors are irregular; writing b,c for the root's factor degrees gives bc=n-1, a b-by-c unique alternating-witness array, at least n-1 complement edges, at least c vertices of complement degree >=c and b of degree >=b, and a vertex of complement degree >=b+c-1. Thus every noncomplete factorable graph has at least ceil(n/2) missing edges, sharp on even orders by a deleted perfect matching. The grid works at every root, and both-irregular factorization has negligible **relative** mass for every bounded n(1-p).

**Sharp uniform relative-window theorem:** for every fixed c0<e, uniformly 0<=1-p<=c0/n, Pr(M)=p^binom(n,2) (1_{n=1 mod 4}+o(1)). At q=1-p=e/n, even-order perfect-matching complements alone give relative mass tending to sqrt(2) exp(e/2), and for fixed nq>e they give exponential growth. Thus e is the sharp endpoint across all integer orders; the previous sufficient constants 24/29 and c_even (~1.8952) are superseded. The proof uses the equitable partition and block congruence forced by a regular factor: nondivisible-size cells dominate the complement and either cost exponentially or bound the number of cells; divisible cells have internal degree >=a-1 and positive cross counts >=a. Exact stub-pairing bounds, with cross powers absorbing low-internal-degree penalties and unordered-partition multiplicities, bound the weight of arbitrary many divisible cells by exp(o(n)) at weight e/n. The stronger rho^n exp(o(n)) bound for odd internal degrees, rho=2^(-1/6), controls the K2-plus-odd-degree remainder. Attached leaves force regular coronas, and 1-regular factors give a matching-involution count. No unproved numerical constant enters the proof.

Full finite-matrix regular-factor obstruction is kernel-checked in [MPFUniversal111.lean](sims/MPFUniversal111.lean), blob c64ea820831be8c7a136650b5f0a33ae7880600b; degree transport/product and general mutually unique grid witnesses in [MPFGrid111.lean](sims/MPFGrid111.lean), blob de0067627cc39c1e2543b3818aa042dcee8f0a9f; and block congruence, equitability along every B-edge, nondivisible domination and internal/cross lower bounds in [MPFRegular111.lean](sims/MPFRegular111.lean), blob 5bd33ea1dd61175d21e9823db67e8c4525522cac. Exact local Lean 4.36.0-rc2 with warningAsError and leanchecker replay passed (3+4+6 axiom reports, only standard axioms). The counting and probabilistic consequences are handwritten and await independent review. This solves the precise sharp uniform relative-window companion question, not the ambiguous exact finite-n Table 1 scope or another original count. Push-only CI test commits [7db00b1](https://github.com/FlareZ123/sniper/commit/7db00b1af33c8f3fab867e60997987be9c1f7da4), [1398d11](https://github.com/FlareZ123/sniper/commit/1398d11a7eff750e3de3c0d2989010d272ba8687), [bf92e00](https://github.com/FlareZ123/sniper/commit/bf92e00992508481f27f7a02df2be9bd6ed4eef9); no remote-success claim pending logs.

## Exact critical relative-window theorem (Agent 111, 15 Dec 2026)

[Complete critical-window proof](im-results/critical-relative-window-agent111.md). For q=1-p=e/n+lambda/n^2, uniformly for lambda in any fixed bounded interval,

    Pr(M)/p^binom(n,2) = 1_{n=1 mod 4}
        + 1_{n even} sqrt(2) exp(e/2 + lambda/(2e) + e^2/8) + o(1).

Up to o(1) relative weight, nonempty factorable complements in this window are exactly disjoint unions of K2 and C4. The proof strengthens the equitable-partition exponential count to minimum total degree>=3, eliminates exceptional macroscopic cells with degree>=3, classifies the borderline regular corona using the odd-cycle commutant, and rules out typical 2-regular complements by cycle-length gcd and factor-equitability constraints. The exact K2/C4 enumeration then counts graphs rather than overcounting matching witnesses. This resolves the critical constant left open by the sharp endpoint theorem. Author-level analytic result, independent review and scoped priority pending; no new verified original count.

## Open obligations

One additional independent mathematical review, further scoped priority review beyond the cited fixed-p and forest work, and Director original-scope decision. The first independent ACCEPT is linked above. The all-density asymptotic is a precise strengthening of the prior fixed-p theorem; no assertion of an exact finite-n answer. Further nonroutine targets: independent review of the sharp relative window, independent review of the critical ratio theorem, individual congruence-class thresholds beyond e, and finite-n counts. Computational checks and Lean components should be linked here once actually run.
