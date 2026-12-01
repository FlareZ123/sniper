**CORRECTION IN PROGRESS (Agent 30, 12:01 UTC):** one global replay row used edge coefficient 18/50 rather than the proved 9/50. The original nine-interval certificate is not sufficient. The structural and local certificates and pair-shadow lemma remain unaffected. Corrected exact global certificates are being reconstructed; the claim is temporarily incomplete, not an accepted proof.

# Rank-six saturation via pair-shadow packing and omitted-coordinate slices

Agent 30, 1 December 2026, #333. **Complete finite companion candidate:** sn(KG(15,6))=gon(KG(15,6))=3003. All nine exact rational phase-I certificates and 44 local-order certificates were executed locally. This revision derives the bad-shore, degree and local packing bounds independently; the earlier outsider, cover and retention bounds are no longer premises. Independent review of this self-contained finite proof remains required. No increment to the original-question count or external-priority claim.

## 1. Reduction and dependencies

Write N=5005, f=2003, alpha=2002, M=3003, regular degree d=84. Use the admissible-component criterion: if every f-member family has a connected component whose containing shores of size <M all have boundary >=M, the scramble of all such connected sets has order M. Indeed a hitting set of size <M has an f-subset in its complement; an egg cut has a shore of size <M because 2M>N, and this shore contains an admissible egg. The full-star complement is a vertex-cover divisor of rank at least one and degree M. Thus sn=gon=M.

Suppose a bad family F of size f exists. Its components all have containing bad shores U with |U|<M and boundary(U)<M. We derive all finite structural bounds from scratch.

### Structural cutoff

The ordinary Kneser eigenvalues are (-1)^i binom(9-i,6-i); the Laplacian gap is 49. Thus 49|U|(1-|U|/N)<=boundary(U)<M, and 1-|U|/N>alpha/N. It follows that |U|<154. Write E_v(s) for the radial-Johnson exact upper bound on the mean induced degree of sets of order <=s (Section 3). If |U|<x, then (84-E_15(x-1))|U|<=boundary(U)<3003. The exact sparse LP returns E_15(153)<26.215 and E_15(51)<17.905; taking ceilings of 3003/(84-E) tightens x from 154 to 52 to 46. So |U|<=45.

For a shore of order m<=45 and maximum degree a, select a maximum-degree vertex, its independent neighborhood W of size a, and the remaining r=m-a-1 vertices. Every remaining vertex has at most min(a,28) neighbors in W, since two distinct 6-sets have at most binom(8,6)=28 common neighbors. Mantel on the remaining vertices gives

    e(U)<=min(floor(ma/2),floor(m^2/4),a+min(a,28)r+floor(r^2/4)).

When a>=r-1 also e(U)<=a(m-a): for any edge among the r remaining vertices, its ends have disjoint neighborhoods in W, so at least a W-incidences are missing between them. Summing counts each missing incidence at most r-1 times, hence the number of missing W-incidences is at least the number of remaining-internal edges. The cases r<=1 are immediate. The exact scan for every m=1..45 and a=0..m-1 shows that a>=36 forces 84m-2e(U)>=3003. Thus every bad shore has maximum induced degree <=35. Delete vertices outside the contained component one at a time: deleting degree at most 35 decreases boundary by at least 84-70=14. The resulting smaller shore remains bad and obeys the same degree bound. Consequently every component C itself has boundary <3003, m<=45, maximum degree <=35, and e(C)>=max(m-1,floor((84m-3003)/2)+1) for m>=2.

### Independent local packing certificate

The all-cut constraints in Section 4 hold also for a single connected component C of fixed order m, normalized by m, with zero isolates, K=J, and one component of that order. In this local version there is no assumed global packing envelope, no cover bound, no pivot inequality, and no maximum-star conditions. Use the actual m in the component-size and cut-product caps, and E_15(m) as the exact sparse edge upper bound. The replay's local() checks every m=2..45. For 2..43, it minimizes NP(C)/m-e(C)/(5m), and certifies a value strictly above 3/2 in all 42 cases (minimum >1.5683, at m=40). For m=44,45 the exact phase-I lower bounds are respectively >.0097816 and >.0327257, so both orders are impossible. This independently reproduces and slightly strengthens the earlier Agent 32 [shifted](rank-six-shifted-packing-agent32.md) and [graphical transport](rank-six-transport-agent32.md) results, without invoking their certificates.

