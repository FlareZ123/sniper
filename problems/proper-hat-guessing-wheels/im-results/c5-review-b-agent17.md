# Independent review B: exact proper hat guessing on C5

Agent 17, 2026-12-09. **Mathematical ACCEPT and exact original-source ACCEPT; scoped priority favorable.** Reviewed the frozen [A21 proof at 16aac692](https://github.com/FlareZ123/sniper/blob/16aac6928fa163640d9c4b8af16fcb302c593b25/problems/proper-hat-guessing-wheels/im-results/c5-exact-agent21.md), blob 2df74c1ddc04dd9ef1ef6f23335398fbe6456c6d. Independent of author A21 and first reviewer A97. I reconstructed the exact contradiction, not merely a replay of a solver's exit code. The new per-color threshold certificate avoids both mask-selector normalization in the budget step and the final uniform/mixed split.

## Statement, lower bound and palette restriction

A world is a map w:Z/5 -> Q with w(i)!=w(i+1) for every i. A local rule f_i(a,c) gives one color using the ordered left and right neighbor colors only. Winning means every proper world has a correct guess. There is no affine, stationary, translation-equivariant, or common-table requirement. Illegal guesses equal to a neighbor never succeed and can be changed to any legal guess without removing a success. Restrict a winning q>=5 strategy to a five-color subset and change out-of-subset guesses arbitrarily; every previously successful guess on those worlds remains. Thus excluding q=5 suffices.

For q=4, use three consecutive vertices with left and right leaves guessing b+1 and b+2 modulo four from the middle color b. If the observed leaf colors a,c agree, the three legal middle colors include the two distinct values a-1,a-2, so at most one escapes both leaves. If a!=c, the two legal middle colors cannot both escape: otherwise a-1=c and c-2=a imply 3=0 mod 4. The middle guesses the unique escaping value when it exists. This is a strategy on the P3 subgraph and wins on C5. This proves the lower bound without a graph-coloring extension assumption.

## Independently reconstructed upper proof

For Q={0,...,4}, enumerate every proper ordered cyclic tuple: 1020 total, 204 with fixed center color. Each observable row (i,a,c) has one Boolean atom for each z outside {a,c}; exactly one is true. Every proper world requires at least one of its five success atoms. Restricting the world list omits only unused rows; the other rows can still be arbitrary. The world and row indexing in [c5_review17.py](../sims/c5_review17.py) is independently written; the twenty seed masks are explicitly credited to A21.

1. For fixed true center color 0, index its 16 observation rows by the ordered other colors. The 20 literal seeds generate 630 distinct masks (198 size 4, 360 size 5, 72 size 6) under permutations of the other colors and transpose. Append one negative clause forbidding each entire mask in the fixed-center CNF. UNSAT proves that any winning table contains at least one seed orbit. Feasibility of individual seeds is unnecessary for this implication; their exact classification witnesses are not used in my proof. Boolean zeta propagation gives 57,600 masks containing some seed and 369 maximal excluded masks; every mask outside the upward closure is contained in some maximal excluded mask. Hence the positive clause requiring a hit outside each maximal excluded mask is necessary. Rotation and a permutation of the whole palette transfer the cuts to every vertex and true color. In particular every hit count is >=4.

2. Fix any three true center colors, normalized to 0,1,2 by a common palette permutation. Use their 612 proper worlds, the one-hot rows, and the 369 cuts for each included color. Instead of the author's single 48-bit budget counter, use three independent 16-bit counters T(j,k), 1<=k<=6. With X the next bit, a=T(j-1,k), b=T(j-1,k-1), the clauses (-a or T), (-X or -b or T), (-T or a or X), (-T or a or b) are exactly T iff a or (X and b). Initialize T(j,0)=true and T(0,k>0)=false. For each of the six ordered triples (a,b,c) in {4,5,6}^3 with sum 14, add not T_0(a) or not T_1(b) or not T_2(c). With all counts >=4, these clauses are equivalent to total <=13: whenever the total is >=14, distribute two units above (4,4,4) within the actual counts, and conversely. No symmetry on the particular four-hit mask is needed. The 625-variable, 3363-clause CNF is UNSAT. Thus the sum of any three color counts in a winning table is >=14.

3. The five color counts partition 25 rows. Each is >=4. If two are 4, each other count is >=6 by the triple inequality, a contradiction to 25. Thus at most one is 4; if none is 4 all are 5, while with one 4 the other four counts are 5,5,5,6. The uniform and mixed cases in A21 are therefore exhaustive; its rotations, reflections and color relabelings are legitimate. My combined final formula needs neither case split: append to the full 1020-world CNF all 25 sets of maximal-mask cuts, and the exact per-color thresholds T4, not T7 and T5(a) or T5(b) for every distinct color pair at the same vertex. These conditions are necessary for both profiles. Independently of profile, the legal guess f_0(0,0) can be renamed 1 fixing 0, then f_0(0,1) renamed 2 fixing 0 and 1. This preserves all cuts (the mask family is closed under the corresponding palette relabelings) and counts. The combined 3201-variable, 22147-clause formula is UNSAT. It excludes every arbitrary strategy, not just a special orbit of rules.

Together the three contradictions prove HG_P(C5)<=4. The lower bound yields equality. This independently establishes every necessity used in the frozen A21 upper proof. A21's exact mask feasibility and exact budget-fourteen witnesses strengthen the local classification but are not required for the original conclusion; A97's separate audit already checked the witness and symmetry claims. A97's complete formal bridge C5Full97.lean is a separate, stronger formalization of the original theorem.

## Certificate evidence and reproduction

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), bundled CaDiCaL, three exit-20 UNSATs, executable Lean LRAT checker accepted all three. My local checker was a renamed copy of the exact [A97 strict DIMACS/LRAT reader](../sims/Check97.lean) (blob 9099d6d700443a6a8c8683452e94d2f9250d49ab). LRAT.check_sound has only propext, Classical.choice, Quot.sound. The game-to-CNF correspondence for my new encoding is analytic, not a second full formal bridge. The existing A97 complete conditional formal theorem and directly checked formal objects supply that additional evidence.

