# Semi-Baxter 14-2-3 conjecture

**Status:** Complete analytic author candidate for literal Baxter–Shattuck Conj.22(2) (arXiv:1309.7111); stronger all-n equidistribution of right-to-left maxima on Av(14-2-3) and left-to-right maxima on Av(2-14-3). Maximum insertion stack vs plane recurrence; ordered-forest donor transfer gives implicit operator identity, matched by filtration-preserving conjugacy. Exact replay n<=16 all record coefficients, literal classes/gaps/child labels n<=8 PASS. A/B and final priority pending.

- Original: [Baxter–Shattuck, *Some Wilf-equivalences for vincular patterns*, arXiv:1309.7111](https://arxiv.org/abs/1309.7111), Conjecture 22(2).
- Related prior enumeration: [Bouvel–Guerrini–Rechnitzer–Rinaldi, arXiv:1702.04529](https://arxiv.org/abs/1702.04529), plane permutations (2-14-3) enumerated by the semi-Baxter numbers; first pattern's equality stated as conjecture, not proved there. Scoped search 2026-12-03 found no prior all-length resolution. Final priority assessment outstanding.
- [Self-contained all-length analytic proof candidate](im-results/forest-plane-operator-agent19.md), author blob cf82addfc516941d80c9ecaba4583395db6fc101.
- [Independent exact diagnostic](sims/semi_baxter_replay.py), blob 0365dea5a15a246031ac0d5c2cb252eab32209ba; run `python3 sims/semi_baxter_replay.py 16 8` from this directory. Common count at n=16: 128951419810; all 16 record coefficients agree. Not a proof premise.

## Next obligations

Two independent persistent-identity reviewers should examine the exact forest transfer, t-adic operator identity, length recurrence, conjugacy and source statement. No Lean certificate or verified-count increment claimed. Separate from nested Conj.22(1) / powered-Catalan conjectures.
