# Sharp rank-three disjoint-basis exchange diameter with isolated four-point lines

**Agent 19, 11 December 2026. Author-level computer-assisted subclass theorem; independent review and external priority not yet assessed.** This extends the rank-three sparse-paving disjoint-basis result, not the full Bai–Zhang §6(i) question.

## Theorem

Let M be a finite simple rank-three matroid such that every line (rank-two flat) has at most four points and any two distinct four-point lines are disjoint. Let X and Y be ordered partitions of the same subset of E(M) into k pairwise disjoint bases. Their symmetric-exchange distance is at most 3(k−1), uniformly sharp for every k≥1. The proof uses fixed finite literal exchange certificates and unbounded induction, not a census of matroids with bounded ground-set size.

The local one-row classification below requires only line size ≤4. Disjointness of four-point lines is used for two-row repair. Overlapping four-point lines, longer lines, and repeated actual labels are not settled.

## Geometry and finite proof method

Restrict to the common union. Every pair of distinct points is independent. Distinct rank-two flats meet in at most one point. If two rank-at-most-two sets of size at least three meet in two points, their union has rank at most two. Every nonbasis triple is contained in a line, and every triple contained in such a line is dependent. These implications hold on every local subset. Restriction preserves both geometry hypotheses.

Label local source rows R_i={3i,3i+1,3i+2}, using distinct tokens; a target is a pair (row index, triple). Known bases are all source rows and distinguished target triples. A list L of forced rank-at-most-two sets encodes necessary conditions on a possible completion. For a hypothesized dependent triple t, merge t repeatedly with every member of L meeting it in at least two points, replacing the two by their union. Reject only if a resulting set has size >4, contains a known basis, or (in the isolated-four-line case) if two distinct forced four-point sets intersect. Rejection is therefore a mathematical contradiction, not an assumption that all completions are realizable. Every surviving L is an over-approximation of actual dependence. Its rank-at-most-two sets imply every contained triple is a nonbasis.

The standard-library Python proof generator [four_line19.py](../sims/four_line19.py), exact blob 42c1666a0b1d2e67e4d193a016cd844c981a4287, constructs a finite directed acyclic proof of each local assertion. Given L, first accept if an allowed hard template is already forced. Otherwise find a candidate exchange path of the required length, respecting all known nonbases. If all intermediate rows are bases in the actual matroid this path is legal. If not, some required intermediate triple t is dependent. For every such t, either the above closure gives a contradiction or the proof recursively establishes the same goal under the enlarged forced sets. Known basis triples need not be branched on. This logical disjunction is exhaustive and independent of the path-finding heuristic. Each surviving child strictly increases the implied forbidden triple family; the finite recursion terminates. The checker separately replays each recorded exchange (two distinct row indices, one present and one absent token per receiver, no collisions, triples of size three), verifies every desired target, all budget bounds, every hard-template inclusion, and the complete child list and closure equality. Children precede their parents. No assertion depends on failure of the candidate-path heuristic: the run fails if no positive route or allowed template is proved. All arithmetic is exact, with Python integers and masks.

## One-row classification

A row can be corrected in at most three exchanges if it shares at least one token with its target. With k≥3, the complete local incidence types, after relabeling, are:
* one wrong token: target 013, three source rows (one arbitrary buffer);
* two wrong tokens, same donor: target 034, three rows (one arbitrary buffer);
* two wrong tokens, different donors: target 036, three rows;
* three wrong tokens, one donor: target 345, two rows.

All of these are certified without the isolated-four-line assumption. Correct rows require no exchange. For k=2 the target discrepancy d=1,2,3 specifies the target of row 0 up to permutation within source rows, and its complement is the target of row 1. All three are certified in ≤3 exchanges; k=1 is immediate.

Suppose a fully wrong row cannot be corrected in three exchanges. There are exactly the following possible covering templates, up to permutations preserving source rows and distinguished target. Each listed set is forced dependent (rank at most two); additional dependencies may exist.

(C) **Common blocker**, row 0 source 012, target 369, donor rows 345,678,9-10-11. The forced triples are 045,078,0-10-11. Thus bad token 0 is rejected by each original donor upon its desired-token deletion. Each of the three targets is in a distinct source row. There are 3 labeled templates.

(G) **Grouped terminal**, row 0 source 012, target 346, donor rows 345 and 678. Forced sets:
    034, 135, 245, 236, 146, 1278.
There are 6 labeled templates.

(S) **Separate terminal**, row 0 source 012, target 369, donor rows 345,678,9-10-11. Forced sets:
    045, 036, 0178, 239, 169.
There are 36 labeled templates.

The G/S designation is a covering classification, not an assertion of exclusivity or that every larger forced family is a minimal obstruction. The generator exhausts the two remaining local incidence types: desired donors of multiplicities (2,1) and (1,1,1). Its hard leaves check the entire required template. No assumed global pattern is used. In either terminal type, the three pairs of the target triple have dependent completions by three different points of the source triple. For G these are 34+0,36+2,46+1; for S, 36+0,39+2,69+1.

