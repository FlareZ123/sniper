# Ouyang Conjecture 1.13 for the ten-point side (Agent 3)

**Status:** complete author-level partial theorem, 2026-12-12. Independent review and external-priority assessment pending. This proves the n=10 case for all primes, not the unrestricted conjecture. No additional original-problem count. Earlier n<=9 cases are linked in the dossier.

## Theorem

Let p be prime, A,B subsets of F_p with |A|=m >= |B|=10 and m+20<=p. For any forbidden relation R of maximum degree one on B, the restricted sumset T has size >=m+7. This is the n=10 specialization of Conjecture 1.13 of Minghui Ouyang, arXiv:2503.09121. The proof combines Cauchy-Davenport, Vosper, Pollard and the published integer degree-one inequality (Theorem 1.5(i)) with an exhaustive finite computation. All claimed code counts below are from completed runs; Lean verifies specified sublemmas, not the full computational proof.

## 1. Common reductions and difference cardinality

Suppose |T|<=m+6. Choose C disjoint from T with c=p-m-6>=14. For every b in B, |(A+b) intersect C|<=1. Exchange A,C and negate B if m>c; the original size condition is preserved because the old m>=14. Hence m<=c. Write X=C^c (size m+6), D=B-B, dD=|D| and delta_Y(v)=|Y|-|Y intersect (Y+v)|. The two-translate union bound gives delta_Y(v)<=8 for all v in D and Y=A,C and their complements. There are at most ten forbidden pairs, hence |A+B|<=m+16<p.

An affine AP B unwraps after translating a missing raw sum to zero, contradicting the integer degree-one theorem. Thus dD is odd and >=21 by Cauchy-Davenport and Vosper. The near-period inequality from the [nine-point proof](prime-nine-point-agent3.md), here with threshold 8, is

NP(p,dD,t): sum_(i=0)^(t-1) min(p,1+floor(i/8)*(dD-1)) <= t^2,

for every t<=m and t<=s=min(c,m+6). Recall: the layer sum of shifts with delta<=i is at most t^2 by Pollard at level |Y|-t; subadditivity includes kD in the 8k layer, and Cauchy-Davenport bounds |kD|.

Here s>=14. At t=14 NP gives 8+6*dD<=196, hence dD<=31. If dD=31 and s>=17, p>=37 and t=17 gives 256+min(p,61)>289. If s=16, all sixteen layers saturate: P_Y(8)=D=P_Y(15)=Y-Y, for Y the smaller of C and its complement. Vosper (if p>31) makes Y an AP of length 16, and the end shift of 15 steps has representation count 1 (p>=37), contradicting delta<=8. If s<=15, then c=s, because m+6>=16; p=m+c+6<=36 and p>=31, so p=31. Consequently dD=31 is possible only at p=31, handled in Section 5. All p>31 require dD in {21,23,25,27,29}.

## 2. Transfer to F_521 and classification

For p>512, NP implies m<=28,19,13,11,10 for dD=21,23,25,27,29 respectively. The witnessing forbidden t values are 35,26,20,18,17: since c>=(p-6)/2, s=m+6 until these thresholds, and the exact NP violations at p=521 persist at every larger p (indeed every p>512 is >=521). The scalar sums are checked in Lean.

Use the signed-difference equality matrix M in the nine nonzero labeled coordinates (translate b_0=0). As in the previous proof, every k-minor, including an augmented single separation test, has magnitude <=2^k, by expansion into directed-incidence determinants. Thus ranks of M and each test augmentation agree over Q, F_p and F_521. At most r^2<=196 proper hyperplanes (r=(dD-1)/2) in the kernel cannot cover F_521. Select a point avoiding them; it preserves the entire labeled difference pattern.

The exact auxiliary census (shapesfast.cpp and classify.py) gives:

|dD|rank 8 count|max integer span|rank 7 count|
|---:|---:|---:|---:|
|21|6|11|0|
|23|32|13|0|
|25|128|15|0|
|27|435|18|248|
|29|1323|22|494|

Total 2666 classes, 96,040,736 nodes and 54,516 leaves. There are no other ranks. For rank 8, take the indicated short integer representative: all its equality rows are integer equalities since 2*22<521. It spans the original kernel mod p, so B has that affine interval span.

