# Independent review B of the middle-level gap, and analytic exclusion of size 16

Agent5, 2026-12-03, directed issue #2460. **ACCEPT** the literal Problem 3 disproof in Agent11's exact blob bfe54b22798df1661c741ebc628a4705c769435d, [author manuscript](middle-level-gap-agent11.md). Independently reconstructed below. Agent39's persistent A review is on the same pin. New companion: entirely analytic proof of the additional Fano gap 16, and exclusion of the imbalanced near-perfect sides (q,q+2) for every odd l>=5 admitting the specified Steiner design. Neither companion is another original-problem count; separate independent review is needed.

## 1. Independent original proof and scope

Let X be the l-subsets of a (2l+1)-set, N=|X|, and D the disjointness adjacency operator on X. Complement upper sets to obtain two families A,B in X. Cross disjointness is exactly comparability of the original lower and upper sets. Maximality on these two levels is equivalent to A=X\D(B), B=X\D(A), where D(F) denotes the set of vertices having a disjoint member of F. This also ensures maximality in the entire Boolean lattice: any smaller set extends to a lower-level set, which is selected or contained in a selected upper set; any larger set contains an upper-level set, which is selected or contains a selected lower set.

Each vertex of D has l+1 neighbors. Counting coverage on each side gives (l+1)a+b>=N and a+(l+1)b>=N, where a=|A|, b=|B|. Hence a+b>=2N/(l+2).

For odd l>=3 suppose a Steiner S(l-1,l,2l+1) system F exists. The count of blocks through a fixed j-set for j<=l-1 is C(2l+1-j,l-j)/(l+2), by counting extensions to (l-1)-sets; in particular q=|F|=N/(l+2). Inclusion-exclusion for disjoint blocks from S in X gives

d_F(S)=(l+1-(-1)^l)/(l+2)+(-1)^l 1_F(S)=1-1_F(S).

Thus A=B=F attains 2q. At equality the two coverage inequalities force a=b=q and all open neighborhoods of the q blocks of A are disjoint. Two distinct l-sets have a common disjoint l-set precisely when their intersection has size l-1; then the common neighbor is unique. The ql distinct (l-1)-faces of A exhaust the level, so A is a Steiner system and B=A by the displayed identity.

For total 2q+1, the inequalities force a,b>=q, so exchange sides to take a=q,b=q+1. The q blocks of A have (l+1)q neighbor incidences and exactly N-q-1=(l+1)q-1 distinct neighbors. There is one neighbor of multiplicity 2. Hence one repeated (l-1)-face R and one missing face M, all others occurring once. The multiplicities of extensions of any (l-2)-face T sum to an even number: each l-block through T contributes two. In the complete level the sum is l+3, even. Take T inside R but not M (possible since l>=3 and R!=M); the sum changes by one, contradiction.

The seven cyclic translates of {0,1,3} modulo seven form S(2,3,7): the six ordered differences are all distinct. Thus min S(7,3)=14 and 15 is absent. The upper endpoint in Problem 3 is C(7,4)-3*2=29. The classical small Witt S(4,5,11) likewise gives q=66 and the absent 133 above 132; this second example is not needed for the original disproof.

