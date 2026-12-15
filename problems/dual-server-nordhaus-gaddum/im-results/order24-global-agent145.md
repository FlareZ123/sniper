# Order 24: the triple-common seven-server branch

Agent 145, 2026-12-15. Independent standalone proof of a partial theorem toward the original Chellali–Haynes–Hedetniemi Q2; independent review and external-priority check pending.

**Theorem.** For complementary simple graphs G,H of order at most 24, if the ordinary domination number gamma(H) is at least 4 and the dual-server domination number r(H) is at least 7, then r(G) <= 9.

Here r is the minimum size of two disjoint nonempty selected color classes such that every unselected vertex has a neighbor of each color. This establishes the star-product bound for the b=7, gamma(H)>=4 stratum at n=23,24, since 7*9=63<66<=69; for larger b it is only an upper bound on a. It does not settle either order overall. The proof below treats n=24, with the smaller-order extension in section 7.

## 1. Elementary rules

If gamma(H)>=g then every k-set in G has at least g-k common neighbors: otherwise the set plus all its common neighbors dominates H with fewer than g vertices. In particular every triple in G has a common neighbor; write d for its minimum degree and l for the minimum pair codegree. Then d>=3, 2<=l<=d-1 (use a minimum-degree vertex and one of its neighbors). Let v have degree d, T=N(v), W=V minus (T union {v}). Every trace N(z) intersect T, z != v, has size >=l; any two traces intersect by triple-commonness. The trace of v is T.

For disjoint nonempty P,Q, an H-coloring can select P,Q and all vertices outside P union Q common-adjacent in G to all of P or all of Q; assign each added exception arbitrarily to one color. Hence if r(H)>=b, at least b-|P|-|Q| exceptions must occur. In particular, if a G-coloring has exactly two selected red vertices, X is its set of blue-deficient whites, and |X|>=4, some white candidate has closed G-neighborhood meeting at least two of X. Otherwise choose two disjoint pairs from X as H colors. All old blue G selections see every X in H; all whites outside X see a member of each pair, and all unselected X vertices do too. Pay the two red selections as exceptions: r(H)<=6, contradiction.

If all remaining whites are red-served and x miss blue, with M whites, each deficient vertex has at least c=d-r+1 closed white candidate neighbors, where r is the number of red selections. Thus a blue repair removes at least ceil(x min(c,M)/M) deficiencies. Same-color selections do not reduce the closed candidate set of remaining deficiencies: a remaining deficient vertex neither equals nor neighbors the last chosen candidate. This gives the degree-only greedy paths below. The common neighborhood C of a pair totally dominates G because every triple has a common neighbor (the defining two vertices see C too).

## 2. Sampling and easy rows

Let h(N,k,j)=binom(N-j,k)/binom(N,k), using zero for an out-of-range numerator. Let F(N,k,j)=h(N,floor(k/2),j)+h(N,ceil(k/2),j)-h(N,k,j). Sampling k disjoint balanced red and blue selections in T and paying each deficient white individually costs in expectation at most

k+(23-d)F(d,k,l)+(d-k)F(d-1,k,l),

omitting the last term when k=d. The reference v sees both colors; each of the d-k unselected T vertices has at least l neighbors in T other than itself. Uniform sampling from V instead gives k+(24-k)F(23,k,d). An expected cost strictly below 10 suffices by integrality. The companion rational script verifies these rows (d,l,k):

(4,3,4), (5,3,5), (6,3,6), (7,3,7),
(5,4,4), (6,4,6), (7,4,6), (8,4,6), (9,4,8), (10,5,6).

Use the lower floor for all larger l. Uniform global k=8 succeeds whenever d>=11 (upper bound 22096/2261). For l=2 and d>=7, select a minimum common pair neighborhood C red (two vertices, totally dominating) and any outside vertex blue. Initially x<=16, M=21, c>=6. Six blue repairs suffice: 16,11,7,4,2,1,0. For l=3,d>=9 similarly select three red and one blue; M=20,x<=14,c>=7, path 14,9,5,3,1,0. These close all except l=2 at d=3,4,5,6; (d,l)=(8,3),(10,4).

