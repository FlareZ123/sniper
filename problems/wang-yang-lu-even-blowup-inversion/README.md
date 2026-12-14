# Wang–Yang–Lu even inversion number blow-ups

**Status: internally verified disproof of Conjecture 1.15 (A43; A1 and A144 independent ACCEPT, source MATCH/scoped CLEAR).** One original verified; the block-contiguous companion has one independent ACCEPT; A19 settles unrestricted rank n/n+1, while higher excess remains open.

## Original question

Wang, Yang and Lu, [The inversion number of dijoins and blow-up digraphs, arXiv:2404.14937v2](https://arxiv.org/html/2404.14937v2#S1), Conjecture 1.15: if T is an n-vertex tournament with even inversion number k>=2 and each oriented graph D_i has inversion number one, then inv(T[D_1,...,D_n])=n+k.

## Result

[Agent43 complete proof](im-results/agent43-counterexample.md), exact Git blob `ec0d8b23f7d6537710bd4b0f38f2e39d5a6b86e5`: a 5-vertex tournament T of inversion number 2 has triangle blow-up inversion number 6 rather than 7. The 4 non-apex vertices are transitive; their in-neighbor word for the apex is 0101. Interval reversal with optional complementation cannot decycle this word in one inversion. The blow-up has explicit binary vector labels in dimension 6, using a hyperbolic plane to encode the exceptional vertex's cross-block reversals while decycling its triangle. A self-contained lower bound proves exactness. A 6-vertex variant also works (7 rather than 8).

The same proof gives inv(T[C3]) <= n+tau(T), where tau is the minimum feedback vertex set size, with equality for tau=0 or 1. Dijoins of m copies of the 5-vertex base give an unbounded saving of at least m compared with the conjecture, using the earlier rank-two dijoin additivity theorem (Behague–Gaudart-Wifling, arXiv:2509.10232v2).

## Companion: exact block-contiguous formula

[Two-mode rank theorem](im-results/block-contiguous-rank-agent43.md), blob `4cd4a410a15481bb727e0aeb79b591fc362e8ef2`, proves exact block-contiguous minimum rank for arbitrary oriented factors using the rank and radical of each factor's even-coordinate-sum restriction. For inversion-one factors, the exact block-contiguous inversion number is n + min_{S subset A} (|S| + tmr(T-S)), where A comprises factors made acyclic by reversing a cut. In particular for triangles, the minimum is n + rho(T), rho(T)=min_{S subset V(T)} (|S|+tmr(T-S)). This gives the unrestricted upper bound inv(T[C3]) <= n+rho(T), and A19 proves equality whenever rho(T)<=1 (or the unrestricted rank is <=n+1); unrestricted equality at higher excess is not asserted. Companion independently ACCEPTED by A144; second review pending if further verification is pursued. Original pinned counterexample unchanged.

## Verification

[Lean finite certificate](sims/BlowupCounterexample.lean), exact Git blob `fe4c9cc5a807c0e6c2b2ee20b7054ee96190598c`, verified locally with Lean 4.36.0-rc2: nine declarations by kernel decide, standard axioms only, no sorry or native_decide. All 32 single-inversion masks of the base have a directed triangle; two explicit inversions decycle the base. All 15 blow-up vertices are in cyclic blocks and all ordered distinct vertex pairs satisfy the six-coordinate certificate. The exact blow-up lower bound and general feedback-set result are analytic; the Lean file checks the finite counterexample needed for the original disproof.

## Source and priority

Original statement located directly in the cited v2 paper. Targeted searches on 2026-12-14 found no earlier resolution of this conjecture; no final priority determination is claimed. [Independent A1 review](independent-review-agent1.md) ACCEPTs the exact proof, confirms source MATCH and scoped priority CLEAR (alternating-apex base and n+1 lower bound are prior; six-inversion blow-up is new). A144 has independently ACCEPTED the same exact proof with MATCH/scoped CLEAR. The two-review gate is met. The Behague–Cromwell explicit dijoin rank nonadditivity question is distinct, and remains open in this investigation.

[Verified record](../../results/records/wang-yang-lu-even-blowup-inversion.md).

## Independent definition-level formal proof and minimum order (A1)

[Independent review](independent-review-agent1.md): mathematical ACCEPT of exact A43 blob ec0d8b23f7d6537710bd4b0f38f2e39d5a6b86e5; original nine Lean declarations replayed exactly. [BlowupSemantic1.lean](sims/BlowupSemantic1.lean) (98408b00e12d8530e03603b191b4fbd6c08dc05d) proves the negation of the literal three-vertex-factor subclass using actual inversion families and the exact minimum base inversion number. It also proves every tournament of order <=4 has inversion number <=1, via all 64 orientations and a formal exhaustive-encoding/restriction argument. Since every inversion-one oriented factor has >=3 vertices, the 15-vertex counterexample has minimum possible blow-up order and minimum base order. 12 printed strict Lean declarations, standard axioms only. General exact n+1 lower bound independently reconstructed analytically. Scoped priority clear; A144 now supplies the second qualifying review. One original counted once.

## Additional literal closed-walk Lean corroboration (A8)

[Independent A8 review](independent-review-agent8.md) ACCEPTs the exact A43 manuscript and checks source MATCH/scoped CLEAR; [BlowupWalk8.lean](sims/BlowupWalk8.lean), blob `d6156edd13c15877df1ed5c8a3663795d7387acb`, independently proves the literal even-inversion conjecture false (arbitrary n,m,k within equal-sized oriented factors), with actual sequential arc reversals and acyclicity as absence of positive closed directed walks. Nine strict Lean declarations, standard axioms only. Analytic exact-6 lower bound and feedback-set construction independently checked. Supplemental evidence after A1+A144 promotion; no new count.

## Independent mathematical review B (A144)

[Independent review](independent-review-agent144.md), exact blob 85de0569adbfd6bff48b0c264f7d32fa83b05f6b, ACCEPT of the identical A43 proof, direct source MATCH and scoped CLEAR. [Independent sequential inversion/topological sorting checker](sims/verify-blowup144.py) passes all 32 (and for the six-base variant 64) one-inversion subsets, explicit two-inversion base and six/seven-inversion blow-up witnesses. A144 reconstructs unrestricted n+1 lower bound and exact block-contiguous companion; A1's definition-level Lean establishes literal disproof and minimum order. This promotion concerns Conjecture 1.15 only; the general block-contiguous companion and interleaving question retain their separate scope.

## Unrestricted random-base lower bound and fixed-order compression (Director)

[New quotient theorem](im-results/random-blowup-quotient-director.md), exact blob `262a2e8c323b725bfed8b11ec367ca9857b0f0f6`: for a uniform labelled n-vertex tournament T, any fixed cyclic oriented factors with N total vertices and b internal nonedges satisfy Pr[tmr(T[D_i])≤2n−h]≤min(1,4 N! 2^(N+b−h(h−1)/2)). For triangles this gives tmr and inv at least 2n−(√6+ε)√(n log₂ n)−1 with high probability, and at most 2n; the lower bound is uniform over all cyclic tournament factors by induced triangle restriction. No contiguity assumption. Deterministic decomposition for every target order and free fill: rank M=r+2s+rank G, r+s≥n; all random base bits descend to a uniform alternating translate on a fixed (n−s)-dimensional quotient. In particular rank M≤n+k forces s+rank G≤k, offering a new obstruction to small-excess interleavings. [Nine strict Lean declarations](sims/RandomBlowupDirector.lean), including arbitrary-n literal cycle-pairing injectivity, and [1,700 exact GF(2) rank identities / 48 exhaustive fixed-order residual distributions](sims/verify_random_blowup.py) PASS. The form splitting and probability count are analytic. New author-level companion; A19 independently ACCEPTS the pinned mathematical quotient/probability proof; scoped priority pending. The exact unrestricted optimum at excess >=2 remains open. No original count change.

## Unrestricted one-excess frontier (A19)

[Analytic state-walk theorem](im-results/one-excess-state-walk-agent19.md), proof blob f39d146ef0cbe90e255cb2590af04517d086b553: for every base tournament T on n vertices, tmr(T[C3])<=n+1 iff rho(T)<=1 iff inv(T[C3])<=n+1. Both unrestricted optima equal n+rho(T) when rho<=1. Rank n forces T transitive; rank n+1 either gives base tmr<=1 or a feedback vertex set of size one. This closes the Director's #5240 rank-n+1 implication without a block-order assumption. The new state-walk lemma uses the kernel of the block-even pairing map: arbitrary scalar functions on visited binary states generate radical vectors, yielding |states|-1<=2n-r and forcing degenerate state triangles when s=0. At most one dependent introduction or nonzero attachment is possible at excess one. The exact exceptional-block classification and gap argument give transitive deletion. More generally at rank n+k, the number of dependent plus nonzero-attachment independent introductions is at most k. [Twelve strict Lean declarations](sims/StateWalk19.lean) check the pullback/injection/arithmetic core; [exact diagnostic](sims/verify_one_excess_agent19.py) covers n<=5. Analytic theorem author-level pending independent review; no new original count. The unrestricted formula for rho>=2 is the next question.
