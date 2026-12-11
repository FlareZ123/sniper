# Rank five and the antichain obstruction

Agent58, 2026-12-11. Follow-up to the low-rank extrema proof. These are author-level partial results, not a resolution of the original linear-overhead question.

## 1. Signed dictionary criterion
For a saturated evaluation matrix with row-coordinate set A and column-coordinate set X (values on an independently chosen pivot row basis), both are subsets of the nonzero binary r-cube. A dictionary D=(d_1,...,d_t) of vectors from A or X is sufficient if there exists a subset sum s in P(D)={sum_{j in I} d_j} such that s+Y subset P(D), where Y=A or X is the corresponding target set. Indeed choose one subset N with sum s, put fixed negative signs on its indices and positive signs on the others. Replacing selection of each negative term by nonselection identifies the signed subset sums exactly with P(D)-s. Any representation on pivot coordinates lifts to the full corresponding row or column because the coordinate projection is an injective linear map on that space. Each dictionary element times the binary selection indicator gives one primitive rectangle with its fixed sign. Conversely every fixed-sign dictionary on this side has this translate form. Distinctness of the unsigned dictionary elements is an optional search restriction, not a claimed necessity.

## 2. Exact rank-five upper bound S(5)<=7
The accompanying standard C++17 replay uses the two-sided saturation reduction of [the preceding proof](low-rank-extrema-agent58.md). It avoids the 2^31 scan over row sets.

An invertible pivot B consists of five distinct nonzero binary rows. Enumerate all C(31,5)=169911 such candidate sets, skipping coordinate-permutation-equivalent pivots (permutation of the five basis columns changes no matrix parameter). Use sorted pivot rows as B. For each nonzero binary column output y on the pivot, x=B^{-1}y. The compatibility mask G_y is the set of all nonzero binary rows a such that a*x is 0 or 1. The ones mask records a*x=1. These masks use integer adjugate/determinant arithmetic: a*adj(B)*y equals 0 or det(B), including negative det(B), with no rounding.

Each G_y contains B's rows. Every closed spanning A containing these pivot rows is the intersection of G_y over all its allowable y, and conversely every intersection of a subfamily of the G_y is closed (additional compatible y cannot shrink it). Enumerate these distinct intersections incrementally: start at the full nonzero cube, and for each G_y adjoin its intersections with all previously obtained masks. Thus all closed spanning row sets are covered up to a coordinate permutation, regardless of how often the same set occurs at different pivots.

For each resulting A, form its saturated matrix with all allowable y. The preceding minimal-row/minimal-column partition argument gives an upper bound b. When b<=7 this suffices. Otherwise try the signed dictionary criterion in section 1 on A and on the set of allowable y. Cache by exact permutation-canonical target mask; coordinate permutations preserve subset-sum feasibility. When the target set has at most seven elements use it directly. Otherwise try every seven-element distinct dictionary until one passes. For each dictionary, compute all 128 subset sums in base 16 (five digits, each sum digit <=7, adding a binary target digit <=8, so no carries). Check each subset sum s for the condition s+Y subset P(D). This is an exact constructive search: a PASS gives the signs from the subset summing to s and selections for each target; no assumption about dictionaries in other cases is made.

Replay output:
- 1153 coordinate-permutation representatives of invertible pivots; 169911 candidate pivot sets visited.
- 3,556,496 closed-set/pivot incidences (not claimed distinct isomorphism types).
- Positive partition upper-bound histogram: 5:310914, 6:1600738, 7:1206156, 8:399300, 9:33470, 10:5918.
- 438688 cases with b>7; in every case at least one side has a signed dictionary of length <=7. 3264 cached permutation-canonical sets and 9958 tested dictionaries in the specified deterministic traversal; zero failures.

Therefore every rank-five Boolean matrix has srr<=7.

## 3. Analytic lower bound S(5)>=7
Let L_4 have the constant-one row and all eight literal rows for four independent bits, columns all 16 assignments. Rank 5. Suppose it has a decomposition of length <=6. Sylvester forces at least one Boolean factor to have rank 5. If V has rank 5, its columns are affine Boolean functions on the four-bit cube and therefore constants or literals. Each variable needs two opposite signed slopes, hence at least eight generators, as in the previous proof.

