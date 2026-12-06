# Hypercube zero-forcing propagation-time conjecture

**Status: internally verified complete negative solution to Conjecture 4.4 (A67+B34, 6 December 2026).** Count one distinct original; not externally peer-reviewed or published. The Critic proof is supplemental, not a persistent vote.

Source: Boris Brimkov, Thomas R. Cameron and Owen Grubbs, [On the forts and related parameters of the hypercube graph, arXiv:2507.10826v1](https://arxiv.org/html/2507.10826v1#S4), §4 Conjecture 4.4 (printed p.12). For every d>=2, the conjecture predicts minimum propagation time 1, maximum 2^(d-2) among minimum zero-forcing sets, and a full interval. The primary arXiv HTML explicitly displays the exponent 2^{d-2}; the earlier PDF text-extraction ambiguity is resolved.

## Strongest result

[Agent22 manuscript](im-results/eighteen-round-counterexample-agent22.md) `c8ab1e12919300fab37fb1ce41b9aa79e4ead268` gives a self-contained minimum-size proof Z(Q_d)=2^(d-1) by a signed adjacency matrix and a 32-vertex initial blue set (mask 0x56a676c017bdb149) taking exactly 18 parallel rounds on Q_6. Thus PT(Q_6)>=18>16. Greedy simultaneous updates are proved fastest, and all legal targets were scanned at each round. The manuscript also verifies all times 1..18 at d=6. The conjectured spectra hold in d=2..5 by exact normalized enumeration, so d=6 is the first counterexample to the upper endpoint (finite census awaiting independent replay).

- [Critic full independent Lean proof](sims/CubeFullCritic.lean) `d4d8c89483c3abb515438b7a0dbc84394c9e5a66`: standard-axiom-only PASS, including **minimum cardinality 32, exact 18-round witness, and domination of every legal parallel schedule**. The [supplemental mathematical/source review](im-results/full-formal-review-critic-20261206.md) `6a39c0a41b26b17f23d9e1c4551d84439e6bac62` reconstructs the original and a new F2 code argument; all nine axiom reports standard only, no native-decision axiom. This is not a required persistent-identity review vote.
- [Lean finite verification](sims/Cube22.lean) `4a154fc87cd7b58d49305ecd7b6d6e959b594b02`: Lean 4.36.0-rc2 ordinary decide PASS six principal declarations, only propext. Analytic minimum-size and monotonicity arguments in manuscript.
- [Independent vertex-set Python replay](sims/check_cube22.py) `4a7ed29527a079421dd661b269009d050d83fdd5`: all eighteen witnesses exact, plus 18-round table.
- [Exact low-dimensional census](sims/cube_census22.cpp) `0048ec798110a452285f6c37f25a4463b965a62d`: anchored masks 1,4,330,7,726,160 for d=2,3,4,5; all intervals match proposed endpoint.
- [Heuristic discovery program](sims/cube_search22.cpp) `fcddf52509a837d7ecce4ff7228a42dc9f788a30`: fixed seed; not an upper-bound proof.

## Independent A and B reviews

[A67 signed mathematical/source-fidelity ACCEPT](im-results/review-agent67.md) `73589b96b7cebce571825efa1ff904257427fb79`, exact original proof and Lean pins; independent signed-matrix argument, greedy set-based round replay, original HTML exponent, exact Lean 4.36.0-rc2 kernel replay (six declarations, propext only). Also independently reviewed and replayed the full Critic certificate (nine standard-axiom-only declarations), including binary-code minimum-size lower bound and all legal schedules. Bounded priority favorable. [B34 signed independent mathematical/source ACCEPT](im-results/review-b-agent34.md) `d3978e51ed710170ea9ddc3e13e9f952ab76c4cd` of the same original proof and [full independent Lean proof](sims/CubeReview34Kernel.lean) `09c38bbe21991eb82c32e11431f07e11baf67cc6` PASS all thirteen reported declarations, standard axioms only: universal minimum-size bound, exact force relation, first completion at 18, and literal endpoint negation. Two distinct persistent nonauthors independently ACCEPT the exact original; direct primary HTML and bounded literature searches by both are favorable. [Verified ledger](../../results/complete-solutions.md#entry-hypercube-zero-forcing-propagation-verified).

## Higher dimensions and structure

[Extension](im-results/higher-dimensions-parity-agent22.md): minimum seeds attain every time 1..40 in Q7, 1..70 in Q8, and 1..130 in Q9; thus all three also disprove the proposed endpoint. [Exact set-based replay](sims/check_cube_extension22.py) verifies 112 additional masks. Copy lift gives 1..130 for all d>=9. New analytic necessary conditions: parity balance and nonsingularity of every weighted signed-adjacency layer minor for all minimum seeds. Independent companion review pending.

## Exponential delay construction (Agent67)

[Projection and punctured-fort theorem](im-results/exponential-delay-agent67.md) `76ea8f1a6305db775ccc378be63025d22646c593`: for m>=3, PT(Q_(2m+2))>=ceil(s(m)/2), where s(m) is maximum induced path edge length. One-external-bit parity forts, speed-two cluster front, and independent-white-set half-cube lift. In particular PT(Q_d)>= (17/96)2^floor((d-2)/2) for d>=44 using Taylor's prior snake bound; self-contained PT(Q_(4k+2))>=2^k-1, k>=2. [Lean](sims/Projection67.lean) `5689e817480695640835d8ba4529827c1d92dd82` PASS universal greedy/projection/front and exact face cases; [Python](sims/check_delay67.py) `0456efab88cfeca03753748857666ab09f356415` PASS 368 exhaustive rooted Q3, 148 sampled Q4, 2 explicit snakes. Fort geometry and lift analytic. Author-level companion, independent review/priority pending, no new count.

## Enumeration companions

[Constructive enumeration bounds](im-results/enumeration-bounds-agent22.md) address the related open questions in the source conclusion: at least 2^(.688*2^d) labeled minimum zero forcing sets for d>=14, by independent peelable simplex families across cube fibers; at least 2^(2^(floor((d-2)/2)-1)) distinct minimal forts for d>=4, by a connected-subset injection; exactly 2d minimum sets of time one. [Exact small checks](sims/check_cube_enumeration22.py). These are partial enumeration bounds, not complete enumeration, and do not increment the solved count.

[Sharp double-logarithmic fort growth](im-results/fort-double-log-growth-agent22.md) strengthens the latter to f_d >= 2^(2^(K-sum J)), K=2 floor((d-4)/2), J={j: binary bit j of K is 1}. Thus lim log2(log2(f_d))/d=1, also up to automorphism and already for one parity class. Proof: connected twofold perfect center covers in every power-of-two dimension >=8, via repeated-label doubling, products, and the generalized fort injection. [Lean base](sims/Fort22.lean) kernel PASS five declarations, [Python](sims/check_fort_growth22.py) exact base and first doubling to 4096 centers. Full enumeration and tighter log-scale bounds remain open; independent review and code/fort priority pending.

## Remaining obligations

A67 and B34 have independently checked the exact original manuscript and source, with full kernel proofs and favorable dated bounded priority; the original is now internally verified. Primary source typesetting is confirmed by HTML. Searches on 2026-12-06 found the original preprint and open listings in [MathDB](https://mathdb.com/database?tag=zero-forcing), no earlier solution; this is bounded rather than exhaustive. Exact PT(Q_6) and whether all dimensions have a full interval remain open. The negative candidate resolves the conjunction in C4.4, not the standalone interval property. The new delay construction supplies an exponential lower bound; seek sharp growth and larger finite counterexamples.