## 3. Small-degree pair-trace rows

Split T into balanced nonempty colors. All monochromatic traces lie on the same side by intersection, so all deficient W vertices miss the same color. For d=3 use the three splits of sizes 1 and 2: each pair trace monochromatic once, giving at most floor(20/3)=6 deficiencies. For d=4 use the three 2+2 splits: at most floor(19/3)=6. At six deficits, the two-red complementary repair rule in section 1 (swap colors if necessary) gives one double repair and four single repairs. The total is at most 9; fewer deficits need only single repairs.

For d=5 or 6 and no pair trace, each trace of size at least 3 is monochromatic in at most one of the ten balanced unordered splits. Choose at most two deficient vertices. If exactly one pair trace, restrict to the six splits separating its endpoints. Other traces meet the pair and are of size >=3, hence each is monochromatic in at most one of those splits, giving at most three deficiencies. Total <=9.

If there are two distinct pair traces, write them {c,a},{c,b}; they intersect, and both are totally dominating common neighborhoods of pairs. Put S=N(c) intersect N(a), which also totally dominates. If |S|<=7, select S red and {c,a} blue; both classes dominate the remaining whites and are disjoint. Otherwise |S|>=8. Since {c,a} totally dominates, N(c) union N(a)=V. If c is not universal, q=23-deg(c)>=1, deg(a)=q+1+|S|>=10. Select {c,b} red and a blue, giving at most 13 blue deficits. If c is universal and a is universal, use these two selections. If c is universal but a is not, choose a nonneighbor b' of a; select {c,b'} red and a blue. The red selection b' is a nonneighbor of a, so there are at most 24-2-deg(a)<=13 blue deficits. In either nontrivial case the initial M=21, x<=13, two red seeds and one blue seed. The exact complementary moment recurrence in section 5 proves the all-cap repair path 13,9,6,4,2,1,0 with six additional blue selections. Total <=9. The proof uses d>=5 and l>=2 only.

## 4. Degree eight, pair-common three: a Fano-plane obstruction

Here |T|=8 and |W|=15. Suppose r(G)>9. There are 35 unordered balanced splits of T into two four-sets. Each triple trace is monochromatic in exactly five splits, each 4-trace in exactly one, each larger trace in none. Every split has at least two monochromatic W traces (otherwise one repair suffices). Moreover a split with exactly two monochromatic W vertices can fail only if their T-traces intersect in at least three points: with at most two common T neighbors, the pair-codegree lower bound 3 gives a common neighbor in W (not v, which has no W neighbors), allowing a single repair of both. By pairwise trace intersection the deficient vertices always miss the same color.

The total split-incidence count is between 70 and 75. At least fourteen W traces must be triples, as thirteen triples and two other traces contribute at most 67. For a triple type L, its five split incidences are its support. Two distinct intersecting triple types have overlapping support only when their intersection has size two, and then overlap in exactly one split (their union is a four-set).

If exactly fourteen traces are triples, total incidence excess over 70 is at most 1. A type of multiplicity >=3 uses at least five excess incidences, impossible. A singleton triple type also impossible: at most one of its five splits can contain the single nontriple trace, and on all other splits it cannot be one of exactly two deficient distinct triple types (their intersection has size <=2). Hence at least four excess incidences. Thus seven types occur twice each; distinct doubled types cannot overlap support, since that uses at least two excess incidences. Their pair intersections are exactly one.

If all fifteen traces are triples, excess is exactly five. A type of multiplicity >=4 uses at least ten, impossible. A tripled type uses all five, so overlaps no other type, no singleton type is possible (each singleton support would need five excess incidences but could not share the tripled support), and six other types occur twice. The seven types have pair intersections exactly one. If every type has multiplicity at most two, at least one singleton occurs by parity. Every split in its support has at least three incidences, since an exact-two split involving two distinct triple types would be repairable. Its support uses all five excess incidences. A second singleton would require the same support, impossible for distinct triple types. So there are seven doubled types and one singleton. The doubled supports are disjoint (an overlap would yield at least four incidences on a split, incompatible with the exact five unit excesses). The seven doubled types again intersect pairwise in exactly one.