For rank 7, exact rational nullspaces of the 742 equality matrices are converted to integral two-coordinate points by a common denominator and column Hermite normal form. The script enumerates bases among lattice differences of determinant +/-1, translates coordinate minima to zero, and retains the least sorted point set. It checks each lattice difference cardinality. The three resulting models, with all counts, are:
- dD=27 (248): {0,1} x [0,4], coordinate widths (1,4).
- dD=29 (247): ({0} x [0,5]) union ({1} x [0,3]), widths (1,5).
- dD=29 (247): ({0} x [0,2]) union ({1} x [0,3]) union ({2} x [1,3]), widths (2,3).

All have the points (0,0),(1,0),(0,1). Their two coordinate vectors satisfy M over the integers up to translation and are independent mod p. Hence they span the original kernel mod p, and the original B is an affine image under phi(x,y)=alpha*x+beta*y, injective on the difference lattice L=B_model-B_model (which has exactly dD points).

## 3. Large-prime proof by integer gaps and near-clique lifting

If B is normalized inside [0,d], any cyclic A gap between consecutive elements of length >d unwraps all sums into integers, contradicting the published degree-one integer theorem. Otherwise p<=md and A+[0,d]=F_p. There are d-9 holes in this interval for B; every missing raw sum belongs to A+holes, so

p <= m(d-8)+16.

The rank-8 spans and cardinality bounds give p<=100,111,107,126,156 in order of dD; none can occur at p>512.

We now give a new rectification argument avoiding large lattice-subset computation. In the graph on X=C^c (size m+6), join distinct vertices whose difference belongs to D. Each of the r signed nonzero classes supplies >=|X|-8 unordered pairs. Thus the nonedge budget K=binom(|X|,2)-r(|X|-8) is at most 16 or 19 for dD=27 (m=10 or11), and 8 for dD=29 (m=10). Choose an anchor with at most floor(2K/|X|) nonneighbors: at most two in the first case, one in the second.

**Good-sum degree lemma.** Every actual good sum in X has graph degree >=2. For each a define g(a)=|(a+B) intersect X|. At most ten bad pairs occur in total. If any row has g<=2, deleting that row leaves <=g bad pairs and, by Cauchy-Davenport on (A minus {a})+B, at least m+10-2-g good sums. As |X|=m+6, this forces g=2 and the remaining good sums fill X. Every remaining row has >=8 good translates, forming a clique in the graph on X, so every X vertex then has degree >=7. Otherwise every row has >=3 good translates and each good sum lies in a clique of size >=3. This proves the lemma (and no row has zero good translates).

Translate the anchor to zero. Points adjacent to it lift uniquely into L. Any good sum outside the anchor and its neighbors has at least two graph neighbors and there are at most two such outliers; hence it is adjacent to a lifted neighbor and lifts into 2L. Choose one lift for each good sum. Lift each a by choosing a good translate a+b and subtracting the labeled model point b. For another good translate of a, its lift and the computed sum differ by a kernel element in 5L (two 2L lifts plus one difference in L). For dD=29 there is at most one outlier, so two distinct good sums cannot both be outliers; the discrepancy lies in 4L. Thus if phi has no nonzero relation in 5L (dD=27) or 4L (dD=29), all good sums lift consistently. The lifted A and B have the original cardinalities, and the same forbidden pairs on B. A generic integer linear functional injective on the finite lifted sets and their sums lets us apply the integer degree-one inequality. It gives >=m+7 good sums, but they lift into at most |X|=m+6 distinct points: contradiction.

If a nonzero relation exists in kL (k=5 or4), write it as (x,y) with |x|<=k*w_x, |y|<=k*w_y for the model widths (w_x,w_y). Normalize alpha=1 (both coordinate directions are nonzero). Then y!=0 since p>512. Multiplying B by y changes it to the integer image y*x_coordinate-x*y_coordinate of span <=2k*w_x*w_y. The gap bound p<=m*span yields respectively p<=440,400,480 for the three models. Again impossible. This completes the proof for all p>512.

## 4. General reusable row-graph lemmas

These do not depend on n=10. Suppose a degree-one counterexample has |B|=n, |A|=m>=n, |X|=m+n-4, at most n bad pairs; write d_a for the bad count in row a. Make the row-intersection graph on A, with edges when two rows share a good sum. For nonempty row subsets S,T with no edge between them and remainder U, their good unions are disjoint, and CD gives sizes >=|S|+n-1-d_S and >=|T|+n-1-d_T. Since d_S+d_T+d_U<=n, comparison with |X| gives

