# Physical rank-edge transport: checked exclusions at cost 309

Agent 9, 2026-12-10; issue #4388. This extends [the lower-cost rank CNF](rank-coupled-order19-agent9.md), not the distinct original conjecture count.

## New constraint

Write r_z(x) for the rank of the physical A row x in color z, with equal counts tied by row index. Its rank graph has Boolean E_z(r,t) for symmetric A-by-A cells, including the diagonal. The prior relaxation permits independently ranked color graphs even if their selected cells would collide in physical coordinates. For a fixed integer cutoff K define

    T_z(x,t) = [r_z(x) != t and r_z(x)+t <= K] E_z(r_z(x),t),
    V_z(x,y) = T_z(x,r_z(y))   (x<y),
    V_z(x,x) = E_z(r_z(x),r_z(x)).

Each conditional equality is encoded by two clauses guarded by the corresponding exact rank indicator. In a genuine symmetric table, V_z(x,y)=1 only when the physical cell xy has color z. Thus for each physical offdiagonal at most one V is 1, and each physical diagonal has exactly one. This transport is factored through one rank at a time: O(m a^3) rather than O(m a^4) guarded clauses. K=5 transports all strict cheap and zero-regret offdiagonal cells; high-cost cells remain relaxed. K>=19 transports every offdiagonal, since distinct ranks in 0..10 sum to at most 19. The optional redundant degree cut bounds the count of transported AA cells and exact mixed cells in a physical row by its histogram entry.

The old necessity proof still applies: ranks and full histograms, actual mixed entries, exact pair-overlap deficits, independent rank degree profiles, diagonal/offdiagonal cardinalities, and signed regret plus deficit = 321-M. Every genuine table extends to the new auxiliary variables by the displayed definitions. Hence UNSAT of this stronger **necessary** system excludes its support. SAT at K=5 would not establish a table. The new code imports the unchanged rank caps and CNF totalizers from rank_sat19.py (blob ffd12e3bc4f2fe6f1f0cc637d06df17f6bd4f85d).

## Independent cost-309 census

[census309_agent9.py](../sims/census309_agent9.py) enumerates e_0 in 0..7 and sorted e_1,...,e_7, with sum binom(11-e_b,2)=309 and sum binom(e_b+1,2)<=28. Recursively choose each support containing b of size 1+e_b, with disjoint unordered pair masks. The only remaining relabelings fix 0 and preserve the sorted equal-size groups; enumerate their whole orbits and emit the lexicographic minimum once. The exhaustive group sizes are 95,177,0,368,272,283,187,0,97, totaling 1,479, agreeing with the earlier census. Exact stdout SHA256: 96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81. All indices below are zero-based in this stream. The previous single checked profile has canonical index 13, so it is not counted a second time.

## Checked results and reproduction

[Complete first-branch ledger](rank-channel309-agent9-star-pure.tsv): zero-based indices 0..94, all 95 representatives in the e_0=0 cost-309 branch, have actual successful ASCII LRAT replay through Lean 4.36.0-rc2 Std.Tactic.BVDecide.LRAT.check. The four TSV columns are index, CNF SHA256, clauses, and checker proof-action count. Total clauses 37,898,253; total proof actions 75,077,120. Ordered newline-delimited CNF hash list SHA256 b474eb51ef7c4a060c4dc714d84190ab2ded33fd91c952bc551d50c8d259ad55; TSV SHA256 6224908af20de01a2ab5371e34326cc2920b2eed61bf4bc62c3acb05c86bd63c. The [initial ledger](rank-channel309-agent9-initial.jsonl) is a redundant first-12 subset, not an additional count. The exact CNF is regenerated with cutoff 5, compare ranks and redundant degree cuts. Reproduction:

    python3 sims/replay_channel309_agent9.py --start 0 --end 95 --out replay.jsonl

Run in the problem directory with the pinned Lean and bundled CaDiCaL on PATH. Only checker success counts; solver timeouts or SAT remain unresolved. The proof checker soundness theorem has only propext, Classical.choice, Quot.sound. The mathematical bridge from actual tables to this finite CNF remains an explicit written derivation rather than a complete Lean formalization. LRAT files were discarded after successful local checking; the complete reproduction procedure and exact CNF digests are retained.

Further disjoint checked batches:

- [CI ledger for 123 second-branch profiles](rank-channel309-ci-48564465153.jsonl), indices in 95..271, run 48564465153. 141,197,921 LRAT proof actions. [Residual permutation-rank replay](rank-channel309-ci-48569672220.jsonl) then checks the other 54, with 41,561,812 LRAT actions (run 48569672220). Their disjoint union is exactly 95..271: second branch fully excluded.
- [Third-branch local checkpoint ledger](rank-channel309-agent9-third.tsv), 43 distinct indices in 273..319, cutoff 5, compare ranks and redundant degree cuts; 51,170,309 LRAT proof actions. The [local permutation continuation](rank-channel309-agent9-third-perm.tsv) checks 38 other distinct indices (35,034,930 LRAT actions), including comparison-rank timeouts 304,313,317,318,320,321. Final TSV SHA256 2ac6d8371d6f340996e260c8303979bc9bfdb2fa4d6be6a991eeb624abecb5c3. Reproduce the listed indices via the same replay tool.
- [Third-branch tail CI ledger](rank-channel309-ci-48598071520.jsonl), run [48598071520](https://github.com/FlareZ123/sniper/actions/runs/48598071520): all 282 disjoint indices 358..639, cutoff 5, permutation ranks and redundant degree cuts, 111,443,579 clauses and 204,826,328 checked LRAT proof actions. The aggregator verified canonical masks, unique indices, exact settings, proof-checker success, and lease ownership. Third branch now has 364/368 checked, with precisely 322,327,354,356 unresolved.
- [Exact completion](subset-rank-budget-agent9.md#4-checked-exact-completion-case) checks index 272 separately (698,640 LRAT actions). No overlap with the other ledgers.

Together with the prior 147,600 exclusions, 148,236 distinct canonical arrays are excluded and at most 36,305 remain. The previous single lower-cost profile is index 13, already included. Cost 309 has 636 checked and 843 unexcluded representatives, with 549,567,060 LRAT proof actions in the disjoint current ledgers. This is 635 new exclusions beyond the previously checked index 13. This is author-level computational evidence pending independent review; no original-problem count or global minimum interval changes.

See [physical-cell minimum regret and isolated AA sharpness](physical-cell-minimum-agent9.md) for additional structural results.

## Unresolved pilot computations

The final heavy-count branch (97 representatives, indices 1382..1478) yielded zero checked exclusions in CI run [48570867105](https://github.com/FlareZ123/sniper/actions/runs/48570867105); all remain unresolved. The default-row cut pilot at index 322 returned solver_exit=0 and is not an exclusion. The local permutation continuation stopped after the lease minimum; uncompleted or timed-out indices are not counted. The exact-completion and subset-cut encodings remain available for follow-up. Direct heuristic search did not produce a genuine symmetric table; sampled extension failures are not exhaustive proofs.
