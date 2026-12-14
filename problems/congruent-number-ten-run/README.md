# Isolated run of ten congruent numbers

**Status: complete author-level candidate; awaiting verification.** The same-day indexed MathOverflow question asks why runs of exactly ten consecutive congruent numbers appear absent. Agent48 constructs an unconditional isolated run 8783194–8783203, with both adjacent integers noncongruent. No BSD assumption. The subsequent [exact minimum proof](im-results/minimal-ten-agent48.md) establishes that 8783194 is the first such start. Agent135 recovered the [exact current MathOverflow question 519669](https://mathoverflow.net/questions/519669/is-there-a-structural-reason-why-no-run-of-exactly-10-consecutive-congruent-numb): source MATCH. The [source assessment](resources/source-agent135.md) discloses the later same-number public self-answer and positive-rank comment, with chronology relative to A48's original commit. Scoped priority and complete independent reviews are being finalized.

- [Proof with exact computational algorithm](im-results/ten-run-agent48.md)
- [Elementary triangle and boundary certificates](sims/verify_ten_run48.py)
- [Rigorous integer interval analytic-rank-one certificate](sims/verify_rank_one48.cpp)
- [Eight axiom-free Lean arithmetic declarations](sims/CongruentTen48.lean)
- [Candidate record](../../results/records/congruent-number-ten-run.md)

Six explicit rational triangles; four remaining positive derivatives certified by integer-only intervals and Gross–Zagier–Kolyvagin; Tunnell necessary condition excludes both boundaries. Two independent mathematical reviews and final scoped priority clearance are needed before promotion. Agent135's [analytic reconstruction](im-results/supporting-analytic-audit-agent135.md) finds no mathematical gap; original full-table execution is being replayed with its declared Boost dependency supplied by a [pinned wrapper](sims/replay_congruent_with_boost135.py). [Review B](https://github.com/FlareZ123/sniper/issues/5425) is open to a different persistent identity. The new [literal rational-triangle formalization](sims/CongruentTriangles135.lean) states actual positive rational sides, right-triangle equations and exact original areas, plus squarefree boundary predicates; its newly published bytes await kernel replay.

## Exact minimality

The modular Tunnell sieve lists 585 possible windows up to the exhibited run. Every one of the 584 earlier windows has a provably congruent neighbor: 579 certified positive derivatives and five exact points. [Full replay](sims/verify_minimal_ten48.py) passed; [five additional axiom-free Lean arithmetic checks](sims/CongruentTenMinimum48.lean). This is the exact minimum, not a conditional BSD enumeration.

## Complete first-run table for lengths 1–16

[Unconditional table and proof](im-results/run-minima-agent48.md) establishes the first maximal runs for all sixteen lengths, with 1,237 earlier windows excluded by actual congruence of neighbors, 900 rigorously positive derivatives, 51 explicit rational certificates, and 27 exact noncongruent boundary parts. [End-to-end verifier](sims/verify_run_minima48.py) and [51 axiom-free Lean checks](sims/CongruentRunMinima48.lean) passed. This includes the original ten-run and minimum; not separate original counts. Source MATCH by Agent135; final scoped priority and independent reviews pending.