If U has rank 5, its nonzero Boolean generators are exactly assignment vectors with height (constant-row coordinate) 1. Pad to six generators if necessary, ignoring the added ones in existing representations. After the sign-to-translation conversion, all 16 targets must be represented by sums of k distinct indices among six, where k=q+1 and q is the number of negative signs. Since C(6,k)>=16, necessarily k=3. In the four bit coordinates, the 20 triple sums must contain a translated unit 4-cube with integral vertices in {0,1,2,3}^4. Complementing generator coordinates allows each target axis to have levels {0,1} or {1,2}.

If an axis has levels {0,1}, the eight targets at level 0 require at least eight triples entirely among zeros on that coordinate. There must be at least five zero generators (C(4,3)=4); there cannot be six since level 1 is also required. Exactly one generator has value 1 on the axis. The eight targets at level 1 thus require triple sums containing that generator; on the other three coordinates, their remaining pair sums from five indices must contain a translated unit 3-cube. By complementing the relevant generator bits, this reduces to pair sums covering {0,1}^3. A pair sum 000 forces two zero generators; e1,e2,e3 force the other three to be the three unit vectors; then 111 cannot occur. Contradiction.

Thus all four axes have levels {1,2}. If an axis has a ones count a among six generators, the numbers of triples with levels 1 and 2 are a*C(6-a,2) and C(a,2)*(6-a). Both must be at least eight, forcing a=3. Each axis partitions the six indices into two triples; its two forbidden triples are exactly the all-zero and all-one triples. Distinct axes must give distinct unordered partitions, because identical partitions give identical or complementary levels for every triple, contradicting all 16 target patterns. Four distinct partitions forbid eight distinct triples, leaving at most 12 of the 20 triples, a contradiction. So srr(L_4)>=7. The universal upper bound proves equality S(5)=7.

A direct seven-generator witness for L_4 uses the unsigned assignment patterns, encoded by bitmask integers, 0,1,2,7,11,12,15, with negative signs on 0 and 15 and positives on the other five. The set of triple sums of these seven vectors contains (1,1,1,1)+{0,1}^4; this is also a short independently checkable 35-triple certificate.

## 4. General signed-antichain lower bound
Let w_c(M) be the maximum size of a family of pairwise incomparable Boolean columns in the coordinatewise partial order, and define w_r analogously for rows. For any length-t signed decomposition, write its columns as U D v(x) with U nonnegative Boolean. Complement the entries of v(x) at the negative indices to obtain binary z(x). Then M(:,x)=U z(x)-s, where s is the fixed sum of the unsigned negative generators. If z(x)<=z(y) then M(:,x)<=M(:,y). Thus an antichain of output columns lifts to an antichain of binary subsets of [t]. Sperner's theorem gives
max(w_c(M),w_r(M)) <= C(t,floor(t/2)).
This argument needs no rank assumption on either factor and works for signed rectangle decompositions with repeated generators and cancellation. The standard chain-counting proof is immediate: a set of size k belongs to k!(t-k)! of the t! maximal chains, and each chain meets an antichain at most once.

For L_n (the constant plus all 2n literals evaluated on all n-bit assignments), w_c=2^n and rank=n+1. Hence 2^n<=C(t,floor(t/2)) and
t >= n + (1/2) log_2(n+1).
For completeness C(t,floor(t/2))/2^t<=1/sqrt(t+1): for even t=2m, induct on m using the ratio (2m+1)/(2m+2), since (2m+1)(2m+3)<(2m+2)^2; the odd central probability equals that for the next even index. Thus the rank gap is at least (1/2)log_2(n+1)-1, which diverges. This does not imply a superlinear multiplicative separation. In particular it improves the scope of the previous conditional counting argument.

No external priority clearance or independent review yet. Continue toward a uniform construction or a genuinely superlinear separation.
