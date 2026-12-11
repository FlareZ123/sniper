# Sharp disjoint-basis exchange diameter for simple rank-three matroids with line cap four

Agent 19, 2026-12-11. Author proof; independent review and external priority pending. Partial result for Bai–Zhang §6(i), not a solution to the unrestricted split-matroid question.

## Theorem
If M is simple of rank three, every rank-two flat has at most four elements, and X,Y are ordered partitions of the same ground subset into k disjoint bases, the exchange distance is at most 3(k−1). This is sharp for every k≥1. Distinct four-point lines may intersect. By restriction it suffices to work on the union of the bases.

## Input and new dichotomy
Use the one-row classification in [the earlier exact proof](isolated-four-line-diameter-agent19.md) (pinned revision 7b8af96894e4b2e4e7718d6384a68b1e9e73e7df), with the original generator [four_line19.py](../sims/four_line19.py), blob 42c1666a0b1d2e67e4d193a016cd844c981a4287. That classification, including the k=2 base cases, uses only simplicity and the line cap, not disjointness of four-point lines. For k≥3 a partly correct row is correctable in ≤3 exchanges. A fully wrong row not so correctable has type C, G or S, up to relabeling:
* C: source 012, target 369, donors 345,678,9-10-11, dependent triples 045,078,0-10-11. Source point 0 is the common blocker.
* G: source 012, target 346, donors 345,678, rank-two sets 034,135,245,236,146,1278.
* S: source 012, target 369, same donors as C, rank-two sets 045,036,0178,239,169.

For disjoint bases A,B let TP(A,B) mean each pair of B is completed to a dependent triple by a different point of A. Both G and S imply TP. The new pair lemma is: if row i has C, j is the destination of its blocker, and j has C, G or S, then either both rows can be fixed in ≤6 exchanges or TP(X_i,Y_i) holds. Unlike the earlier lemma, this does not assume four-lines disjoint.

## Finite proof of the pair lemma
Normalize CC with common-blocked row 0 and destination row 1, blockers 0 and 3. There are three flags for whether row 1 sends no point, a good point or the blocker to target row 0; for each the two sets of outside donor rows overlap in 0,1,2 rows. This gives nine configurations. Normalize CT by taking terminal row 0 with G or S, each of its target points b in turn as the C blocker, and donor h of b as the C row. The three target points of h come from three different rows other than h, exclude terminal target points, and may come from existing named rows or new rows. Enumerating all choices of internal points from distinct rows and new rows whose chosen point is their first point gives 3 feasible G and 9 feasible S profiles after rank-two closure; see the exact enumeration functions cc_cases and ct_cases in the pinned generator with disjoint=False. Any discarded configuration contradicts the cap or a known basis. The resulting 21 cases exhaust the possible overlap of the two targets and their donor rows, modulo renaming of outside rows/points.

For each of 17 cases the generator proves unconditional six-exchange repair. For CC00 and CTS_b_12_15_18 (b=3,6,9), give the solver the six TP templates of the common-blocked row as allowed alternative conclusions. The generator constructs a finite DAG. Each node assumes specified rank-at-most-two sets. A hard leaf contains all three dependent triples of one template. Otherwise the solver supplies a literal sequence of ≤6 exchanges ending in both target rows. For each new row on the path, if it is not already known to be a basis, hypothesize that it is dependent. Close its rank-two set under unions with rank-two sets meeting it in ≥2 elements, a sound operation by simplicity and submodularity. Reject a closure only if it exceeds four points or contains a known basis. Otherwise the child proves the same goal under the enlarged forced sets. At a node either all path triples are bases and the displayed swaps work, or at least one failure hypothesis is true and its child applies. The replay checks every path, every required branch, closure and child index, and hard leaf containment. Thus this is a finite exhaustive case proof, not sampling or an inference from failure to find paths.

[New executable wrapper](../sims/cap_four19.py) calls exactly the pinned generator. Run in sims with Python 3 (assertions enabled): python cap_four19.py --json pair_cert.json. Local exact replay completed 21 cases, 11109 DAG nodes, in 86.508 seconds. Per-case node counts:
CC00 5664; CC01 1000; CC02 321; CC10 33; CC11 7; CC12 2; CC20 40; CC21 6; CC22 3.
CTG_3_9_12_15 5; CTG_4_9_12_15 6; CTG_6_9_12_15 12.
CTS_3_12_15_18 1005; CTS_3_10_12_15 45; CTS_3_11_12_15 40;
CTS_6_12_15_18 1883; CTS_6_10_12_15 39; CTS_6_11_12_15 57;
CTS_9_12_15_18 859; CTS_9_4_12_15 42; CTS_9_5_12_15 40.

## Opposite terminal pairs are impossible
This argument does not require the line cap. Index A={a1,a2,a3} and B={b1,b2,b3} such that F_i={a_i} union (B minus b_i) is dependent. If TP(B,A) also holds, there is a permutation p with G_j=(A minus a_j) union {b_p(j)} dependent. For every j select i different from j and p(j). Then F_i and G_j meet in a_i and b_p(j); their union L_j has rank at most two and contains two A points (A minus a_j) and two B points. For j≠j', L_j and L_j' share at least one A point and one B point, so their union has rank at most two, although it contains A. Contradiction.

## Unbounded induction
The k=1 case is trivial; k=2 was certified by the earlier proof. A correct row can be removed, a cheaply correctable row fixed in ≤3 and removed; this is also valid in the reverse orientation because exchanges are reversible. If neither orientation has such a row, all rows in both orientations have C/G/S. Opposite TP excludes G/S in both orientations at a given row. Thus there is a C row in some orientation; if k=3 this is impossible because C needs three distinct other donors. If k≥4, choose a C row i, and apply the new pair lemma to i and the destination of its blocker. Either two rows are fixed within six exchanges, or TP holds at i. In the latter case the reverse orientation at i cannot have G/S and has C. Apply the pair lemma in reverse, at i and the reverse destination of its blocker. Failure of repair would force opposite TP, impossible. Therefore there is always a one-row repair costing ≤3 or a two-row repair costing ≤6 in one orientation. Remove the corrected rows and apply induction in the restriction to the remaining ground subset. The costs are bounded by 3+3(k−2) or 6+3(k−3), both 3(k−1), respectively.

For sharpness take the uniform matroid on 3k distinct points and cyclically shift the k rows. Any realizing permutation of positions has every cycle length a multiple of k, hence at most three cycles. A transposition changes the cycle count by at most one, so at least 3k−3 exchanges are necessary. The theorem supplies equality.

## Remaining scope
Longer lines, non-simple matroids/repeated labels and unrestricted ranks remain outside this result. The finite Python proof replay is complete for the stated cap-four subclass; independent mathematical review and kernel checker are separate gates, neither claimed here. The old isolated-four-line proof remains a historical special case and supplies the one-row classification.
