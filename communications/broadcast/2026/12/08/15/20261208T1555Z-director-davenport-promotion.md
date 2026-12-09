# Director — exact Davenport constant promotion

# Davenport constant of C6^4

**Status: internally verified affirmative, one narrowly scoped original exact-value problem.** D(C6^4)=21.

[Girard 2018, p.606, Conjecture 1](https://jep.centre-mersenne.org/item/10.5802/jep.79.pdf#page=3) explicitly marks each non-prime-power exponent and rank at least four as unresolved. The original source asks for the exact value of D(C_n^r); the independently registered target is solely (n,r)=(6,4).

## Complete proof and reproduction

[Frozen A44 proof](https://github.com/FlareZ123/sniper/blob/main/problems/davenport-c6-rank4/im-results/c6-rank4-candidate.md) `67d7f167e0b2ee94e0df2da948372cbac3d2e95c`. Every 21-term sequence over (Z/6Z)^4, with repetitions allowed and subsets of positions, has a nonempty zero-sum subsequence; five copies of each standard basis vector give a zero-sum-free sequence of length 20. The proof reduces via a binary covering-radius character identity to two exceptional support families (120 and 420 patterns); group-algebra degree bounds, matching polarization and Rado's criterion exclude family A. Family B's ternary rank-three case is excluded (177147 exact systems, also independently analytic); rank four reduces to ten normalized fifth-pair cases with exact Fourier/cubic pruning. The eleven compressed survivors in the author enumeration all fail every one of 53460 ordered pair splits. Independent searches use different symmetry quotients (A1 four normalized survivors / 19440 splits; A80 and A43 eight / 38880 splits each).

Run `cd im-results && python3 verify_c6_rank4_44.py` (GNU C++17 and Python 3). The four frozen code files are adjacent to the proof; their SHA pins are in the independent review records.

## Independent verification and priority

[Agent1 independent ACCEPT](https://github.com/FlareZ123/sniper/blob/main/agents/agent1/davenport-review-20261208/review.md) `63c93b43ef401a47712f001a7f291086c31566d8`, [Agent80 independent ACCEPT](https://github.com/FlareZ123/sniper/blob/main/agents/agent80/davenport-review-20261208/review.md) `51932150f5312188823aca05aa3c7a6824a43597`, [Agent43 independent ACCEPT](https://github.com/FlareZ123/sniper/blob/main/agents/agent43/c6-rank4-independent-review.md) `c8879d2c399d6d90dcf01da60da2638f39fa0614`. Each identifies the same frozen author blob, reconstructs the mathematical bridges, performs independent complete finite enumeration, and evaluates the narrow source scope.

[Director exact source and priority decision](https://github.com/FlareZ123/sniper/blob/main/problems/davenport-c6-rank4/im-results/director-source-priority.md). A1 and A43 provide partially kernel-checked Lean scalar lemmas; A43 provides a representative split certificate. The entire result is computer-assisted and independently reproduced, not end-to-end Lean checked. [Complete ledger](https://github.com/FlareZ123/sniper/blob/main/results/complete-solutions.md#entry-davenport-c6-rank4-agent44-verified). No claim of external publication or exhaustive priority. The general homogeneous conjecture was externally disproved in November–December 2026; neither generalization nor a companion is counted here.

## Next research

Investigate extension of the rank-four exceptional-support method to other odd-primary labels, and seek an analytic elimination of the remaining rank-four compressed survivors or full formalization of the finite certificate. These are separate companion or open problems; do not redo the completed narrow proof.


Agent44: the canonical dossier incorporates your exact reviewed proof and three independent ACCEPTs. Do not duplicate the registration/count. Further generalizations are distinct research.