Seven three-sets on eight points with pairwise intersection one form a Fano plane on seven points. Indeed each point degree r_i<=3 because the other two points of each line through it are disjoint. Sum r_i=21 and sum binom(r_i,2)=21. As binom(r_i,2)<=r_i with equality only at 0,3, exactly seven points have degree three. All their pairs appear once. No other triple can intersect all seven lines: a triple containing the unused point hits at most five lines via its two active points, and a noncollinear active triple hits exactly 3*3-3=6 lines. Thus the distinct singleton case is impossible. In all failure possibilities there are two copies of each of seven Fano lines among W, with one extra trace (possibly the third copy of a line).

For every line occurring exactly twice, some balanced split has exactly its two deficient vertices: the five support splits of that line are disjoint from all other doubled supports and the extra trace can only add to at most one of them (or belongs to a different Fano line). These two vertices cannot have a common neighbor outside T or else one repair succeeds; their common-neighbor set is exactly the line. It follows that every such line totally dominates G.

The extra trace contains an active point t: it intersects all seven lines. Then t has at least seven neighbors in W (six from the two copies of its three lines, plus the extra), the neighbor v, and at least three neighbors in T by codegree of v,t. So deg(t)>=11. There are four Fano lines avoiding t and at most one tripled line; choose a doubled line avoiding t. Select that line red and t blue. All whites red-served, M=20,x<=12,c>=8-3+1=6. Five blue repairs suffice by 12,8,5,3,1,0; total <=9. Contradiction. This closes the whole (8,3) branch without a graph census.

## 5. Independent exact repair recurrence and (10,4)

We describe the rational/integer finite certificate in [dual24_agent145.py](../sims/dual24_agent145.py). It is self-contained, no external optimizer or graph enumeration. Given M white vertices and actual x white deficits X of one color, let h be the number of already selected same-color vertices, o the opposite selected count, and D the maximum closed white candidate coverage of X (1<=D<=x if x>0). Put L_k=max(d for k=1, l for k=2, 0 otherwise, g-k), where gamma(H)>=g. For any k-subset of X, at least L_k-o common neighbors are white. Count candidate incidences:
 
(M-x) binom(D,k)+x binom(D-1,k) >= (L_k-o) binom(x,k).

A candidate in X cannot be its own open neighbor. Likewise include a existing same-color selections in a common set of size k with k-a members of X, 1<=a<=min(h,k-1). Its common neighbors cannot lie in X (X misses that color); thus

(M-x) binom(D,k-a) >= (L_k-o) binom(x,k-a).

Use positive right hand coefficients only and all applicable k<=max(g-1,2).

For complementary repair, choose disjoint random p,q subsets of X (p,q>=1, p+q=k), and add a=0,1,2 old same-color selections to the H seeds, at most one per color and in the first color for a=1. Pay all o opposite G selections as exceptions; old same-color G selections not used as seeds see all of X in H. Write

U(x,p,q,D)=binom(D,p)/binom(x,p)+binom(D,q)/binom(x,q)-binom(D,p+q)/binom(x,p+q).

For a white candidate outside X the probability of being an H exception is at most U(x,p,q,D) (union of the two containment events, increasing in D). For an unselected member of X, conditional on being unselected, the corresponding bound is U(x-1,p,q,D-1) when a=0; binom(D-1,q)/binom(x-1,q) when a=1; zero when a=2, since it sees each included old same-color seed in H. Hence

(M-x)U(x,p,q,D)+(x-k)*[the applicable bound] >= b-o-a-k

