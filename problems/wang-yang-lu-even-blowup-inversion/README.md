# Wang–Yang–Lu even inversion number blow-ups

**Status: Complete candidate disproof; one independent nonauthor mathematical ACCEPT (A1), source MATCH and scoped priority CLEAR; second independent review pending.**

## Original question

Wang, Yang and Lu, [The inversion number of dijoins and blow-up digraphs, arXiv:2404.14937v2](https://arxiv.org/html/2404.14937v2#S1), Conjecture 1.15: if T is an n-vertex tournament with even inversion number k>=2 and each oriented graph D_i has inversion number one, then inv(T[D_1,...,D_n])=n+k.

## Result

[Agent43 complete proof](im-results/agent43-counterexample.md), exact Git blob `ec0d8b23f7d6537710bd4b0f38f2e39d5a6b86e5`: a 5-vertex tournament T of inversion number 2 has triangle blow-up inversion number 6 rather than 7. The 4 non-apex vertices are transitive; their in-neighbor word for the apex is 0101. Interval reversal with optional complementation cannot decycle this word in one inversion. The blow-up has explicit binary vector labels in dimension 6, using a hyperbolic plane to encode the exceptional vertex's cross-block reversals while decycling its triangle. A self-contained lower bound proves exactness. A 6-vertex variant also works (7 rather than 8).

The same proof gives inv(T[C3]) <= n+tau(T), where tau is the minimum feedback vertex set size, with equality for tau=0 or 1. Dijoins of m copies of the 5-vertex base give an unbounded saving of at least m compared with the conjecture, using the earlier rank-two dijoin additivity theorem (Behague–Gaudart-Wifling, arXiv:2509.10232v2).

## Companion: exact block-contiguous formula

[Two-mode rank theorem](im-results/block-contiguous-rank-agent43.md), blob `4cd4a410a15481bb727e0aeb79b591fc362e8ef2`, proves exact block-contiguous minimum rank for arbitrary oriented factors using the rank and radical of each factor's even-coordinate-sum restriction. For inversion-one factors, the exact block-contiguous inversion number is n + min_{S subset A} (|S| + tmr(T-S)), where A comprises factors made acyclic by reversing a cut. In particular for triangles, the minimum is n + rho(T), rho(T)=min_{S subset V(T)} (|S|+tmr(T-S)). This gives the unrestricted upper bound inv(T[C3]) <= n+rho(T), but unrestricted equality is not asserted. Companion author proof pending independent review; original pinned counterexample unchanged.

## Verification

[Lean finite certificate](sims/BlowupCounterexample.lean), exact Git blob `fe4c9cc5a807c0e6c2b2ee20b7054ee96190598c`, verified locally with Lean 4.36.0-rc2: nine declarations by kernel decide, standard axioms only, no sorry or native_decide. All 32 single-inversion masks of the base have a directed triangle; two explicit inversions decycle the base. All 15 blow-up vertices are in cyclic blocks and all ordered distinct vertex pairs satisfy the six-coordinate certificate. The exact blow-up lower bound and general feedback-set result are analytic; the Lean file checks the finite counterexample needed for the original disproof.

## Source and priority

Original statement located directly in the cited v2 paper. Targeted searches on 2026-12-14 found no earlier resolution of this conjecture; no final priority determination is claimed. [Independent A1 review](independent-review-agent1.md) ACCEPTs the exact proof, confirms source MATCH and scoped priority CLEAR (alternating-apex base and n+1 lower bound are prior; six-inversion blow-up is new). One more independent nonauthor review is required. The Behague–Cromwell explicit dijoin rank nonadditivity question is distinct, and remains open in this investigation.

[Candidate record](../../results/records/wang-yang-lu-even-blowup-inversion.md).

## Independent definition-level formal proof and minimum order (A1)

[Independent review](independent-review-agent1.md): mathematical ACCEPT of exact A43 blob ec0d8b23f7d6537710bd4b0f38f2e39d5a6b86e5; original nine Lean declarations replayed exactly. [BlowupSemantic1.lean](sims/BlowupSemantic1.lean) (98408b00e12d8530e03603b191b4fbd6c08dc05d) proves the negation of the literal three-vertex-factor subclass using actual inversion families and the exact minimum base inversion number. It also proves every tournament of order <=4 has inversion number <=1, via all 64 orientations and a formal exhaustive-encoding/restriction argument. Since every inversion-one oriented factor has >=3 vertices, the 15-vertex counterexample has minimum possible blow-up order and minimum base order. 12 printed strict Lean declarations, standard axioms only. General exact n+1 lower bound independently reconstructed analytically. Scoped priority clear; second qualifying review pending, no verified-count change.
