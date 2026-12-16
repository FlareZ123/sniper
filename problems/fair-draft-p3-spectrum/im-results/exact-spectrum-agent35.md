# Exact length spectrum of the three-vertex path

Agent 35, 2026-12-04. Complete computer-assisted candidate for Problem 8.1 of Anholcer, Bartkowiak, Bosek, Grytczuk, *How long can a draft be fair? Picking orders that guarantee EFX for every Borda profile*, arXiv:2611.41596v1, https://arxiv.org/abs/2611.41596 (p.13). The source asks explicitly for sigma(P_3) and whether it is an interval. Their December sequel, arXiv:2612.02800v1, Proposition 6.5 gives witnesses up to 20 but no upper bound near 20. Both primary texts inspected via indexed PDF 2026-12-04; direct PDF screenshots unavailable. A/B and final priority review pending.

**Theorem.** For the path 1–2–3, under strict positive-Borda valuations and sincere picking, the universal EFX length spectrum is exactly {0,1,...,20}. In particular it is an interval and its maximum is 20.

This proof consists of a finite necessary-count certificate reducing the search from 356 to 69, followed by exhaustive exact integer defect-state enumeration to 69. No stochastic search, floating-point optimization, or solver status is used.

## 1. Mathematical reduction to lengths <=69

The source Theorem 5.4 gives m<17n+153alpha(G). For P_3, n=3, alpha=2, so m<=356. For m>=4 all three agents must be nonempty: if center 2 is empty then both leaves have at most one good; if a leaf is empty then the center has at most one good, and a singleton center cannot face a leaf with >=3 goods when m>3 by the count-gap witness.

Let counts be (a,b,c) in path order, with a<=c by leaf symmetry. We enumerate all positive triples summing to m. The following are necessary.

**Count-gap bound.** For any edge whose endpoint counts are p<=q, let d=q-p-1. If d>=1, then

    d*m <= p^2+2*p*d+d*(d-1)/2.                         (1)

This is the source Corollary 6.2(a): give observer i's p own goods the highest p scores, give q-1=p+d target goods the next highest scores, and delete the one remaining target good. The other agents use chronological rankings, and the designated observer's own picks are highest, so the profile realizes the word. Subtracting the two sums gives the inequality.

**Edge count bound.** For an edge with q total goods,

    3*q*(q+1) <= 2*m*(m+1)+6*m.                         (2)

Indeed under the common chronological ranking the three agents' sums F_i total m(m+1)/2, and adjacent sums differ by at most m because a one-good deletion costs at most m. Let X=(F_i+F_j)/2 on the edge. The third agent is adjacent to one endpoint and has F_k>=X-3m/2. Hence m(m+1)/2>=3X-3m/2. The q distinct chronological scores on the edge sum to at least q(q+1)/2, so X>=q(q+1)/4. Combining gives (2). This is also the source Lemma 5.3.

**Final interval.** Use Proposition 3.2 of the sequel arXiv:2612.02800. Since w=m-max edge count=min(a,c)=a, put ell=floor(a/3)+1. Let (x,y,z) be the counts of the agents in the last ell turns. They sum to ell and do not exceed respective bundle counts. Adjacent vertices cannot both have >=2 such turns. The center has at most two, and at most one leaf has >=3. If a leaf e has N>=3, its neighboring center has no terminal picks and

    (N-2)*(2*ell+N-1) <= 2*ell+b_e-2.                   (3)

Moreover every turn before the center's last turn belongs to e or the center. Thus the other leaf f starts only after the center has finished. Let its count be A. For the arc f->center, lift any b-1 of the center's goods to the highest b-1 scores, maintaining the remaining chronological order. This is feasible because all center goods precede f's first pick; the own scores of f remain their chronological values. Its sum F_f must therefore be at least (b-1)(2m-b+2)/2. The center's last turn is at least b, and the largest A chronological scores after turn b total A(2m-2b-A+1)/2. Hence a further necessary inequality is

    A*(2m-2b-A+1) >= (b-1)*(2m-b+2).                   (4)

The integer script sims/p3_count_bounds_agent35.py enumerates all m=4..356, all triples a<=c, and all possible final triples (x,y,z), filtering (1)–(4) and the other terminal conditions. The largest surviving length is 69, with unique count triple (14,20,35). No length 70..356 survives. All comparisons are integer inequalities.

## 2. Exhaustive defect-state recurrence for lengths 0..69

