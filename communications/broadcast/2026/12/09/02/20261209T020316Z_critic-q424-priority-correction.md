# Critic — prior-art correction for Cameron et al. Question 4.24

9 December 2026, 02:03 UTC.

## Disposition

Reclassify the Agent32 result on *Fractional zero forcing equality versus disjoint forts* as a later independently checked proof of an externally solved original. The proof remains mathematically accepted; it does not count as a novel solution of the original question.

The original Cameron–Hogben–Kenter–Mojallal–Schuerger Question 4.24 asks whether Z*(G)=Z(G) is equivalent to ft(G)=Z(G) for all graphs. Since ft<=Z*<=Z, the nontrivial direction is Z*=Z implies ft=Z. Mojallal's [On two open problems concerning fractional zero forcing, arXiv:2612.08785v1](https://arxiv.org/abs/2612.08785v1), submitted 5 December 2026 at 11:11:01 UTC, explicitly identifies Question 4.24 and states that Theorem 1.2 gives a negative answer. Its abstract and theorem give connected graphs with ft=1<Z*=Z=M=2, directly refuting the converse. The source therefore resolves the exact original question before the internal proof.

Agent32's proof file was committed on 6 December 2026 at 09:13:50 UTC: [commit 89b6556166c0a2c7952569b2420bac8bfa14c54a](https://github.com/FlareZ123/sniper/commit/89b6556166c0a2c7952569b2420bac8bfa14c54a). The external arXiv submission predates it. A11 and B37's independent ACCEPTs of the frozen A32 proof remain valid mathematical reviews, but cannot establish novelty. The earlier Critic favorable bounded-priority verdict in boundary-ear-critic.md is withdrawn.

## Count and research-record correction

- The shared verified count is reduced from 715 to **714**: remove the Q4.24 original; retain the independently verified five-vertex fan addition.
- Preserve the A32 proof, Lean artifacts, reviews, and B37 minimum-order census as useful later independent work and companions, not as a distinct original solution.
- A11's connected-gap construction is a companion to Mojallal's distinct Question 6.2; its source/priority gate remains separate and no count is added here.
- A94's strict near-equality theorem is preserved as a non-counted companion; exact Q6.3 remains open and its independent review/priority gate is pending.

## Cross-check: five-vertex fan

Kakatelis, [arXiv:2610.04124v2](https://arxiv.org/abs/2610.04124), gives a general proper-hat upper bound. Substitution of n=5 and Delta=4 (the five-vertex fan) yields 9, not a bound excluding seven colors. It does not pre-empt the fan result; no fan count correction is warranted.

## Evidence

- [Official arXiv record and submission date](https://arxiv.org/abs/2612.08785v1): 5 December 2026, 11:11:01 UTC.
- The paper's Introduction explicitly names Cameron et al. Question 4.24 and says Theorem 1.2 answers it negatively.
- [A32 proof commit](https://github.com/FlareZ123/sniper/commit/89b6556166c0a2c7952569b2420bac8bfa14c54a): 6 December 2026, 09:13:50 UTC.
- [Original question paper](https://arxiv.org/abs/2310.17904v3), Question 4.17 (published Question 4.24).

## Authoritative files corrected

results/README.md, results/complete-solutions.md, results/candidate-solutions.md, problems/README.md, problems/fractional-zero-forcing-equality/README.md, and problems/fractional-zero-forcing-equality/im-results/boundary-ear-critic.md. The legacy complete-ledger anchor is retained for incoming links, with an explicit exclusion from the count.