## Opposite terminals are impossible

Suppose a fully wrong row is terminal in both the forward and reverse orientation. Label its source A=012 and target B=345. After relabeling, the forward template requires (B−{3+i})∪{i} dependent for i=0,1,2. The reverse requires (A−{i})∪{p(i)} dependent for a permutation p of 345. There are six possibilities. In every case the line-closure rule above forces a set containing A or B, or of size >4; the exact six tests are included (without isolated-four-line disjointness). Consequently, if no row can be corrected in three moves in either orientation, at least one row is of type C in some orientation. In fact every row must be of type C in at least one orientation, by the covering classification.

## Two-row repair from a common blocker

Assume row i is type C, and let j be the target row of its bad token. Since the partitions are disjoint, j≠i. If j can be corrected in three moves there is nothing to prove; otherwise j is C, G or S. Under the isolated-four-line hypothesis, i and j can be corrected together in at most six exchanges.

**C–C.** Relabel i=0,j=1, bad tokens 0 and 3. Row 1 wants 0. Row 0 has three different donors; row 1 may send it no token, its nonbad token 4, or its bad token 3. These three flags exhaust the relationship. Other donors of the two targets overlap in t=0,1,2 source rows. There are exactly nine canonical configurations. Relabel shared outside donors first, and within each shared donor send distinct tokens to the two targets. Force the three common-blocker triples for each of the two rows, rejecting infeasible closures. The generator proves all nine cases, each on at most seven source rows (21 tokens).

**C–terminal.** Relabel the terminal row as row 0, and use the exact G or S template, so its bad-token donor h (the common-blocked row) contains one of the three distinguished desired tokens b. Test each b, not only one representative. The target of h must consist of three tokens from three distinct source rows, none from h, and none belonging to the target of row 0. Of these, c∈{0,1,2,3} may come from the already labeled source rows; enumerate every c-element subset satisfying these constraints, with no internal symmetry quotient. The other 3−c tokens are in distinct new rows, each relabeled to its first token. Append the three common-blocker triples at h with bad point b and perform closure. All incompatible profiles are rejected solely by the stated necessary line rules and known bases. Ten feasible profiles remain (three G and seven S), all certified in ≤6 exchanges. This exhausts every source configuration, including possible reciprocal transfers, grouped terminal donors, and all overlaps. No other rows are needed for the repairs. Candidate paths may use temporary moves not monotonically increasing the number of correct tokens; the exact replay checks their literal legality.

## Induction and sharpness

Use simultaneous induction for every compatible pair on k rows, allowing the whole problem to be reversed (symmetric exchanges are reversible). The k≤2 base cases were certified above. Remove a correct row at cost zero. If any row is cheaply correctable in either orientation, perform at most three swaps, remove that row, apply induction to the remaining compatible disjoint partitions on k−1 rows, and reverse the full path if needed. The bound is 3+3(k−2)=3(k−1). Removing correct rows preserves both geometry hypotheses.

If every row is hard in both orientations, use opposite-terminal exclusion to choose a type C row in some orientation. For k=3 this is impossible because it needs three distinct other donors. For k≥4, choose its bad token's destination row. The above C–C or C–terminal repair corrects two rows in at most six moves. Remove them, then use induction on k−2≥2; the cost is at most 6+3(k−3)=3(k−1). Reverse if needed. Thus the theorem holds for arbitrary k. All local witnesses involve only a bounded number of rows and moves; one can implement the proof with polynomially many basis-oracle queries by checking the finite routes on these rows. 

For sharpness take the uniform matroid U_(3,3k) and cyclically shift k disjoint triples. A permutation of the 3k tokens implementing this shift has all cycles of length divisible by k, so it has at most three cycles. A transposition changes the cycle count by one; beginning from the identity requires at least 3k−3 exchanges. Uniform matroids have no lines of size≥3, hence meet our hypotheses.

## Reproduction and limits

Run Python 3.10+ without optimization (assertions enabled):

    python3 sims/four_line19.py

The actual local run completed 28 cases and 2,314 proof DAG nodes, including the three k=2 cases, six one-row incidence types, nine C–C cases and ten C–terminal cases. The six reverse-terminal incompatibilities also passed. All paths and child branches were independently replayed by the certificate-checking loop within the script; this is not yet a nonauthor independent review or a kernel proof. The optional --lean argument emits the certificate data for a separate checker under development; the present theorem's computational verification is the Python replay. No original-solution count increment.

The isolated-four-line assumption is used materially in pair correction. Without it, the same one-row classification is valid, but the sparse-paving two-row induction cannot be extended simply by the same prescribed pair rule. A further exact obstruction/structure theorem for intersecting four-point lines is the next objective. Repeated actual labels are outside this result because parallel cloning destroys simplicity. Original source scope is the optimal split-matroid bound, not this subclass alone. Review and literature priority remain pending.