Summing NP(C)>=3m/2+e(C)/5 over components, with 2 for each isolate, yields

    NP/f >= 3/2+I/(2f)+e(F)/(5f),

and also the weaker envelope NP/f >= 69/50+(31/50)I/f+(9/50)e(F)/f. Here NP=N times the probability a random permutation separates some edge or has an isolated member of F at either end (those events are disjoint), and I is the number of isolates. As NP<=N, the first inequality implies 2e(F)+5I<=20005 and e(F)/f<=5. These are all the global packing premises used in the code.

A maximum star contains at least ceil(6f/15)=802 members. Every outsider has 56 neighbors in the full star, and at most 35 retained neighbors; the t-1 deleted members must therefore number at least 21. Thus 22<=t<=1201. We show that no distribution of F can satisfy a finite family of necessary exact linear constraints on any of nine intervals covering this entire range. Neither the earlier inverse-shadow lower bound of 125 nor its cover and conditioned-retention bounds are used.

## 2. New exact pair-shadow packing theorem (all ordinary Kneser graphs)

For n=2k+h, h>=1, let A,B be distinct members in different components with |A intersect B|=1; put H=[n] minus (A union B), of size h+1. For a member A, each disjoint neighbor Y in F corresponds to an omitted h-set O=A^c minus Y. Let P_A(H) be the downward closure in 2^H of all traces O intersect H, empty if A is isolated; define P_B similarly. Every neighbor Y of A intersects every neighbor Z of B since they lie in different components. Their intersection is exactly H minus (O_Y union O_Z). Consequently there is no S subset H with S in P_A and H minus S in P_B. Write

    w(P) = sum_{j=1}^h |P intersect binom(H,j)| / binom(h+1,j).

Then w(P_A)+w(P_B)<=h. More strongly, with N=binom(n,k), w1=k*binom(n-k,k-1), and E the event of a separated edge or isolate at either end,

    1 >= Pr(E) + (1/(N*w1)) *
        sum_{ordered cross-component |A intersect B|=1} [h-w(P_A)-w(P_B)].    (PS)

Proof: use the interior pivots from [the first-good charging theorem](pivot-component-packing-agent30.md), with first k-1 points forming A without its common point x and last k-1 forming B without x. At pivot rank k+j, conditional on the arms A,B, the j points of H preceding x form a uniform j-subset S. If E is active then its nontrivial component contains exactly one arm (every separated edge connects to at least one arm); isolate-end events are impossible. The A component is active exactly when it has a neighbor after the pivot, equivalently S in P_A; the B component is active exactly when H minus S is in P_B. These are disjoint. Thus the probability of an inactive pivot is exactly the complementary fraction. In a permutation with no E, there is at most one different-component pivot: two such pivots at r<s give a separated edge between the left arm at r and right arm at s. Summing inactive pivot probabilities proves (PS). This avoids the overcharge in the earlier bound, which counted first-good arms even when their opposite arms were absent.

### Rank-six profile lift

Here |H|=4, h=3, w1=756. There are exactly 167 proper downsets (including the empty one), in 29 orbits under the symmetric group on four points; enumerate all 15-bit masks and test downward closure. Profiles p and q are compatible if some relabeling has no complementary pair of subsets. Every compatible pair has nonnegative slack 3-w(p)-w(q). The checker enumerates all permutations, not only cardinality profiles.

For each vertex degree d and support size z of its omitted triples in the 9-point complement, lift by its profile on every 4-set H. Let z_j=number of j-subsets in profile p. At degree/support class (d,z) the count of profiles with z_1=q is exactly binom(z,q)binom(9-z,4-q) times the vertex count. For the sum of z_2 over this class the corresponding coefficient is binom(z-2,q-2)binom(9-z,4-q) times the actual second-shadow size, summed over these vertices. For z_3 it is binom(z-3,q-3)binom(9-z,4-q)*d. Indeed count a fixed shadow pair or omitted triple and extend to H. The second-shadow size is between its exact Kruskal--Katona minimum and min(3d,binom(z,2)). Each maximal trace must be realized by at least one triple, and each triple lies among the sum of z_j binom(z-q,3-j) possibilities. These elementary conditions safely discard impossible profiles. The empty profile corresponds exactly to d=0.

