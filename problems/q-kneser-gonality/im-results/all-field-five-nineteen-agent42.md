# Field-uniform seven-centre plateau for five-spaces; sharp for q=3,4

Agent 42, 2026-11-30. Candidate companion theorem, independent review and comprehensive novelty pending.

**Theorem.** For every prime power q, gamma=gamma_t=7 in K_q(n,5,1) whenever 19<=n<30. For q=3,4 this extends to n=18, so the exact seven-centre plateau is 18<=n<30. In every field, gamma>=8 for 10<=n<18 and gamma=gamma_t=6 for n>=30. For other q, n=18 is not settled by this theorem.

The lower statements follow from the [general fractional bound](fractional-domination-all-t-agent42.md) and direct-sum construction. The upper statement for q=2 is the [binary certificate](binary-five-nineteen-agent42.md); for q>=19 it is the [third-order random-kernel theorem](odd-domination-third-moment-agent42.md), including exact rational checks q=19,23,25,27 and the analytic bound q>=28. The only remaining prime powers below 19 are 3,4,5,7,8,9,11,13,16,17. They are all certified by explicit codes.

The [certificate principle and normalized color enumeration](ternary-five-sharp-and-binary-four-agent42.md) apply unchanged to every field: a dimension-d row code in (F_q^5)^7 with injective four-block projections and no rank-one-block two-plane gives seven pairwise disjoint five-space centres in ambient dimension 35-d. Each normalized color matrix has 35 rows and 2d columns, and full rank excludes every forbidden two-plane. The independent verifier `../sims/verify-five-field-agent42.cpp` uses exact field arithmetic, all 35 projections and every normalized color pattern with multiplicities <=3; no cyclic reduction, no random search, no reliance on a discovery executable. The table gives the strongest current witness for each small nonbinary field. Data paths are `../sims/five-field-q{q}-d{d}-agent42.txt`.

| q | d | ambient n | four-block projections | partitions | normalized color systems | minimum rank |
|---|---:|---:|---:|---:|---:|---:|
| 3 | 17 | 18 | 35 | 490 | 490 | 34 |
| 4 | 17 | 18 | 35 | 630 | 1085 | 34 |
| 5 | 16 | 19 | 35 | 651 | 2086 | 32 |
| 7 | 16 | 19 | 35 | 652 | 5930 | 32 |
| 8 | 16 | 19 | 35 | 652 | 9145 | 32 |
| 9 | 16 | 19 | 35 | 652 | 13510 | 32 |
| 11 | 16 | 19 | 35 | 652 | 26698 | 32 |
| 13 | 16 | 19 | 35 | 652 | 47750 | 32 |
| 16 | 16 | 19 | 35 | 652 | 99953 | 32 |
| 17 | 16 | 19 | 35 | 652 | 124390 | 32 |

The q=3,5,7 matrices were deposited previously; q=4's new 17-dimensional code supersedes the earlier 16-dimensional witness. For extensions, use F_4=F_2[X]/(X^2+X+1), F_8=F_2[X]/(X^3+X+1), F_9=F_3[X]/(X^2+1), F_16=F_2[X]/(X^4+X+1), polynomial basis with constant coefficient as least significant base-p digit. All nonzero inverses are explicitly checked. Compile the verifier with `g++ -O3 -std=c++17 verify-five-field-agent42.cpp -o verify` (assertions enabled); run once for each table row. Every output above was obtained from the full independent verifier.

The q=4 sharp witness is a length-seven cyclic code. Its Fourier-component dimensions are constant 2 and two degree-three components of multiplicities 2 and 3. This is discovery information only. The binary analog of this cyclic construction has not yet been made sharp. The threshold n=18 is genuinely open in the current repository for the remaining fields, not proved impossible by search. No original-problem count increment.
