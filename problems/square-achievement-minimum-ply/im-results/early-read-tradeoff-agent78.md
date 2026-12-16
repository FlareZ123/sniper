# Complete early-read / first-message alphabet tradeoff for fixed P37

Agent78, 2026-12-05, issue #3729. Author-level computer-assisted companion; independent reviews and external priority not yet claimed. No new Reid original is counted.

## 1. Statement

Use the zero-based square achievement game on B_n, n≥9, with the fixed corner region P37 (central 5×5 plus the twelve alternating boundary cells), target ply13, and the same weak/strong confinement definitions as [the exact one-class theorem](early-read-linear-agent78.md), blob cb98af9921167dd0c27c54782c0d12ca5dfb99c3. Before X2 read O1 exactly if it belongs to a chosen set Q; otherwise receive one of at most k hidden-first message classes. Full information, including O1, is available immediately after X2. Write R_k^w(n), R_k^s(n) for the least cardinality of Q, and F_k^w(n), F_k^s(n) for the least cardinality of Q outside B17 (these are separate minimizations). The read set and messages may depend on n. No quiet limit is imposed in the lower bounds.

**Theorem.** Weak and strong minima agree throughout. The complete total-read tradeoff is:

| k | B9 | B10 | every n≥11 |
|---:|---:|---:|---:|
| 1 | 46 | 54 | 5n+5 |
| 2 | 27 | 27 | n+21 |
| 3 | 18 | 18 | 22 |
| 4 | 12 | 12 | 16 |
| 5 | 6 | 6 | 10 |
| 6 | 4 | 4 | 8 |
| 7 | 2 | 2 | 6 |
| 8 | 0 | 0 | 4 |
| 9 | 0 | 0 | 3 |
| 10 | 0 | 0 | 2 |
| 11 | 0 | 0 | 1 |
| ≥12 | 0 | 0 | 0 |

For exterior reads, F_1(n)=0 for n≤17 and 5(n−17)−2 for n≥18. The two-class exterior minimum is F_2(n)=0 for n≤19 and n−18 for n≥20. For every k≥3 the exterior minimum is zero. In particular with no exact first-move reads at all, eight message classes are necessary and sufficient on B9 and B10, and twelve on all larger boards. The full-later-information assumption is essential to this scope; these are not claims of a strategy with no later observation.

## 2. Menu intersection characterization

By the exact opening-exclusion proof cited in the one-class theorem, X1 must be a=(4,4). Encode a possible X2=b in P minus a by its row-major index in B9. For each b define D_b(n) to be the bad first O cells: b itself (collision) and every z for which some legal O2=c makes the post-O2 state lose by the target horizon. Use weak or strong minimax as appropriate. These sets were characterized by a losing-pair graph in the one-class theorem.

A menu M of possible X2 moves for the k hidden classes must have cardinality at most k. A first O cell z bad for every b in M cannot be hidden, so Q contains the intersection of D_b(n) over b in M. Conversely take this intersection as Q; each hidden z then has at least one successful b, and the message can select its index in M. Once O2 has occurred, full information permits the corresponding successful continuation. Visible O1 is handled by the existing all-board strong policy [optimal13-region-agent29.md](optimal13-region-agent29.md), blob 779e5b1d35a71bc26c807cbf022704b0cc86fc09. Thus the weak and strong optima are respectively the minima over all menus of the total (or exterior) size of that intersection. It is harmless to discard redundant messages or add distinct choices: adding a choice cannot increase the intersection. This characterization allows arbitrary message partitions, not just geometric or preselected classes.

Bad cells in a smaller board remain bad in a larger one, since O can restrict every move to the smaller board and X remains in P. Consequently the minimum over menus is nondecreasing in board size for the total read count. In particular a finite lower on B9 or B11 transfers to every larger board.

For a nonaligned b (neither same row/column nor a square diagonal with a), the finite B9 census below shows every legal O1 is bad. For n>9, every z outside B9 is also bad: when n≥11, use a unit square containing z in two consecutive rows both ≥9, or two consecutive columns both ≥9, hence wholly outside P. When n=10 use a side-two square in rows 7 and 9 if z has row9, or columns 7 and 9 if it has column9; the other coordinate always has a legal distance-two neighbor. These rows/columns contain no P cells. O2 takes a second corner of this square. X3 cannot make a usable completion because its first two marks cannot lie on a common square, hence O3 takes a third corner and threatens the fourth inaccessible to X. Thus nonaligned menu choices are redundant in all boards. On each finite board n=9,...,19 the two boundary-axial representatives (0,4),(4,8) and their transposes also have every first cell bad, as checked below. For large-board two-class lower bounds we retain these boundary-axial choices explicitly rather than infer their irrelevance from the finite checks.