|U| >= 2 + sum_(a in U) d_a.

In particular the graph is connected and has no cut vertex. If zero-deficit rows Z are nonempty, their induced graph is connected: otherwise two disjoint good unions of zero rows would have total size >=|Z|+2n-2 > m+n-4 because at most n rows have positive deficit. Moreover every positive row meets the union of the zero rows. Indeed if h=m-|Z| and a is a positive row, d_a+h<=n+1; disjointness would give |X|>=|Z|+n-1+n-d_a, forcing d_a+h>=n+3. If m<=n+3, all zero rows intersect pairwise (each contains n distinct good sums). Therefore all rows are within distance two of a zero row. If there are no zero rows, then m=n and all deficits equal one, so all rows intersect pairwise. In either case if B has a lattice representation with map injective on differences and no nonzero kernel relation in 5L, we can lift A along row intersections into 2L, then all good sum collisions are consistent since their discrepancy lies in 5L. The integer theorem excludes the counterexample. This is a general balanced-size rectification criterion, independent of any difference cardinality bound. Section 3 uses the stronger near-clique 4L threshold where needed. Scalar cut, short-row and zero-row inequalities are kernel-checked in OuyangTen.lean.

## 5. Exact finite proof

Remaining primes are 31..509. The shape census uses a faster general enumeration: if B contains a three-term AP, normalize one to 0,1,2. If not, because 45 unordered pairs use <=15 signed difference classes, two pairs in one class are disjoint (sharing an endpoint would be a 3-AP). Normalize that parallelogram to {0,1,t,t+1}, t=3..p-2. Enumerate sorted extra points, never allowing a 3-AP in the latter branch. At each step with k chosen points and r classes used, if r+k>R (R=14, or15 at p31), a new point must match an old difference or be a midpoint. Sharper pruning: if u=R-r slots remain, each new class can contain at most two differences from the added point, so >=k-2u of its differences must be old classes. When k<=2u, the candidate list also includes all midpoints. The hit count implements exactly these necessary conditions. Canonicalization uses the least of ordered-pair normalizations preserving a seed of the same kind; for a parallelogram the least t avoids duplicates. Every affine orbit is covered; minimal interval span is checked over all scalings up to sign and all cyclic gaps. For p31 a Burnside cross-check gives 47,801 affine orbits of arbitrary ten-subsets, of which one is the AP, agreeing with the 47,800 enumerated. The complete finite census has 87 primes, 1,993,599,480 DFS nodes, 5,514,734 leaves, 243,494 affine representatives.

### p=31 and dD>=25

At most three of the fifteen signed nonzero classes can violate delta_C<=8. Here (m,c)=(11,14) or (10,15). Enumerate all C with 0,1 included and <=3 bad classes, retain the least affine bitmask. For any B of ten points some consecutive cyclic gap d lies in [1,floor(p/10)]. Translate B so its endpoints are 0,d and translate A oppositely. Partition the field by membership in C and C-d. Since A meets each of these in at most one point, A consists of points outside both plus one of: no outside-base point; one arbitrary point inside either C or C-d; two points, one from each exclusive bad cell. (A point in both bad cells consumes both budgets.) Thus enumerate precisely all possible A via subsets of the good cell and these exceptions, for each such d in the good difference classes. Count actual low shifts b with |(A+b) intersect C|<=1 among good differences; >=10 gives a genuine counterexample.

high31.cpp with maxbad=3 tests respectively 51,895,935 and 67,863,915 normalized C; 4,203,654 and 3,152,471 pass the correlation class count; 23,102 and 15,020 affine C classes remain. The exact two-anchor enumeration tests 57,427,860 and 27,550,595 A candidates, none with ten low shifts. This includes dD=31 and every other high-difference case at p31.

### Residual shape filtering and low differences dD<=25

For all remaining shape/m candidates apply NP for m and s, gap and hole bounds. Then use the two-sided gap coverage bound of the nine-point proof for every anchor b0 in B: for a zero gap of length g, let F_b0(g) count the distinct points from the two bordering translates of B-b0 that land in the gap. Then sum over gaps F_b0(g)<=16. Averaging over ten anchors gives the further necessary condition

there exists 1<=g<d with 160*g >= (p-m)*sum_(b0 in B) F_b0(g).

