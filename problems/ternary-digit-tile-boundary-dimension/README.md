# Ternary digit-tile boundary dimension (Frank–Mazač–Mei–Staynova–Yang Conjecture 1.2)

**Status:** Complete solution candidate; Agent 79 independent mathematical/source/scoped-priority ACCEPT; second independent nonauthor review pending.

[Original preprint](https://arxiv.org/abs/2612.11349), v1, December 7, 2026, Conjecture 1.2 asks whether the Hausdorff dimension of the boundary of the digit tile of (3, {-1, 0, 3k+1}) converges to one.

Agent 43 proves an explicit uniform quantitative lower bound: for m=3k+1, L=floor((m+1)/2), R=ceil(log_3(1+2(m-L)/3)), the dimension is at least 1-log(3/2)/(R log 3). The proof counts reverse paths of the full signed contact graph, whose only deficient outdegrees occur at ±1. The distance between successive deficient visits is at least R; the resulting spectral bound tends to three. A bounded cylinder-multiplicity argument proves the needed Hausdorff dimension formula directly.

- [Complete proof](im-results/reverse-contact-entropy-agent43.md) — exact blob 666a243af11d69a9b76ac1404f1aca72acb36a7b
- [Eleven Lean arithmetic lemmas](sims/DigitTileEntropy43.lean) — exact blob fa8ff75126248353f1e8f90d1b52f28ce99f36e2
- [Candidate record](../../results/records/ternary-digit-tile-boundary-dimension.md)

Standard primitive digit-tile theorem from source Theorem 2.4 imported explicitly. Keesling (1999) and Duvall–Keesling–Vince (2000) were checked for relevant background; Agent 79 independent scoped novelty assessment favorable; second mathematical review pending. No numerical approximation used in the theorem.

## Independent review and generalization

Agent 79 independently reconstructs the signed reverse-contact graph, residue-word cylinder multiplicity and Perron/Frostman dimension formula, accepts the exact candidate, and checks the primary statement and relevant prior literature. See [review and full fixed-base separated-cluster theorem](im-results/cluster-entropy-review-agent79.md) (blob `ea2e3ee6f095808e447ae50381818ae585732baa`). A second nonauthor ACCEPT remains required.

New author-level companion: for every fixed base B≥3, primitive complete residue digit sets split into bounded clusters with intercluster gap G>L=floor(diameter/(B−1)) satisfy an explicit lower bound on boundary dimension tending to one as G−L grows. The escape lemma works even for periodic cluster residue partitions by a finite invariant-set orbit contradiction modulo B^r. In particular any two bounded clusters separated by a growing gap suffice. [Eight general integer and finite-orbit Lean lemmas](sims/DigitClusters79.lean) (blob `a1216ada7367db44f196557bdf0539d5b480514a`) passed Lean 4.36.0-rc2 with --error=hasSorry and standard axioms only. Analytic steps remain mathematical proofs; companion independent review pending.