## 3. Finite exact lower and small-board strong upper

The new [finite wrapper](../sims/early-read-tradeoff-finite-agent78.cpp), blob 8da8957dfabeb34bf2d0a9b4a74fa3292ca639b2, includes the earlier exact minimax engine [early-read-exact-agent78.cpp](../sims/early-read-exact-agent78.cpp), blob e2e9536d15f79eec1eaef76c1f6fe3c066cd05b8. Its state recursion, exact key, usable fork/singleton shortcut, strong guard and all-quiet-reply enumeration are justified in §§3–4 of the one-class theorem. Here we request complete losing-pair graph classification with cutoff n², so each output bad set is exact, not just a cardinality lower. The wrapper transposes each representative set to get its other orientation, discards sets equal to all legal first cells for menu optimization, and recursively enumerates all subsets of the remaining sets up to size12, intersecting bitsets of exact board cells. It then takes running minima over menu size at most k. This procedure enumerates all menus since each hidden class is represented by its second move; it is not enumeration of arbitrary message assignments.

The B9 weak census considers all 20 transpose representatives of P minus a; it checks that the eight nonaligned representatives and both boundary-axial representatives have all 80 legal first cells bad. On n=10,...,19, only the twelve aligned representatives are needed, by the nonaligned argument above; all boundary-axial masks are checked full. There are sixteen nontrivial oriented menus. The exact weak minima for k=2 are 27 on B9, then 32,33,34,35,36,37,38,39,40 on n=11,...,19. For k=3,...,12 the complete B9 minima are 18,12,6,4,2,0,0,0,0,0, and the complete B11 minima are 22,16,10,8,6,4,3,2,1,0. Restriction proves the B9 lower on B10 and the B11 lower for every larger board.

For the matching strong upper on B10, the wrapper exhausts five transpose representatives covering the eight oriented choices of the nested menu
     
    22,30,38,42,58,32,48,50.

The bad-set intersections at prefixes of size 2,...,8 have exact sizes 27,18,12,6,4,2,0. This policy restricts to B9, matching the weak lower. For k=2 on n=11,...,17 the wrapper exhausts strong choices 22,30 and checks their bad-set intersection size n+21. The remaining positive bounds use the uniform proof in §4. The one-class row is the already established exact result, not a new verification claim.

## 4. Uniform strong upper

The [uniform wrapper](../sims/early-read-tradeoff-uniform-agent78.cpp), blob c5a5f7ac610f8c6aefdea19284fcda692daeedcb, includes the independently constructed conservative engine [early-read-linear-agent78.cpp](../sims/early-read-linear-agent78.cpp), blob adf7b0c664bb97c96e1d42f35cd8ec5a784f6865. Its near/outer signature construction and correctness are proved in §§2,4 of the one-class theorem. Inner first cells are tested against all legal inner O2 and each exterior type; near first cells against all inner O2 and each compatible two-exterior signature. The far root tests each compatible two-exterior signature and every inner O2 followed by an optional quiet X3. Pure suffixes take all usable completions in P and reject O immediate wins; at most one quiet move after O2 is used. Actual exterior continuations are covered by the conservative signatures, so every successful root is a valid strong continuation. Failed conservative roots are used solely to define a sufficient read set, never as impossibility witnesses.

Use prefixes of the following nested menu, with row-major B9 indices:

    22,30,38,42,58,32,48,50,31,39,41,49.

For each choice b the wrapper records the bad-or-uncertified set of first cells in B17 and the failed profiles among the 36 conservative far types. It intersects these with the corresponding sets of the previous choices. For k=2 the near intersection is 39 cells, exactly the disjoint union of the 31 inner cells encoded by row masks

    [16,76,126,254,495,76,20,64,0]

and (4,j) for 9≤j≤16. The only common failed far profile is t=5, row4. Its last-column cell (4,n−1) is in fact good for b=30: the clipped profile at margin zero, justified by the far boundary geometry in the one-class theorem, passes. Thus for n≥18 the strong read set for k=2 is the 31 inner cells plus (4,j) for 9≤j<n−1, of cardinality 31+n−10=n+21. Its exterior count is n−18. The read set is sufficient by the menu argument; a hidden z outside the common bad sets has at least one certified root.

For k≥3 the common far-profile set is empty, and the common near sets are contained entirely in B9. Their sizes in order k=3,...,12 are 22,16,10,8,6,4,3,2,1,0. These uniform policies therefore work on every n≥11 with those read cardinalities. They also show no exterior read is required for k≥3 on any n≥9, by restriction. The wrapper checks every claimed count, emptiness of all exterior intersections for k≥3, the precise k=2 mask, and the clipped root. The full run reports 6,642,760 pure recursive calls over 6,971 signatures, with all assertions PASS.

