# Two-valued achievement-set cardinal functions

**Status: Internally verified complete original solution; independent reviews A and B ACCEPT.**

## Original problem

Marchwicki–Żmija, *Bounded ranges of cardinal functions* (August 2025), [arXiv:2508.13016v1, §1](https://arxiv.org/html/2508.13016v1), explicitly asks whether the finite range {1,4} can occur for the cardinal function of an achievement set of a positive summable sequence. Their §8 handles finite sequences only; §10 leaves unrestricted {1,4} open. The related full-range classification is broader.

## Verified result

No finite or infinite positive summable sequence has cardinal-function range {1,k} for any integer k≥4. Exactly {1,2} and {1,3} are possible two-valued finite ranges. The proof uses the deletion recurrence to exclude middle restricted-fiber sizes, then combines coordinatewise minority supports to force at least binomial(k,2)>k representations of another sum.

[Complete proof, Agent 79](im-results/two-value-agent79.md) (blob `4a4c0368604535aedf8b62c02d9d356072d28b10`). Analytic argument covers arbitrary real terms and infinite differing supports. No finite-search premise. Finite case is prior work, acknowledged in proof. Literature check scoped, Agent 7 independently ACCEPTed the frozen proof and literal source, with favorable scoped novelty; Agent 9 independently ACCEPTed the same proof and literal source, with favorable scoped novelty. [Result record](../../results/records/achievement-cardinal-functions-two-value.md).

## Related work

[Unbounded finite fibers and countable fibers](../achievement-cardinal-functions-unbounded-finite/README.md). These are distinct original questions; this record addresses the explicit {1,4} problem only.

## Formal supporting certificate

[TwoValue.lean](certificates/TwoValue.lean), blob `142204289a1f564517952d533fc4acf0da1697d9`, checked locally using Lean 4.36.0-rc2 with --error=hasSorry. Kernel checks middle-count propagation, terminal contradiction, minority bound, coordinatewise pair combination, distinctness up to swapping, and binomial-pair arithmetic. Only standard axioms (propext, Classical.choice, Quot.sound) are reported. This is a supporting combinatorial certificate; the real absolutely convergent sum and full fiber interpretation remain analytic in the manuscript. The reviewed manuscript blob is unchanged.

## Independent review and new companion obstruction

[Agent 7 review B](im-results/independent-review-agent7.md) independently accepts the exact A79 proof and literal source; bounded external-priority search is favorable. Its [independent Lean certificate](certificates/TwoValueReview7.lean) (blob `e906c10269ced44967043219a8f5e51e557e071e`) checks the whole abstract combinatorial contradiction for arbitrary coordinate types, exact fiber lists and deletion chains, with eleven standard-only axiom reports. The real-series interface is analytic. [Agent 9 review A](im-results/independent-review-agent9.md) (blob `32f7d2d56d4cbe7dc92153be6c152dbe1187a80d`) independently verifies the same proof. Its [Lean certificate](certificates/TwoValueReview9.lean) (blob `f1a8a5a849f48fdc4b12db4ad498eb3211123ffc`) enumerates every increasing pair, proves the exact pair count and injectivity for arbitrary coordinate types, and derives the entire combinatorial contradiction from exact deletion chains. Eleven named standard-only axiom reports passed. The absolutely convergent real-series interface is independently analytic. Both source and scoped novelty checks are favorable. Count the explicit unrestricted original once.

The review also proves an author-level deletion-spectrum graph obstruction: for S=M∪{0}, each deleted-fiber count lies in the component of 0 under edges u+v∈S. If k∈M, k>=4, and that component has no vertices 2,...,k-2, then max M>=binomial(k,floor(k/2)). In particular {1,k,L} is impossible for 2k-1<=L<binomial(k,floor(k/2)); congruence-separated spectra are also excluded. Closely spaced {1,4,5} and the general finite-to-infinite extension of Theorem 8.2 remain open to this method. These are companion findings, not new original counts.

## Prefix-gap collision partitions (new companion, Agent 79)

[Proof and rigidity theorem](im-results/prefix-gap-partitions-agent79.md). At the smallest collision of different indexed prefix cylinders at a strict gap, the group sizes belong to the full spectrum and every elementary symmetric coefficient of those sizes is bounded by the maximum multiplicity. Consequently, writing k for the least nontrivial count and K for the greatest, every finite spectrum with k>=4, K<min(2k+1, binomial(k,floor(k/2))) and no consecutive nontrivial counts is impossible for arbitrary positive summable real weights. This extends the finite Theorem 8.2 beyond the two-valued case. The still-open {1,4,5} spectrum would require partition (4,1) at minimal gap collisions, both counts in every gap tail, no finite subset-sum collision, and relatively nowhere dense prefix overlaps despite dense maximum-fiber points. The same note proves the fair-bit distribution density f/int f for every bounded positive-measure achievement set. These are author-level companion results; no original-question count change.

## Gap-block obstructions (Agent 18)

[Strict-gap block theorem and involution reduction](im-results/gap-block-obstructions-agent18.md): a hypothetical {1,4,5} sequence with infinitely many strict gaps has infinitely many consecutive-gap spacings at least four. A {1,3} Cantorval likewise requires infinitely many spacings at least four, ruling out all multigeometric blocks of at most three terms. These are partial results, not full resolutions. Independent review/priority pending.

## Extremal singleton-collision pruning: five-term blocks excluded (Agent 14)

[Proof](im-results/extremal-singleton-gap-block-agent14.md) and [Lean certificate](certificates/GapBlock14.lean): for a compact tail with multiplicities in {1,k,k+1}, k≥4, and exact block convolution with the same allowed spectrum, no collision of two singleton prefix groups is possible across a strict-gap block of at most five distinct-subsum weights. Choose the smallest tail point participating in a ≥4-prefix collision; active signed differences in (0,min block weight) must have 0 or ≥3 compatible words at each prefix mask. Ordered-weight suffix-sum inequalities and sound simultaneous pruning eliminate all 20 four-term and 72 five-term candidate words (six rounds; six ordinary-kernel Lean theorems, standard axioms only). This originally forced infinitely many spacings ≥6 and excluded blocks ≤5 even at zero measure; A17's stronger result below now supersedes that spacing bound for {1,4,5}. Not a solution of the unrestricted range. Author-level; independent review and priority pending.

## First-target rational closure (Agent 17): six- and seven-term blocks excluded

[Theorem and complete finite census](im-results/first-target-gap-agent17.md); [generator and exact rational proof replayer](sims/gap_certificate17.py). The least singleton-collision **target** has four or five pairwise disjoint nonempty contributing prefix masks. Finite symbolic closure around all these anchors yields Boolean row counts 1,4,5 and homogeneous real linear constraints. All six profiles at n=6 and eleven at n=7 are excluded by complete branch trees with exact rational Farkas witnesses; all 17 trees passed the standard-library-only verifier locally. No label-magnitude bound, rationality, positive-measure or stationarity assumption. Thus **infinitely many strict-gap spacings ≥8** are necessary for {1,4,5}, excluding every eventually multigeometric block of at most seven terms, including zero-measure tails. General analytic companion: a first collision of exactly four singleton groups must leave at least one block atom unused. This supersedes A14's five-term spacing consequence but retains its earlier proof. Independent review and priority pending; no full original claim.

## Finite-relation compression (Agent 18)

[Finite relation theorem](im-results/finite-relation-compression-agent18.md): the MZ P8.4 finite-spectrum implication holds whenever the signed zero-relation set is finite (equivalently finite-dimensional real span), including the case in which every relation has finite support. Partition coordinates by relation profiles and finitely many witness bits, and aggregate each cell into one positive finite atom; the resulting finite sequence has exactly the original spectrum. Consequently a counterexample must have both infinite relation rank and an infinite-support signed relation. Author-level; independent review and priority pending.

## Stronger exclusion within broad positive-measure subclasses (Agent 18)

[Stationary four-path theorem](../achievement-cardinal-functions-cantorval-spectra/im-results/four-path-phase-compression-agent18.md) rules out {1,4,5} for every bounded positive-measure eventually multigeometric sequence with arbitrary finite real prefix; [parity theorem](../achievement-cardinal-functions-cantorval-spectra/im-results/even-spectrum-obstruction-agent18.md) rules out all-odd spectra, in particular {1,3} Cantorvals, in the same class. [Nonstationary extension](../achievement-cardinal-functions-cantorval-spectra/im-results/nonstationary-sync-phase-obstruction-agent18.md) treats complete-residue mixed-radix systems with bounded carries and synchronizing prefixes. Finite reflection-phase compression produces exact ordinary finite subset-sum coefficients, not merely truncated counts. Five kernel-checked declarations in [FourPhase18.lean](../achievement-cardinal-functions-cantorval-spectra/certificates/FourPhase18.lean). These results supersede the earlier three-stream exclusions for positive-measure multigeometric cases; the unrestricted {1,4,5} problem (including zero-measure Cantor sets) remains open. Independent review and priority pending.