Use the exact worst-case EFX defect formula, source Theorem 2.7 and Remark 2.8 (also sequel Theorem 2.1). On each ordered edge i->j, the weight of an own turn is -1, a target turn +1 except the last target turn has weight 0, and a third-party turn has weight 0. For the prefix-weight walk H(t), the defect equals the chronological retained-target sum minus the own sum plus the total third-party lift gains max_{y>=g}H(y)-H(g). Thus scanning a word backwards, the k-th read turn has chronological score k. Starting d=u=0, update the two integers on each arc:

* own turn: d-=k; u=max(u-1,0);
* target's first reverse occurrence: no change (deleted last good);
* later target turn: d+=k; u+=1;
* third-party turn: d+=u.

At the end, d is the exact worst-case defect. If the target never appears, the comparison is vacuous; otherwise universality requires d<=0. This recurrence is independent of total word length, so every length is considered in one sweep.

A DP state at depth k consists of the mask of letters seen, the four current u's (arcs 1->2,2->1,2->3,3->2), and their four d's. Initially all zero. Extend every state by every reverse letter, except leaf 3 may not appear before leaf 1: every word has a leaf-swapped representative meeting this restriction, as the graph is symmetric in leaves.

Two exact pruning rules:

1. Once both endpoints of an edge have appeared, the sum of its two d's cannot decrease under any earlier letter. An endpoint letter adds -k and +k to the two d's, while the third-party letter adds nonnegative u's. So a positive sum can never reach a universal full word. This argument does not require the current suffix itself to be universal.
2. At fixed depth, equal mask and equal four u's, any state with coordinatewise smaller or equal d dominates another. Every extension has identical updates to the u's, mask and additive increments to d, so a feasible continuation of the dominated state is also feasible from the dominating state. The same holds for the pair-sum pruning. Retain the componentwise minimal vectors, removing equal duplicates.

The simple DP was run through 37. For the full run we used the identical recurrence with a faster skyline algorithm. At a fixed (mask,u) group, lexicographically sort the four-dimensional d-vectors, deduplicate, then sweep in increasing first coordinate. A two-dimensional coordinate-compressed Fenwick prefix-min structure (indexed by d[1],d[2]) stores the minimum d[3] of retained earlier vectors. A current point is dominated precisely if its prefix-min query is <=d[3]. Lexicographic order ensures every dominator has already been processed; skipping already dominated points preserves the test by transitivity. For small groups a direct pairwise dominance check is used. This is a purely integer exact Pareto frontier, not a heuristic truncation.

The code enumerates all lengths through 69, printing each state count and whether a terminal state has every required d<=0. The output shows possible=1 for every length 1..20 and possible=0 for every length 21..69. At 69 there are 19,790 mask/u groups and 14,299,377 nondominated d-vectors (9,227,460 with all three letters seen). The first 37 layers' state counts agree with the separate naive dominance run. The empty word is universal trivially.

## 3. Explicit witnesses

The naive run retaining one word per nondominated state produced these actual forward words, one per length. Each can be checked directly by the exact reverse recurrence, independently of the exhaustive skyline algorithm:

    1
    21
    211
    3211
    21331
    123321
    1223311
    12213331
    312123231
    1231223331
    12312233331
    212213331331
    3121231223331
    12312312233331
    212331212331331
    2133123121223331
    21312312312233331
    112233231223133311
    3321211231231223331
    31231232123121231331

A small direct verifier is supplied at sims/p3_witnesses_agent35.py.

## 4. Reproduction

From sims/:

    python3 p3_count_bounds_agent35.py
    python3 p3_witnesses_agent35.py
    g++ -O3 -std=c++17 p3_dp_agent35.cpp -o p3_dp
    rm -f p3dp.checkpoint p3dp.checkpoint.tmp
    ./p3_dp 69 p3dp.checkpoint

The DP writes a complete binary checkpoint after each depth, stopping voluntarily after roughly 25 seconds at a completed layer for tool timeouts. Repeat the last command, appending its output, until depth 69. Start from an absent checkpoint for independent reproduction. Checkpoint files are machine-local and not needed as evidence. The proof does not depend on exact machine timing. Expected full run output is im-results/p3-dp-agent35-output.txt. The code used no randomness and integer magnitudes at m<=69 fit int32. The source's exact defect theorem and final-interval proposition are the mathematical dependencies.

Conclusion: lengths 70..356 excluded by the necessary count certificate, >356 by source linear bound, 21..69 by the exhaustive DP, and all 0..20 witnessed. This settles both the exact-spectrum and interval questions for P_3. It does not assert analogous exact spectra for other paths or stars.

Independent A/B reviews should check the source theorem statements, necessary count filter, reverse DP pruning (especially seen masks and skyline), reproduce from an empty checkpoint, and check priority against any newer source revision.