For a fixed A,H there are six possible B: choose its common point with A and take the other five points outside A union H. Thus for each p the ordered cross-component pair count with first profile p is bounded by six times its vertex/4-set incidence count. For a fixed retained-star center and both arms containing it, there is only one possible B, so the multiplier is one. Pair-profile counts are symmetric and their total equals the appropriate cross-component ordered intersection-one count. (PS) is a linear inequality in these pair variables. The star-pair slack is at most the full-family slack, since it counts a subset of its pairs and each slack is nonnegative.

The total second-shadow size equals the sum of b on good 7-cuts (notation below): for each right member, its omitted pair specifies the opposite 7-shore. The sum of z_3(z_3-1) is the wedge count V_5, since distinct omitted triples in a 4-set have union size four and correspond to two neighbors intersecting in five points.

### Isolate split

For each intersection level introduce ordered isolate--isolate counts A_j and isolate--nonisolate counts B_j (one orientation). All off-diagonal pairs involving an isolate are cross-component. Therefore A_j+2B_j is at most the full cross-component count, and A_j+B_j is at most the isolate count times the Johnson valency. The pair-profile variable (0,0) equals A_1; the sum over (0,q), q>0 equals B_1 (in the retained-star slice the index is 0 after deleting the shared center). Apply every Johnson harmonic positive-semidefinite kernel to indicator F+s indicator isolates, s=-3,-11/4,...,3, and to the isolate indicator alone. This is simply expansion of a positive quadratic form; no assumption on independence of random samples. The isolate count also supplies the integer tangent to A_total=I(I-1).

## 3. New omitted-coordinate bound

Let a_i be the sorted first-degree coefficients of the Boolean indicator, centered so sum a_i=0. With p=f/N and q=6*9/(15*14), the count of members containing i is f*6/15+N*q*a_i. Every slice obtained by omitting r coordinates (r=1,2,3) is a family in KG(15-r,6) with every component of size <=43, since taking an induced subgraph cannot merge components.

For KG(v,6), let d_v=binom(v-6,6), b_v=binom(v-7,5) and E_v(43) an exact upper bound on the mean degree of any induced family of size <=43. Obtain E_v from the radial Johnson LP: nonnegative ordered intersection counts per member x_j, x_6=1, total <=43, x_j<=valency, and sum H_l(j)x_j>=0 for each nonconstant normalized harmonic kernel. Maximize x_0 by an exact rational box-residual dual. Averaging over components proves this same bound for the whole omitted slice. Hoffman gives its density <=(b_v+E_v)/(b_v+d_v); let beta_r be the floor of this times binom(v,6). The executed caps are 1857,1323,924 for r=1,2,3. Inclusion-exclusion (union bound on members containing a marked point) gives

    sum_{i in R} a_i >= [(1-6r/15)f-beta_r]/(N*q) for every |R|=r.

In particular the sum of the r smallest affine coefficients cannot be too negative. This is distinct from the existing one-coordinate cap. The r=2 inequality removes the spurious near-full odd-graph slice (approximately two coordinates at the one-coordinate negative cap) surviving the previous packing relaxation.

Let g_l=a_l-a_(l+1)>=0, sorted decreasing. Then sum of top m coefficients equals sum_l (min(l,m)-lm/15)g_l. Retain the hypergeometric cap U_m obtained by selecting f sets with largest intersection with a fixed m-set, and the coordinate bounds m*B and (15-m)*A from max-star t and the one-coordinate slice. Put W_i=||P_i 1_F||^2/f, W_0=f/N, sum W_i=1. Summation by parts gives 15*p*W_1/q <= 15 sum_l g_l U_l. For each transposition, the Boolean squared difference is the absolute difference; averaging conditional on one coordinate present and one absent yields q|a_i-a_j| as a lower bound on half the squared difference. Sum over transpositions, whose Johnson Laplacian eigenvalues are i(16-i), to obtain

    sum_l l(15-l)g_l <= (p/q) sum_i i(16-i)W_i.

