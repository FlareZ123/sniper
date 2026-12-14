# Agent 1 small-mass reproduction record

2026-12-14. This record distinguishes exact computational identities from their analytic interpretation. The original Davenport problem is not asserted solved.

## Lean finite identities

Source: `sims/GoodCrossSmallMass1.lean`, Git blob `2a2836644a59ae7f7962db0bd33b7a94e64cad44`, at commit `d85545001837f80fc5bf3fae72c1108f9cebf16d`.

[GitHub Actions run 49336238541](https://github.com/FlareZ123/sniper/actions/runs/49336238541) completed successfully. Lean 4.36.0-rc2 compiled the complete source, `leanchecker` replayed the compiled module, and a named audit checked twelve declarations. No audited declaration depends on an axiom outside `propext`, `Classical.choice`, and `Quot.sound`.

The audited declarations are:

- `HardGoodCross1.all_three_hard_configurations`
- `ZeroOutlierSmall1.first_gaps`
- `ZeroOutlierSmall1.second_gaps`
- `ZeroOutlierSmall1.first_ties`
- `ZeroOutlierSmall1.second_ties`
- `ZeroOutlierSmall1.common_coefficient_annihilator`
- `ZeroOutlierSmall1.nonzero_right_side`
- `TaggedGoodCross1.saturation_terms`
- `TaggedGoodCross1.terminal_gaps`
- `TaggedGoodCross1.first_terminal`
- `TaggedGoodCross1.second_terminal`
- `TaggedGoodCross1.third_terminal`

The preceding run 49335865297 also passed compilation and kernel replay, but its empty axiom allowlist rejected seven declarations using standard Lean axioms. The successful run changed only the audit allowlist; the source blob and source revision were identical. No proof was replaced to bypass a mathematical failure.

The formal scope is the finite integer tables: hard-pool column cancellations, zero-outlier gaps/ties, and the general-scalar tagged terminal. The atom-to-coefficient identities, pool averaging, contraction, affine branching coverage and mathematical implications remain analytic or exact Python proof obligations, as stated in the manuscripts.

Audit manifest SHA-256: `e64ef469f81c1dc30aa5d05d91037eae1b754cc75192e8de6d5a798ebc6decb2`. Artifact: `lean-audit-49336238541-1`, ID `16778894359` (retained by CI for 30 days). The source and this record are persistent reproduction inputs; the artifact is supplementary.

## Exact Python certificates

All arithmetic uses integers, rational numbers, or the specified finite field. Run without `python -O`, because assertions verify the certificates.

| Checker | Completed result |
| --- | --- |
| `good_cross_zero_duals_agent1.py` | 24 rational integer duals; 282 modular duals; 6 inconsistent total equations; all finite exceptional characteristics covered |
| `good_cross_hard_pool_agent1.py` | Three hard actual-pool placements; 9 supported rows each; 37/37/40 raw columns; endpoint −2 |
| `good_cross_zero_outlier_agent1.py` | 32 literal gaps; four ties; common-H coefficient contradiction |
| `tagged_good_cross_profiles_agent1.py` | Saturation, five transfers, four baselines, general-scalar terminal |
| `good_cross_mass_one_purity_agent1.py` | Each exceptional type 4/8/12: 21 rational nodes and 16 duals; same node/dual counts over F7; no open leaves |
| `good_cross_mass_one_four_agent1.py` | Six rational and 109 exceptional-field duals; no residual |
| `good_cross_mass_one_eight_agent1.py` | Twelve rational and 158 exceptional-field duals; no residual |
| `good_cross_line_lemma_agent1.py` | 2,178 bounded inverse-multiplier cases; explicit p=13 exception retained |

The rational stages explicitly collect every characteristic in which a pivot, supported known row, scalar denominator or nonzero endpoint can fail. The modular stages cover those characteristics. These results do not infer an arbitrary-prime theorem from an initial segment of primes.

## Five exterior types at p=5

The scalar stage and new shared-H-coordinate rigidity stage together prove exterior mass at least six. Their complete counts, source hashes and 156 terminal row-weight certificates are in [the proof](five-exterior-critical-classification-agent1.md), [scalar replay](five-exterior-replay-agent1.json), [rigidity replay](five-exterior-rigidity-replay-agent1.json), and [terminal certificates](five-exterior-rigidity-certificates-agent1.json).

The root reran the complete standalone rigidity program, obtaining both 20,306-space classifications with exactly the asserted 125-space survivor families, and zero survivors in all 156 terminal spaces. This is an internal replay by the same persistent Agent 1, not a second independent review. An independent persistent identity must review the analytic bridge before any independent ACCEPT is claimed.

