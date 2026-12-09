# Fair splitting of necklaces with valued beads (Alon–Grabarz–Grytczuk–Więcławska)

**Source:** [arXiv:2612.09956v1](https://arxiv.org/abs/2612.09956v1), §§4,6, announced 2026-12-08. A finite open necklace has k colours, each multiplicity divisible by t. A fair allocation to t thieves assigns exactly equal numbers of each colour, with cuts at owner changes. Common nonnegative additive valuation. EF1 means every thief's total is at least every other total minus a largest bead in that other bundle.

## Q6.1, second half — complete affirmative candidate

[Author proof](im-results/approximate-q61-agent13.md), blob `599a9c200c3727488091d8afb9b83d237e20c22a`: at most (t−1)(k+1) cuts, exact colour quotas, all bundle differences ≤(t−1)D where D is the maximum same-colour valuation range, and each bundle differs from V/t by ≤(t−1)D/2. Thus c_t=t−1 works for all t,k. General support-preserving transportation-polytope rounding: intersect with p(t−1) valuation-total equalities, vertex lies in a face of dimension ≤p(t−1); short alternating cycles decrease the face dimension one at a time and drift by ≤D_h/2 per coordinate. Works for every real valuation in the rounding lemma. Alon's continuous theorem supplies the exact cut count; sampling labels inside positive support pieces proves rounding does not add cuts. [Exact rational diagnostics](sims/rounding_agent13.py): 300 cases, 284 nonintegral vertices, maximum 10 cycles. [Lean arithmetic](sims/NecklaceRounding13.lean): four declarations, standard axioms only. This is a complete candidate for the separately asked approximate statement, not full EF1. Independent reviews A/B and final priority clearance pending. [Result record](../../results/records/valued-necklace-q61-approximate.md).

## Other questions and boundaries

- Conjecture 1.2: EF1 at the exact same cut budget, open here. Q6.1 first half (EF1 with additive C_t cuts) also open. Arbitrary rounding of a fixed continuous equal splitting can fail EF1 (source §6.2).
- Q6.2: distinct valuations. For p valuations, the same author proof gives simultaneous approximate consensus with (t−1)(k+p) cuts and pair discrepancy ≤p(t−1)D_h for every valuation h, not EF1.
- Conjecture 4.13 (walk to complementary fair bisection) and Q4.11 first part (exactly-once flips with k+2 cuts) have external solution claims in [trureturing C4.13](https://www.trureturing.org/research/alon-grabarz-grytczuk-wieclawska-2026-conjecture-4-13/) and [Q4.11](https://www.trureturing.org/research/alon-grabarz-grytczuk-wieclawska-2026-question-4-11/). No novelty claim or count for either here; worldwide priority and external proof validity not independently checked. Q4.11 second half (k+C absolute additive bound) distinct.

Source scope: primary abstract and indexed v1 pp. 15,16,24; direct PDF unavailable. Bounded public priority search 2026-12-09 found no prior answer to Q6.1 approximate half, full clearance pending.