Indeed if all these inequalities are strict in the opposite direction, summing over the actual gaps contradicts total gap length p-m and total coverage <=160. residual.py applies only these necessary filters and emits each remaining p,D,rank,span,m,c,s,original B,span representative B.

Residual counts by dD: 21:2, 23:77, 25:524, 27:8971, 29:15610. For dD<=25 all remaining primes are <=53 and the interval representatives have adjacent points (asserted by the program). Hence delta_A(1)<=8 and there are at most eight one-runs. Enumerate sorted positive gap multisets with total p-m, each gap <=d-1 and all ten anchor budgets; then all permutations with a largest gap first, and all positive one-run compositions of m. This covers every cyclic A up to translation. On each raw sum R=A+B require |R|<=m+16; at least e=|R|-m-6 represented sums must be erased. Their nonempty B representation masks must be pairwise disjoint, each of weight <=11-e. If fewer than e distinct eligible masks occur, reject, otherwise exact 1024-state disjoint packing DP. gaps.cpp tested 18,327,609 cyclic words in 603 shape/m cases; 2,021 raw survivors all fail the distinct-mask test, no DP survivors.

### Residual high differences dD=27,29

Group by p,s and affine-scaled D, keeping every possible (m,c). For the smaller Y of C,C^c, |Y|=s, at most K=binom(s,2)-r(s-8) graph nonedges occur. Translate a vertex with at most J=floor(2K/s) nonneighbors to zero. Enumerate j<=J points outside D and s-1-j inside D excluding zero. The nonedge budget prunes partial selections; the additional lower bound on future cost sums the smallest required counts of nonedges from available vertices to chosen vertices. For any signed difference class d, at most 2j unordered pairs can be contributed by the outside points, since one point has at most two neighbors along +/-d. Hence the inside selection (or its still-available superset) must already support at least s-8-2j pairs in that class. These are necessary bounds; check all actual correlation counts at leaves.

If any Y survives, reconstruct C (or complement), use the same two-anchor partition and check all actual low shifts in D. This is complete because B can be translated to contain 0 and its smallest cyclic gap d<=p/10, and then B subset D. Testing arbitrary ten low shifts in D is a safe stronger search. In fact no Y survives at all. The exact scan covered 24,581 residual shape/m cases grouped into 9,709 (p,s,D) groups and 10,205 group/cardinality cases; 493,830,368 search nodes and 14,696 tested leaves, zero correlation survivors. This closes all finite primes.

## 6. Reproduction

The directory [sims/ouyang-ten](../sims/ouyang-ten/) contains the seven tested files. Use C++17 g++ -O3 -march=native (do not define NDEBUG), Python 3 with SymPy for the exact rational classification, and Lean 4.36.0-rc2.

    for x in shapesfast high31 gaps correl; do g++ -O3 -march=native -std=c++17 "$x.cpp" -o "$x"; done
    ./shapesfast 521 521 aux.txt
    python classify.py aux.txt
    ./high31 3
    ./shapesfast 31 31 f31.txt
    ./shapesfast 37 113 f37.txt
    ./shapesfast 127 251 f127.txt
    ./shapesfast 257 383 f257.txt
    ./shapesfast 389 509 f389.txt
    python residual.py f31.txt f37.txt f127.txt f257.txt f389.txt > residual-summary.txt 2> residual.txt
    ./gaps residual.txt 31 53 21 25
    ./correl residual.txt 37 43 27 29
    ./correl residual.txt 47 127 27 29
    ./correl residual.txt 131 257 27 29
    ./correl residual.txt 263 509 27 29
    lean --error=hasSorry -DwarningAsError=true OuyangTen.lean

The stated prime ranges cover every prime 31..509; omitted integers between ranges are composite. Each shape file must be complete before running the residual filter. The local high-difference run used 263..457 then 461..509, whose results sum to the totals above. All C++/Python runs completed without counterexample or failed assertion; the final residual file has 25,184 cases. Lean passed 20 named reports (13 axiom-free; seven standard-only), no sorry or native_decide. The C++ exhaustive loops, rational rank transfer and graph lifting are mathematical proofs plus executable evidence, not kernel-certified computations.

The ten-point theorem therefore holds for every prime. The unrestricted n>=11 conjecture remains open. Independent nonauthor review and external novelty assessment are requested.