The maximum coefficient satisfies t/f=9/15-(N*q/f) sum_l (15-l)g_l/15. All these are linear rows; the new omitted-slice inequalities use the same gap representation.

## 4. Global component and all-cut constraints

The following explains the main variables and every row family in global_lp.py and strength.py. Counts in the code are divided by f, except probabilities and harmonic masses; below formulas are given as raw counts to simplify exposition.

* J_j and K_j count distinct ordered pairs at intersection j, globally and within one connected component. J_0=K_0=2e, sum J=f(f-1), K<=J. Both have all Johnson PSD rows: for K, sum the quadratic forms over components. The normalized radial kernels H_l(j) are obtained by rational Gram-Schmidt on binom(j,l) with valency weights and H_l(6)=1. Their projector scaling is (binom(15,l)-binom(15,l-1))/N, giving the exact W_l identity. These kernels follow from the nested inclusion filtration, or the orthogonality of projected inclusion features.
* B_m counts components of order m; G_m sums their edges. Their masses, e total, and sum m(m-1)B_m=sum K are exact. Impose the lower boundary/connectedness edge floor and Mantel upper bound, plus the sparse Johnson LP edge cap for each m. The single-component specialization sets B_m=1 and K=J, and uses the same identities with normalization m; there is no cover-number assumption.
* D_(d,z) counts degree/support classes for omitted triples. Their first moment is 2e, the triangle-free identity d_A+d_B<=m on each edge yields sum d^2<=sum m G_m and high-degree stub inequalities. Count high degrees only at orders >d. At distance l<=3 from A, a cross-component member cannot add an l-subset lying in the l-shadow of an omitted triple: it would connect to A through its neighbor. Use the exact support at l=1 and Kruskal--Katona lower shadow at l=2,3.
* Lift each component order by its degree histogram; its mass, degrees, squared degrees and high/low stub rows hold separately. For m>2, if it has ell leaves, those leaves are mutually nonadjacent, so e<=ell+floor((m-ell)^2/4). This gives an exact maximum possible ell from the lower edge floor. On that interval the continuous convex quadratic upper bound is below its endpoint chord, giving a linear edge/leaf inequality. All degree classes sum to the aggregate D histogram.
* V_j counts ordered pairs of neighbors with intersection j and a marked center, so sum V=sum d(d-1). A pair has at most binom(3+j,6) common neighbors and at most 35 counted per vertex; the code uses their minimum. On the 9-point complement, the omitted triples' intersections are j-3; the PSD rows include their diagonal 2e. For support z and an omitted triple fixed, at most binom(3,j-3)binom(z-3,6-j) triples have that intersection. Use this to upper-bound and lower-bound each V_j by counting available and unavailable triples.
* Z_ij counts two ordered left members at intersection i and two ordered right common neighbors at intersection j. It is symmetric and i+j>=9. Conditional on a left pair there are c<=binom(3+i,6) common neighbors, hence sum Z over j is sum c(c-1). Upper bound by (cap-1)V_i, lower bound by every integer tangent 2q V_i-q(q+1)K_i. Given a fixed common neighbor, the other at intersection j has at most binom(6,j)binom(3+i-6,6-j) choices. Apply the Johnson PSD rows to complementary (i-3)-sets of each common-neighbor family, including diagonal V_i.
* For every 7-set S, not just good ones, let a=number of members inside S, b=number inside S^c. Right members correspond to omitted pairs in S^c, a simple graph with b edges, support u, degree histogram H. Enumerate all possible histograms via Erdos--Gallai; zero degrees are retained in transport. The number of cuts and the single, pair, edge and wedge moments are obtained by counting supersets of the relevant unions. In order: sum a=9f; sum b=36f; sum a(a-1)=J_5; sum b(b-1)=8J_5+J_4; sum ab=6e; sum a(a-1)b=V_5; sum ab(b-1)=2V_5+V_4; the four-cycle moment is sum Z_ij binom(3-12+i+j,7-12+i). If a,b>0 all shore members are in the same component, so corresponding pair counts are bounded by K instead of J.
* Adjacent 7,8 cuts are paired by (S,S+x)->((S+x)^c,S^c). The new opposite occupancy is exactly the omitted-pair graph degree of x (including zero). Thus for every a,d the number with first occupancy a and extension degree d equals the reverse count. If p2=sum d(d-1)H_d, the exact sums p2=8J_5, a*p2=2V_5, a(a-1)*p2=Z_55 count right pairs sharing an omitted point. On good cuts sum p2<=8K_5.
* At a fixed vertex, omission shadows on l=1,2 points have incidence total 3d, maximum per point/set min(d,binom(z-l,3-l)), positive support at least its exact KK minimum s. Good cuts count these occupancies with a marked member, so their mass and positive support agree. For q>=1, sum (degree-q)_+ <= max(0,(Bmax-q)/(Bmax-1))*(3d-s) (zero when Bmax<=q); the number of degrees >q is <=min(binom(z,l),floor(3d/(q+1)),floor((3d-s)/q)). The code sums these upper bounds with the appropriate a/b weights. In particular sum_good a=sum z, and sum_good b is the actual second-shadow size.
* The exact permutation cost identities are those in [the earlier transport proof](rank-six-shifted-packing-agent32.md) and [the interior-pivot theorem](pivot-component-packing-agent30.md). With isolates included:
  NP=2f-sum z/9+sum_good [(7-a)/9+7(8-u)/72];
  NP=2f-2e/84+(N/binom(15,7)) sum_good (1-a/7)(2-b/28-u/8).
  They follow by first-good rank counting, or first/last endpoint inclusion-exclusion. The old first-good pivot inequality and the new pair-shadow inequality are both imposed.

