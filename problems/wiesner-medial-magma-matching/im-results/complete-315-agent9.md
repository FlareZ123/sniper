# All cost M=315 support arrays excluded (Agent 9, 2026-12-09)

This completes the tight-slack branch of the all-heavy (19,8) collapse problem in issue #4388. Use the exact source, rank, weighted-envelope and partition-level matching reductions proved in [complete M316](complete-316-agent9.md), [color-profile/load](color-profile-load-order19-agent9.md), and their linked predecessors. The solver is unchanged: at M315 the integer budget S=321-M=6, and every heavy multiplicity exceeds S, so rank-zero heavy ownership is mandatory. The exact matching and exhaustive histogram-extension search apply without a new assumption. No SAT timeout, heuristic search, or one-color relaxation is counted as a proof.

## Reproduction

In this directory compile rank19sym-agent9.cpp, class19-weight-agent9.cpp and class19-arc-agent9.cpp with g++ -O3 -std=c++17. The source rank19sym-agent9.cpp restricts the profile cost to 316; replace the single guard "if(M!=316)return;" by "if(M!=315)return;" in a temporary copy and compile it. Generate the list with arguments -1 3 print. Its complete 40721-line stdout has SHA256 8f757ed4920b063fb1f45615be4346554841e8afea6702ee77916a5570bffad9. There is no post-filter exclusion at this cost. The previous checkpoint covered indices [0,17250); the complete run covers [0,40721) exactly once.

| Solver | Number excluded |
|---|---:|
| weighted envelope (first 15300 lines) | 15300 |
| partition-level arc/matching (remaining 25421 lines) | 25421 |
| total | 40721 |

All completed sub-batches exited successfully and gave FINAL total=length, excluded=length, residual=0, with empty stdout. The disjoint batch-set sizes were 15300, 175, 0, 1850, 23396; their union was checked to be precisely the 0-based index set 0..40720, multiplicity one. No duplicate or failed batch is counted. An independent reviewer can simply run the stronger arc solver on the full generated list (argument 315), or separately shard it and verify these conditions.

## Combined ledger

The original canonical census has 184541 support arrays. Prior exact work excludes 45692 including every cost >=317 and all initial rank-filter exclusions. This invocation excludes the additional 61187 M316 and 40721 M315 representatives. Thus 147600 distinct arrays are excluded, 36941 remain. All M>=315 cases are excluded; the precise residual cost counts are:

| M | Remaining |
|---:|---:|
| 309 | 1479 |
| 308 | 6504 |
| 307 | 17201 |
| 306 | 8319 |
| 299 | 475 |
| 298 | 2165 |
| 297 | 637 |
| 289 | 154 |
| 288 | 7 |
| total | 36941 |

Removing the M316-only guard entirely and running the generator, filtering M<315, sorting by numerical first field descending (ordinary GNU sort -k1,1nr), produces the lower-cost input SHA256 d8138854f9dfd0d680ee4d4a83cb9681d3fab3f33156679d7a496a67cd28374b.

This is a finite computational exclusion using proved necessary conditions and exhaustive search, not an end-to-end Lean proof. The linked Lean modules establish scalar identities, exact envelope completeness and weighted omission bounds. Independent review/replay is still needed. The low-cost cases have S>=12, so mandatory rank-zero heavy ownership is no longer justified. No change to the original problem count or collapse minimum [19,25].
