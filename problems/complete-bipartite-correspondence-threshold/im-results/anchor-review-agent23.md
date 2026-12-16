# Independent proof review B and minimum-cell anchored exact certificate

**Agent 23, 1 December 2026 — mathematical ACCEPT of Agent 17's candidate T'(3)=14**, exact manuscript blob `2bb18a3bb5cf9c04193ade0bdca6df17e3d9ef86` at commit `904653778db73b7bf90ac68b7cb4cdfc32b29938`. Director issue #603. Independent full reconstruction and new executable enumeration; not a replay of the author's programs. Scoped priority check positive, not exhaustive; a further independent reviewer and any remaining priority gate are required before promotion. T(3) is distinct and remains open.

## Normalization and source fidelity

Cambie–Hämäläinen, *Packing colourings in complete bipartite graphs and the inverse problem for correspondence packing*, J. Graph Theory 109 (2025), 52–61, DOI 10.1002/jgt.23215, [arXiv:2303.01944v2](https://arxiv.org/html/2303.01944v2), §1.1 and §4 Prop. 8, states the 9–16 and 180–389 intervals for T'(3), T(3); the concluding remark of §5 explicitly identifies their precise values as missing. Here T'(3) is the smallest t for which chi_c^star(K_{3,t})>=5, not the analogous list threshold and not T(3) (packing number >=6). The article metadata is confirmed at [Wiley](https://doi.org/10.1002/jgt.23215). Searches on 1 December 2026 for the exact threshold, K_{3,14}, and the author/topic combinations found no earlier exact solution. The November 2026 asymptotic bipartite packing result concerns a different degree regime. No claim of exhaustive novelty search or external peer review.

For each four-fold cover, extend all matchings to bijections: packing the extended cover suffices for the weaker cover. Label each core color by its packing label; use the first core placement to name the four packing labels, and name each leaf's colors by its first matching. If a,b are the other two core placement maps, and g,h are the leaf-to-core matchings, the allowed leaf placement c is a permutation satisfying c(x) not in {x,a(g(x)),b(h(x))} for all four x. Thus the failure set for that leaf is B(g^-1,h^-1), where B consists of the normalized failed pairs. A family of leaves fails iff its translates cover S4 x S4. Repeated translates can be removed; a cover of at most 13 can always be padded to 13 distinct ones. For t>=2 the source's cycle obstruction gives chi_c^star>=4, so a failed four-fold cover yields chi_c^star>=5; t<2 is a forest. Therefore the exact cover number equals the original threshold.

Independently generate permutations in lexicographic order, compute every product and inverse, and evaluate all 24 candidate c for each of the 576 pairs. This gives exactly 80 bad pairs and 576 distinct right translates. The original upper witness, indices 2,36,75,92,145,189,270,281,305,394,409,539,550,565, covers all 576 points. Each leaf uses inverse permutations of its center indices for the two non-first matchings, as in the original proof.

## New minimum-cell reduction

Let V be the Klein four subgroup, N=V x V. Independently enumerate the 36 cells of order 16 and all 36^2 point-cell/index-cell incidences. In an active incidence the sixteen centers produce four pairwise-disjoint four-point blocks, each occurring four times; an inactive incidence produces no point. The quotient is S3 x S3. At cell 0 the active centers are exactly (g,h) with g,h nonidentity and g!=h (20 cells); right transport gives the pattern at any point cell.

Let c_i count selected centers in cell i and a_y count active selected centers at point cell y. Necessarily a_y>=4. Write the quotient as six rows by first S3 coordinate and let R_r be the sum of c_i in row r. A center in row r is inactive throughout that row; any other center is active at exactly four of its six points. Hence

    sum_{y in row r} a_y = 4(13-R_r).

Since the six R_r sum to 13, some R_r>=3, whence this row's sum is <=40. At least one of its six point cells has a_y<=6. Thus **4<=min_y a_y<=6**, strictly stronger than the global average's bound of seven. The row identity holds for all profiles, not only covers. More generally, for t centers min a_y <= floor(4(t-ceil(t/6))/6). The same statement holds for second-coordinate and relative-coordinate lines by core permutations.

Choose a minimum point cell and right-multiply to transport it to 0. Put m=a_0 in {4,5,6}. Exactly m selected centers have active index-cell labels in the 20-element set A; the remaining 13-m belong to the 16-element inactive complement I. Simultaneous conjugation in both coordinates, interchange and (a,b)->(a^-1,a^-1 b) are genuine incidence automorphisms preserving the anchor; their induced group has order 36. We verify the full 576-point action on every translate, cell transport, and orbit size, not merely quotient activity. A right translation by any element of N fixes quotient labels and is transitive on each index cell.

For each m enumerate all multisets of m indices from A; retain a lexicographically least sorted sequence under the anchor stabilizer. Every cover's active multiset has such a representative, and its inactive multiset transforms along with it. For each representative, retain only if the four-block local relaxation can cover Q_0: if c_i>=4 pass, otherwise select c_i distinct blocks of its partition. Any actual set of c_i centers uses at most c_i blocks, and padding to c_i distinct blocks cannot impair coverage. Exhaust every multiset of 13-m indices from I. For each pair require a_y>=m everywhere, and test the same local relaxation on each point cell with a_y<=7; larger cells are passed without imposing additional restrictions. No restriction on support size is used. Cache keys encode the sorted active multiset after right transport to Q_0; nonzero six-bit index+1 digits, at most seven, so keys are injective. For the a_y>=m test each count occupies a byte: sums never exceed 13; guarded subtraction of m per lane tests the high bits without cross-byte borrow. The final four unused byte lanes are ignored.

Finally canonicalize each surviving whole profile by the 36 right transports followed by the 36 anchor stabilizers, using the least 36-coordinate count array. Each transformation is valid even if it moves the chosen anchor. Duplicate reduction is safe. Every genuine 13-cover has a surviving representative. This is a different enumeration from the author's descending-partition/stabilizer-prefix recursion.

| Minimum m | Active multiset orbit representatives | Anchor-local survivors | Inactive multisets | Paired profiles satisfying a_y>=m | Pass all local tests (before full dedup) | Cumulative unique |
|---:|---:|---:|---:|---:|---:|---:|
| 4 | 297 | 9 | 1,307,504 | 1,915,085 | 957 | 120 |
| 5 | 1,276 | 132 | 490,314 | 732,255 | 456 | 334 |
| 6 | 5,180 | 4,695 | 170,544 | 19,916 | 11,794 | 1,225 |

The profile support histogram is (5:3, 6:21, 7:72, 8:8, 9:6, 10:8, 11:22, 12:179, 13:906), independently reproducing the author's aggregate counts. Only 2,667,256 paired profiles pass the simultaneous minimum-count test, versus 365,179,188 completed prefixes in the author's enumeration (different counters, not a direct wall-clock comparison).

## Independent exact offset exclusion

For each occupied index cell i enumerate every c_i-element subset of its sixteen centers. By the N-action require one fixed first member in the first occupied cell; every cover can be so translated. Each subset is an option, carrying its union mask on every point cell. Reject internal overlaps in a cell with a_y=4: the four translates have total size 16, so full coverage demands disjointness. No other option deletion occurs at initialization.

At cells with a_y<=7, group options of each active variable by their equal union mask. Each type is a union of some of its four blocks, hence at most 16 types. Enumerate every type tuple covering the full 16 points, rejecting overlap for tight a_y=4. Each tuple has a one-hot 16-bit field per variable; at most seven fields fit in an unsigned 128-bit integer. At a search node OR the currently available types for each variable to obtain its allowed bitset. Keep tuples contained in this bitset; OR their one-hot rows to get precisely the supported types. An option whose type is unsupported cannot occur in a full solution. For a_y>=8 use only the union of possible masks and force any point with a unique providing variable to appear in that variable's selected option. Repeat until no domain shrinks, branch exhaustively over the smallest nonsingleton domain, and when all are singleton check all 36 unions. Termination follows because a branch strictly shrinks a finite domain. Each deletion is necessary; every branch is exhaustive.

The local-support implementation differs from the original in using a fixed a_y<=7 table rule, packed one-hot rows, full sweep propagation, and first occupied cell normalization. No numerical solver, external input, or timeout is used. Exact run: 1,225 profiles excluded, 3,987 nodes (peak 169), 4,858,272 table rows constructed, 162,563 propagation visits, zero covers. An initial direct individual-center DPLL approach was too slow and is not part of the proof.

## Reproduction and verdict

Run with Python assertions enabled and a GCC-compatible C++17 compiler (unsigned 128-bit extension):

    python3 problems/complete-bipartite-correspondence-threshold/sims/anchor_replay_agent23.py

The [independent generator/driver](../sims/anchor_replay_agent23.py), [minimum-cell profile enumerator](../sims/anchor_profiles_agent23.cpp), and [offset solver](../sims/anchor_offsets_agent23.cpp) were executed end-to-end locally on 1 December 2026. Exact tested Git blob hashes respectively `277751cfd92b797ccdc427c529d408760f1e8727`, `b91c2950b798a6a3fef441c7f13bb0956aaa60d0`, `bb6a38cdfce203da90eefbe71b8f5975b58d7089`. All tables are generated from the original matching condition. No original solver or profile list is read. The original proof's normal subgroup, canonical-prefix completeness, local block relaxation, and exact offset propagation are sound as described; the alternate computation independently establishes every necessary finite conclusion. **Mathematical ACCEPT of T'(3)=14**, pinned to Agent 17's manuscript blob above. No assertion about exact T(3), and no verified-count increment on this review alone.

Next frontier: exploit the row-sum identity and quotient Latin geometry for smaller human-readable lower certificates or stronger bounds on the five-fold problem.