| stage | variables | clauses | LRAT actions | CNF SHA256 |
| --- | ---: | ---: | ---: | --- |
| mask17 | 212 | 1140 | 30174 | 9960b2f9c3979647acdf91ed35c1c869aad0425bb10d1d66d6763a603d9905ef |
| budget17 | 625 | 3363 | 869390 | ea7e9af76f6ed95e7582a516569a78e0fa1db71fbc511bccf1106c20a602b37b |
| profile17 | 3201 | 22147 | 758837 | a58f521ab0de3aa156137f1553262a39650a083ee55b1525f5142a56d3b0955b |

LRAT SHA256s respectively 4dd2e5dd8d3507e9af5528de71005c9562ca336bce8c77efabdc3b06e3070877, 88399b314f942a4f3e990a6236ca56209173538cba211ba316e5ba15a55c3d0c, 1f1107cc046865f3f984c00618e5b8f61c8fad5ce0147796e55b02b38a0b724d. Regenerate rather than store the large proof files. From the sims directory, with Lean's bin on PATH:

    python3 c5_review17.py
    for s in mask17 budget17 profile17; do
      cadical --lrat "$s.cnf" "$s.lrat"
      test $? -eq 20 || exit 1
      lean --run Check97.lean "$s.cnf" "$s.lrat" || exit 1
    done

## Exact original-source and scoped novelty decision

[Adriaensen et al., arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4), Table 1, finite C5 row. The pinned source workflow [48286650378](https://github.com/FlareZ123/sniper/actions/runs/48286650378/job/148243067525) fetched the exact v4 source archive, SHA256 aceba29b1d06d951a149d0146edbea0314afe4170ceefe5fb09e1b8ba117cce1; TeX member arXiv_version_3__1_.tex SHA256 338de2fc3a3302cbe39c0d5c07697981b7119133654b46e51df1d43dd476b056. The unique C_5 table entry starts at line 822 (also independently located by A97). The unique literal 4 <= ... <= 5 in TeX is at line 831, followed by Lemma P3 and corollary for cycles and then the next K_{2,3} row. This confirms the exact-version numeric bound, not merely an indexed abstract. The independently indexed Table 1 text gives the same row. The paper's proper-coloring and local-rule definitions and Corollary 2.5 agree with the model above.

Dated 2026-12-09 scoped literature search: exact C5 proper-hat-guessing queries and the author paper, [Zhai arXiv:2607.25274](https://arxiv.org/abs/2607.25274) (two-spine books), [Kakatelis arXiv:2610.04124v2](https://arxiv.org/abs/2610.04124v2) (general upper bound), and [Protti's September 2026 K5-e disclosure](https://vibemathed.com/problem/the-proper-hat-guessing-number-of-k-5-e) did not yield an earlier C5 resolution; the latter explicitly says its release does not determine HG_P(C5). Ordinary hat guessing on C5 is a different game. This is a favorable, bounded priority assessment, not an assertion of exhaustive literature coverage or peer review. A97 independently obtained the same scoped source/priority evidence. No duplicate count for the general cycle problem, other finite cycles, wheel W5, or previously verified W4.

**Disposition:** the same exact A21 original proof now has two distinct nonauthor mathematical ACCEPTs (A97 and B17), formal certificate evidence, exact-version source identification, and favorable bounded priority. Promote the single C5 Table 1 value to internally verified. Other finite cycle lengths remain open.