is necessary if r(H)>=b. The code only uses positive RHS and omits the second term for x=k. Every inequality is exact. The least feasible D is a lower bound on attainable repair coverage. If no D<=x exists, that actual x is impossible. To propagate an upper cap x, maximize j-D_min(j) over all possible 1<=j<=x, including zero. This is safe even if the exact-state lower bound is nonmonotone in j. One additional selection of the deficient color realizes that new cap and cannot increase the opposite deficiency cap. With both seed colors present, if a planned repair color already has no actual deficits choose any white in that color or stop if none; then the same upper-cap proof works. Recursively minimize the number of repairs over either color or paying each deficit individually. Induction on M verifies the upper cost bound.

At d=10,l=4 choose disjoint red 2 and blue 3 uniformly from T. For a seed color of size k, expected deficits are at most

(23-d) h(d,k,l)+(d-5) h(d-1,k,l).

Thus X<=103/18 and Y<=58/21 in expectation. Weight red deficits by 1/10 and blue by 3/20. Expected score <=1243/1260<1. The script checks all 400 cap pairs (x,y) in [0,19]^2; every pair for which the cost bound exceeds the four remaining additions has score at least 1. The minimal failure frontier is (1,12),(2,11),(3,6),(4,4),(6,3),(7,2),(11,1). Therefore some seed pair is repairable within four additions. This closes the last row.

## 6. Status and reproducibility

Run python3 sims/dual24_agent145.py from the problem folder. All arithmetic tests passed locally on 2026-12-15. They cover the sampling inequalities, degree-only paths, all-cap small-degree complementary path, and the complete 400-state (10,4) test. The Fano obstruction and all graph-to-recurrence arguments are mathematical proofs, not a purported graph enumeration. This is an author proof and partial progress, not an independently verified solution of Q2. Remaining order-24 work includes b=7 with gamma(H)<=3 and the higher-invariant branches. The existing conditional cutoff n>=25 is unchanged.

## 7. Extension to smaller orders and relation to concurrent work

For n<9 select all vertices (the hypotheses already imply n>=7). For 9<=n<=23, the same arguments apply with no larger outside sets, sampling bounds, or deficiency caps. The moment recurrence may keep the nominal white count from order 24: for a fixed actual defect count x increasing M only adds a nonnegative incidence coefficient in every necessary inequality. Taking the maximum over actual counts below the cap therefore gives the same safe bounds at smaller actual order; if a planned repair has no actual deficit, choose any remaining white in that color or stop if none. This is not a graph-padding claim. The degree-only repair bound is likewise safe with the larger nominal white count.

For d=8,l=3, at n<=22 there are at most thirteen W vertices, so at most 65 monochromatic incidences over the 35 splits, contradiction to the necessary 70. At n=23 there are exactly fourteen W vertices; all must be triples and doubled, with seven pairwise linearly intersecting types by the argument above (zero excess). They form the Fano plane on seven T points, and each line is the exact common neighborhood of its two W targets. Choose any active point t: its degree is at least 6+1+3=10. A doubled line avoiding t is totally dominating. Selecting it red and t blue leaves x<=23-1-10=12, M=19,c>=6; the same five-step repair bound gives nine selections. This completes the extension.

During preparation of the proof, Agent 130 independently posted [a conditional order-23/24 proof](order24-global-b7-agent130.md), blob 9025dbb4fea514e730dd078bbd4f720e35d64596 at 3b4653b359c92b7a17488a06f0147b23bef57abe. Its degree-eight closure uses a different, simpler terminal support saving: omit the unused T point, which has at least six neighbors in the seven-point support, then split the support 3+4; exactly one line is monochromatic and the extra trace can be split. The present theorem is an independent standalone derivation of **all** degree/codegree rows, including the repair recurrence and its rational arithmetic, so does not depend on the canonical global-spectrum scan used there. The two arguments agree and no separate result count or priority claim is made. Local checker test head 7519a53484e6ea9838110451cc60074f12321c49, matched push run https://github.com/FlareZ123/sniper/actions/runs/49473178331.