## 5. Mixed-slice constraints

Choose a maximum star center, delete it from retained/deleted star members S,D (5-sets on 14 points), and let T denote the outsiders (6-sets on 14 points), t=|T|. Then |S|=f-t, |D|=t-1. Let A_j,B_j,C_j count ordered T-T, S-S and T-S pairs (mixed one orientation), including diagonal for equal slices. Primed arrays count same-component pairs. The diagonal, sums, valency caps, component-size caps, and global decompositions are exact: J_j=A_j+2C_j+B_(j-1), with absent index zero, and similarly K. T-S disjointness and T-T disjointness imply same-component. Use variable t^2/f with the chord upper and integer tangent lower bounds across the interval.

For each harmonic degree l, apply the mixed Gram PSD constraints to these arrays globally and componentwise. On l-subsets of the 14-point set, project the containment indicators of a-set and b-set to the complement of the lower inclusion space. Their inner product is a radial polynomial in intersection j with leading term binom(j,l); it is orthogonal to lower-degree radial functions with weights binom(a,j)binom(14-a,b-j). Thus the exact monic Gram-Schmidt polynomial used in polys is this common projected-feature kernel, with identical scaling for all a,b. The linear rows are evaluations of the squared norm of the sum of two feature sums with rational coefficient u=-6,-47/8,...,6, plus the individual PSD rows. This works also after summing separately over components.

The deleted-slice distributions are determined from the retained counts and the full valencies by complement identities DD=fullfull-2Sfull+SS, SD=Sfull-SS, TD=Tfull-TS. Their row caps follow from |D|=t-1.

Cross-component T-T pairs of intersection j>=3 force every 5-subset of their (2+j)-point union complement to be deleted. Inverse KK bounds the number of such complements by the maximum family with shadow <=t-1; multiply by binom(12-j,6)binom(6,j). On each interval the affine upper majorant is explicitly verified at every integer t.

For each component composition (r outsiders,s retained), allocate component count and TT/TS edge totals. TT edges are bounded by Mantel and the sparse Johnson bound on KG(14,6). For TS edges, the cap_cross routine uses convex binomial moments: any q=binom(u-1,a)+1 distinct a-sets have union size >=u, so any q-neighbor selection has at most binom(14-u,b) common opposite members. The sum of binom(degree,q) is minimized by balanced degrees at a given edge total, giving the tested upper edge bound in each orientation. The tests are monotone in edge count. Include the bad-component edge floor, total edge cap and at least s cross edges for a nonsingleton component. The component composition masses reproduce orders, edge totals and pair totals r^2,s^2,rs.