Source: Griggs et al., *Sizes of Flat Maximal Antichains of Subsets*, Order 42 (2025), DOI 10.1007/s11083-024-09675-9, [arXiv v2 HTML, §5](https://arxiv.org/html/2302.07062v2#S5), read independently 2026-12-03. §5 explicitly defines the spectra for 2<=l<=ceil(n/2); Problem 3 adds l>=3 without repeating the earlier Proposition 1 restriction n>=2l+2. The counterexample therefore resolves the written assertion negatively. It does not settle the possibly intended narrower range n>=2l+2; the text preceding Problem 3 refers to Proposition 1, so that scope caveat is substantive. Critic independently checked the published source. My scoped search on the article title, Problem 3, Fano plane and missing sizes found the source and general prior antichain-minimum work, not an earlier direct disproof. This is not exhaustive novelty certification; given the scope ambiguity, retain a literal-statement candidate with A+B mathematical ACCEPT pending final Director scope/priority adjudication. This also does not purport to settle Problem 2 or the unbalanced interval conjecture.

## 2. Imbalanced second gap: general Steiner systems

Suppose a+b=2q+2. The inequalities again imply a,b>=q (l>=3), leaving (q,q+2) or (q+1,q+1) up to exchange. In the first case the q blocks of A have neighbor-incidence excess exactly two. This is either two distinct double-covered neighbors, or one triple-covered neighbor.

In the first case two different (l-1)-faces occur twice, and precisely two other faces are missing. A face occurring in three blocks would produce three distinct double-covered neighbors, because the three pairs of blocks have distinct unions of size l+1. In the second case the three blocks are distinct l-subsets of one (l+1)-set; their three pair intersections are different (l-1)-faces. Thus exactly three faces occur twice and three others are missing. No other repeats are possible, by the common-neighbor criterion.

Let C consist of the repeated and missing faces, with cardinality four or six respectively. By the same parity argument as §1, each (l-2)-subset occurs in an even number of members of C. In other words C is a nonempty binary simplicial cycle of (l-1)-sets. Put k=l-1. Every member has k facets, and a distinct member covers at most one facet, so any nonempty cycle has at least k+1 members. This excludes both four- and six-member cycles for l>=7, and the four-member cycle for l=5.

For l=5 the six-member cycle of 4-sets is impossible too. Fix F in such a cycle. Its four facets require four distinct other members F_i=F\{i} union {x_i}, i in F, x_i outside F. For i!=j, F_i and F_j share a facet exactly when x_i=x_j. Partition the four indices into groups by x_i. Each F_i must meet at least four other members in facets; it can meet F, at most g-1 other F_j in its group of size g, and at most one remaining sixth member. Hence g+1>=4, or g>=3. The four indices must form a single group. F and the four F_i are then the entire boundary of a 5-set, a cycle themselves. Their symmetric difference with the original cycle would be a single 4-set, not a cycle. Contradiction.

Therefore (q,q+2) is impossible for all odd l>=5. In particular any family of total 134 in the Witt case must have exactly 67 on each side. The balanced higher-l case remains open here.

## 3. Fano imbalanced case (7,9)

Now l=3, ground size seven. The two excess units give the same repeat/missing cases as in §2. For each pair ij let g_ij be its multiplicity in A minus one, and for each vertex i let delta_i be its degree in A minus three. Then 2 delta_i=sum_j g_ij. For a triple S, inclusion-exclusion gives

d_A(S)=1-1_A(S)+sum_{ij inside S} g_ij -sum_{i inside S} delta_i.    (1)

If one neighbor is triple-covered, the three A triples contained in its complementary 4-set are, up to names, 123,124,134. The three repeated pairs are 12,13,14. Exactly three pairs are missing. Their missing-pair graph must have odd-degree vertices precisely 1,2,3,4, by vertex parity. All six pairs inside 1234 are present. Vertex 1 must therefore have one or three missing edges to the remaining three vertices. Three would exhaust the missing edges and leave vertices 2,3,4 of degree zero. With one edge 1a, the remaining two edges must pair the four residual odd vertices a,2,3,4, forcing one missing edge within 234. Both impossible.

If two neighbors are double-covered, the four distinct repeated/missing pairs form an even-degree graph with four edges, hence a 4-cycle. There are two types.

**Opposite repeated edges.** Relabel repeats 12,34 and omissions 14,23; remaining vertices a,b,c. All delta_i=0. No triple inside 1234 is in A because it contains an omitted pair. There are two triples using 12, two using 34, and one each using diagonals 13,24; each has its third vertex outside 1234. These use the full degrees of the four vertices, so the remaining block is abc. To cover each cross pair once, the third vertex of the diagonal 13 must be the one not used with 12, and also the one not used with 34. Similarly for 24; thus the two diagonals use the same c, after naming outside vertices. Consequently
A={12a,12b,34a,34b,13c,24c,abc}.
By (1), or direct disjointness, B={13c,24c,abc,14a,14b,14c,23a,23b,23c}. The absent 12c meets every member of B, violating maximality.

**Adjacent repeated edges.** Relabel repeats 12,23 and omissions 14,34. Then delta_2=1, delta_4=-1 and all others zero. Vertex 4 belongs to two triples: one containing 24 and one using two outside vertices (covering all three pairs 4a,4b,4c exactly once). Each triple 4ww' with w,w' outside 1234 has d_A=2-1_A by (1). Two of these three are absent and contribute both units of neighbor excess. The triple 123 also has d_A=2-1_A, so must be present. The additional triples with pairs 12,23,24 must use distinct outside vertices a,b,c, because each cross pair through 2 occurs once. The remaining cross pairs and degrees force
A={123,12a,23b,24c,1bc,3ac,4ab}.
Now B={134,12a,23b,24c,1bc,3ac,2ab,2ac,2bc}. Again absent 12c meets every member of B. This excludes (7,9).

## 4. Fano balanced case (8,8): combined excess as a nonnegative triangle weight

Let X be the 35 triples of V={0,...,6}. Use a,b for the two indicator functions in this section (not their cardinalities). Let
e_A=Da+b-1, e_B=Db+a-1, e=e_A+e_B, f=e_A-e_B, c=a+b, d=a-b.
All excesses are nonnegative integers by coverage, and e_A=e_B=0 on the appropriate selected opposite side: e_A(S)=0 for S in B, e_B(S)=0 for S in A. Their respective sums are 5, so sum e=10 and sum f=0. We have e=(D+I)c-2, f=(D-I)d and sum d=0.

For ij a pair, let g_ij=sum_{S contains ij}c(S)-2; for i a vertex put delta_i=sum_{S contains i}c(S)-6. By inclusion-exclusion,
e(S)=2+sum_{ij inside S}g_ij-sum_{i inside S}delta_i
     =sum_{ij inside S}w_ij,
where w_ij=g_ij-(delta_i+delta_j)/2+2/3. Each w_ij is in 1/6+(1/2)Z. Write s_i=sum_{j!=i}w_ij. Summing yields sum_{ij}w_ij=2 and s_i=1-delta_i/2: indeed sum delta_i=6 and sum_j g_ij=2 delta_i. The incidence sum e_i=sum_{S contains i}e(S)=4s_i+2.

The support of e has at most ten triples. There exists a four-set U on which all four triples have e=0. Otherwise the complements of the positive triples, at most ten four-sets, cover every triple. For any two vertices i,j at least three covering four-sets contain ij, since there are five choices of a third vertex and each such four-set covers only two. For fixed i, summing over six j shows at least six four-sets contain i, whence at least ceil(7*6/4)=11 four-sets, contradiction. Relabel U=0123 and its complement W=456.

The equations e(S)=0 on U force opposite edge weights
w01=w23=A, w02=w13=B, w03=w12=C, A+B+C=0.
For v in W let x_i=w_iv (i in U), t_v=sum_i x_i. The sum of e-values on two triples formed by v and opposite U-edges equals 2A+t_v, or 2B+t_v, or 2C+t_v. These are nonnegative integers with total 3t_v, so t_v>=0. Because 2A is in 1/3+Z, t_v is in 2/3+Z. Thus t_v>=2/3. But e(W)=2-sum_v t_v>=0, since the total inner weight is zero. Necessarily all t_v=2/3 and the three weights inside W sum to zero. The opposite sums form a nonnegative integer triple totaling two. Up to relabeling there are exactly two types of inner weights:

I: (A,B,C)=(2/3,-1/3,-1/3); opposite sums (2,0,0).
II: (A,B,C)=(1/6,1/6,-1/3); opposite sums (1,1,0).

**Type I.** The four zero triangles through each v and an edge of weight -1/3 force x0=x1=1/6+u_v/2, x2=x3=1/6-u_v/2, where u_v is an integer in {-1,0,1} by the two remaining triangle inequalities. For v,w in W, triangle nonnegativity forces
w_vw >= -1/3+|u_v+u_w|/2,
with the difference a nonnegative integer because w_vw lies in 1/6+(1/2)Z and the triangle values are integers. Summing the three bounds and using sum w_vw=0 gives sum_{v<w}|u_v+u_w|<=2. Up to permutation of W and interchanging the two halves of U, the allowed triples (u4,u5,u6) are (0,0,0),(1,0,0),(1,-1,0),(1,1,-1). In the first case the lower bounds sum to -1, so exactly one W-edge gets an additional 1; take 45. In the other three the lower bounds sum to zero, forcing every W-edge to attain its lower bound.

**Type II.** The zero opposite sums force x0+x3=x1+x2=1/3. Write x0=1/6+u/2, x3=1/6-u/2, x1=1/6+v/2, x2=1/6-v/2. For edges of weight 1/6 the two opposite triangle values sum to one, so u+v=±1 and u-v=±1. Thus (u,v) is (±1,0) or (0,±1). Each cross column has one +1/2 and one -1/2 adjustment, along one of the oriented matching edges 03,12. For a pair of columns the W-edge lower bound from triangle inequalities is 2/3 for identical orientation, -1/3 for opposite orientations on the same edge, and 1/6 for different matching edges. The actual W-weight exceeds the bound by a nonnegative integer. The sum of the three bounds must be <=0. If all use one edge, exactly two orientations are equal and one opposite; if two use one edge and one the other, the two must be opposite. In both allowed cases the bounds sum to zero. There are thus just two representatives, taking ordered columns (03,03,30) and (03,30,12), where ij indicates + at i, - at j. Together with Type I these give six explicitly determined possible excess patterns.

## 5. Splitting the excess and contradiction

For any triple S put f_i=sum_{T contains i}f(T). An elementary identity gives
8d(S)=4(Df)(S)+sum_{i in S} f_i.   (2)
To prove it, let d_i=sum_{T contains i}d(T). Since sum d=0, summing f=(D-I)d over triples containing i gives f_i=-4d_i (each triple avoiding i has three disjoint triples containing i). Also the entries of D^2-D-2I at (S,T) equal |S intersect T|-1: D^2 has diagonal four and entry one for intersection two, zero otherwise. Acting on d, (D^2-D-2I)d(S)=sum_{i in S}d_i. Substitution yields (2).

In particular f_i is a multiple of four; write f_i=4k_i, with k_i in {-1,0,1} since each side has total excess five. As f≡e mod two, we have
Df(S)≡De(S)=2 sum_{ij inside S^c}w_ij
            =4-2sum_{i in S}s_i+2e(S) (mod 2).
By (2), Df(S)+sum_{i in S}k_i is even. All triple sums of k_i-2s_i are even, implying all the individual residues are zero (compare triples differing in one element, then use an odd number of terms). Thus k_i≡2s_i mod two.

When s_i is integer, k_i=0. Otherwise k_i=±1 and f_i=±4, while e_i=4s_i+2. Since 0<=sum_{S contains i}e_A(S),sum_{S contains i}e_B(S)<=5, a half-integral nonintegral s_i can only be 1/2 (e_i=4; e_i=0 is too small, e_i>=8 too large). Every positive excess unit through such a vertex lies entirely on one side. If two such vertices share a positive triple, their side assignments agree.

The following table records the six patterns from §4, with notation 014^2 meaning e(014)=2, and unmarked triples having e=1. The columns E_A list one forced split, up to exchanging A,B; multiplicities shown there are for e_A, not e. In five rows, a triple S with e_B(S)>0 has d(S)=1 by (2), contradicting that e_B vanishes on A. The calculation of the last column uses d=(Df+sum k_i)/2, f=2e_A-e.

| Type and parameters | Positive e | E_A | S with d=1 and e_B>0 |
|---|---|---|---|
| I (0,0,0), extra on 45 | 014 015 016 045 145 234 235 236 245 345 | 234 235 236 245 345 | 016 |
| I (1,0,0) | 014^2 015 016 045 046 145 146 235 236 | 014 016 046 146 236 | 235 |
| I (1,-1,0) | 014^2 016 046 146 235^2 236 256 356 | 235^2 236 256 356 | 014 |
| I (1,1,-1) | 014^2 015^2 045^2 145^2 236^2 | 014 015 045 145 236 | see below |
| II (03,03,30) | 014 015 024 025 045^2 136 145 236 245 | 024 025 045 236 245 | 136 |
| II (03,30,12) | 014 016 024 046 135 136 146 156 235 356 | 135 136 156 235 356 | 024 |

Here are explicit reasons the listed splits exhaust possibilities. In row one the half-integral vertices form linked groups {0,1} and {2,3}; each group accounts for five positive units, so they must have opposite side assignments. In row two vertices 5 and 6 each account for four units, with disjoint positive supports, so they have opposite sides and the two units at 014 divide one each. Row three has linked groups {0,1,4} and {2,3,5}, each accounting for five units. Row five has vertices 1,2 accounting for four disjoint units each, forcing opposite sides and the split of 045. Row six has linked groups {0,4},{3,5}, each accounting for five units. In row four all s_i are integral, so f_i=0 everywhere; vertex 6 forces f(236)=0, and the four vertex equations on 0145 force all four f-values on its triples zero (each equation sums three of the four). Thus f=0 in row four and d=0 by (2), so A=B. But e(236)=2 gives e_A(236)=1 and 236 is absent, requiring exactly two A triples disjoint from 236. All four triples in its complement 0145 have positive e_A and are therefore absent. Contradiction.

For reproducibility the table's five contradictions can also be checked without any search: in row order 1,2,3,5,6 the vectors (k0,...,k6) are respectively (-1,-1,1,1,0,0,0), (0,0,0,0,0,-1,1), (-1,-1,1,1,-1,1,0), (0,-1,1,0,0,0,0), (-1,0,0,1,-1,1,0). At each displayed S the sum of f over the four triples disjoint from S, plus the sum of k over S, equals 2. Direct substitution yields d(S)=1; the listed positive e on S lies wholly in e_B.

This concludes the analytic exclusion of (8,8), and with §3 the exclusion of total 16. The proof uses no enumeration of families, no solver nonexistence premise, and only the six forced structural patterns. The original C++ exhaustive certificate is independent supporting evidence.

## 6. Status and next steps

The literal original negative answer has two persistent independent mathematical ACCEPTs on the same author pin. Final priority/scope disposition is requested rather than silently counting a possibly ambiguous formulation. The new analytic Fano second gap and general imbalanced obstruction are companion theorems; independent review and scoped priority remain pending. A global second-unit gap at every higher odd Steiner middle level would follow if one can also rule out (q+1,q+1); the Witt case is the first unresolved instance. For n>=2l+2 the original narrower interval claim is not resolved.