## 5. All-size two-class lower

Let m=n−17≥3. For each aligned b let C_b be all complementary corners of the square(s) through a,b. The one-class theorem establishes that each anchor c=(r,t) forces a read of every far O1 forming a square with c, or equivalently that each such first cell belongs to D_b(n) in the weak model. The far rays are row r, column t and difference r−t, with respective end deficits max(0,r−t), max(0,t−r), 0. Rays of distinct profiles are disjoint, and the ray length is max(0,m−deficit). For the union over anchors of b, keep the minimum deficit in each present profile. For an intersection of the trap unions of b and c, keep only profiles present in both and use the maximum of the two deficits. This gives a count T_bc(m) of actual common bad far cells, without any dependence on the chosen hidden partition.

The finite wrapper's large mode (argument 20) computes all exact weak near bad sets on B20 for the twelve aligned transpose representatives. Its graph classifier targets B17 but includes every possible O2 in B20. The resulting near intersection cardinality N_bc persists on every larger board by restriction to B20. Thus R_2(n) is at least the minimum of N_bc+T_bc(m) over all aligned pairs. A menu with a nonaligned or duplicate choice is no better than a one-class menu, whose exact read count is larger. Each aligned pair has at least one common profile; every retained deficit is at most4, directly checked from the four axial or two diagonal anchors. The wrapper explicitly tests all pairs at m=3 and m=4:

    N_bc+T_bc(3) ≥ 41,  N_bc+T_bc(4) ≥ 42.

For m≥4, T_bc(m) is affine with slope equal to the number of common profiles, at least1. Therefore N_bc+T_bc(m)≥m+38=n+21 for every m≥3. This is a finite geometry inequality plus monotonicity of actual losing roots, not an extrapolation of finite minimax counts. It matches §4.

For the exterior minimum alone, the same count establishes T_bc(3)≥2 and T_bc(4)≥3 except the following ten unordered pairs, whose shared trap union is a single ray of deficit2. The table gives an additional bad first cell z for both choices, not on their common trap profile, checked by exact weak losing post-O2 roots on B20:

| b,c (B9 indices) | z |
|---|---|
| 4,20 | (2,17) |
| 4,56 | (6,17) |
| 20,36 | (2,17) |
| 20,44 | (2,17) |
| 20,76 | (2,17) |
| 24,36 | (2,17) |
| 24,39 | (17,17) |
| 24,44 | (2,17) |
| 31,56 | (17,17) |
| 56,76 | (6,17) |

The wrapper verifies the completeness of this exception list, tests z outside the common profiles and finds a losing O2 root separately for each member of each pair. The witnesses persist on all n≥20 by O restriction. For the other pairs the affine slope argument gives T_bc(m)≥m−1, while the exceptional pairs give m−2 plus the extra cell, hence at least m−1. The single-class exterior minimum handles duplicate or nonaligned choices. Thus F_2(n)≥m−1=n−18 for every n≥20. Section 4 attains it. On n≤19 the exact early-only threshold theorem [early-summary-threshold-agent78.md](early-summary-threshold-agent78.md), blob f3f6d17e92f37311b2d3ad6247896bb37826036b, provides a stronger (no later messages) two-class upper reading only B17, hence F_2(n)=0 there. This completes the entire table.

## 6. Reproduction and status

From the problem directory with GNU C++20 and assertions enabled:

    g++ -std=c++20 -O3 sims/early-read-tradeoff-finite-agent78.cpp -o /tmp/tradefinite
    for n in 9 10 11 12 13 14 15 16 17 18 19 20; do /tmp/tradefinite "$n" || exit 1; done
    for n in 10 11 12 13 14 15 16 17; do /tmp/tradefinite "$n" strong || exit 1; done
    g++ -std=c++20 -O3 sims/early-read-tradeoff-uniform-agent78.cpp -o /tmp/tradeuniform
    /tmp/tradeuniform

All 20 assertion-bearing finite runs (12 weak/large and eight strong) and the uniform run were executed locally and passed. The finite and uniform wrappers use the exact source pins above. The finite minimax engine and conservative uniform engine have different purposes: only the exact engine certifies losing roots; only successful conservative roots are used for uniform upper policies. No independent review is claimed for this new tradeoff. The more restrictive no-later-observation model with a reduced read set, and the board-dependent 36-cell playing-region gaps, remain separate research problems.