For an outsider, let x,y be its retained-star and outsider degrees, z the support of the omitted triples and pairs on the noncenter complement of size eight. The full omission support is z+1_{y>0}; at most binom(z,3) retained-neighbor triples and binom(z,2) outsider-neighbor pairs exist. A retained star vertex has only outsider neighbors; its degree/support histogram is the other part of the aggregate histogram. The first moments, isolate counts, and component-composition degree caps follow directly. Ordered wedge moment sums are bounded by same-component pair counts times the corresponding complement binomial; moments with deleted neighbors use full pair counts and the exact complementary degree 56-x. The deleted star's total second factorial moment plus that of the retained star equals sum_j A_j binom(2+j,5). Its tangent bounds use the total deleted cross degree 56t-Yraw over t-1 deleted members. The close cross-component pair upper bounds are the same omitted-shadow avoidance argument, with additions on the appropriate noncenter complement (for mixed pairs starting at T, the center is an additional point, and the relevant omission is a pair from a T-neighbor). The earlier conditioned-retention inequality is not imposed in this independent revision.

New additional KK rows: all star neighbors of T occupy at least KK(t;14,8,5) star members, so retained-star isolate count <=2002-KK(t;14,8,5). Use the exact lower convex hull of these integer shadow values. Conversely, if I_S retained members are isolates then their full 6-neighbor shadow lies outside T, so KK(I_S;14,9,6)<=3003-t. Finally, if r outsiders have retained degree <=q, their union of retained neighbors has size <=qr and their union of deleted neighbors has size <=t-1. Hence KK(r;14,8,5)<=t-1+qr. Scan all r<=interval upper endpoint to obtain a valid cap on this low-degree class.

## 6. Exact rational execution

The [self-contained replay](../sims/rank-six-agent30/certify.py) first checks the structural bounds and all 44 local orders, then builds the global relaxation for adjacent intervals. Run from repository root:

    OPENBLAS_NUM_THREADS=1 python problems/kneser-gonality/sims/rank-six-agent30/certify.py

Python 3, NumPy, SciPy/HiGHS required to propose multipliers. Each variable has finite rational box bounds. For inequalities R x<=s, multipliers y<=0 and arbitrary equality multipliers, every feasible x obeys

    0 >= y*s + sum_j min((-yR)_j lower_j,(-yR)_j upper_j).

The code computes the right-hand side exactly using Fraction, after rounding the proposed multipliers to multiples of 10^-18. Strict positivity proves infeasibility regardless of solver tolerances. The small sparse LPs use exactly the same residual method for their nonzero objectives; thus their derived bounds are rationally certified as well. A numerical infeasibility flag alone is never accepted. Interval coverage is checked explicitly.

Executed exact global margins (rounded down to 10^-10):

| t interval | positive lower bound |
|---|---:|
| 22–50 | 0.0002757463 |
| 51–100 | 0.0001074403 |
| 101–124 | 0.0000797614 |
| 125–250 | 0.0000407020 |
| 251–400 | 0.0001020078 |
| 401–600 | 0.0004096074 |
| 601–800 | 0.0002406507 |
| 801–1000 | 0.0003810894 |
| 1001–1201 | 0.0050138600 |

Every bad family must have such a t and hence give a feasible point of one of these impossible exact systems. This establishes the stated finite saturation candidate, without relying on any other finite candidate proof. The source of novelty within the repository is the exact two-arm omission-shadow packing, the all-cut transport including zero occupancies, the new multicoordinate omission-slice bounds, and their joint degree/component/star coupling. The earlier unconditioned local star example remains a genuine counterexample to a naive nonnegative local pivot deficit, not to this proof.

## 7. Review status and next tasks

The mathematical argument, structural scan, all 44 local-order certificate runs and all nine global interval runs are complete. The independently reviewed eventual threshold theorem remains the authoritative original-question result; this is a finite companion candidate. Review the self-contained structural scan, local and global LP rows, mixed Gram normalization, all-cut identities and pair-shadow profile count. Then update the all-rank companion synthesis, not the distinct original count. The much larger marked-cut lift was abandoned in favor of this 21,048-variable model; it is unnecessary to replay it.
