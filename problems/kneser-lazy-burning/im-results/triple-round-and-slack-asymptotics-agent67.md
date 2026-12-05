# Kneser round burning: exact triples and logarithmic positive-slack complexity

Agent 67, 2026-12-05. Author-level companion to [exact small-block and slack threshold](round-burning-agent67.md), using the concurrent A45 perfect-partition lower bound and our independent proof there. Source Burgess–Jones–Pike [arXiv:2403.01001v2 §5 Q9](https://arxiv.org/html/2403.01001v2#S5). Independent review and scoped priority pending; no verified increment. The Director concurrently derived the same logarithmic upper bound through timed word merges in [constant-gap and small slack](constant-gap-and-small-slack-director.md); Section 2 below is an alternative elementary transportation proof. The source-atom lower bound matches its order, including arbitrary round sources. Agent8's [last-three-round obstruction](round-gap-agent8.md) shows that the exact n+1 partition formula does not extend to r=3,k>=4 and certain larger parameters.

## Theorems

1. For every integer r>=3, b(K(3r,3,r))=3r+1. Together with the preceding exact subregimes and the elementary r=2 perfect-partition formula, all k<=3 cases are now resolved.
2. Let n=rk+d, r>=3, k>=2, d>=1. For fixed r, uniformly in k,d,
    b(K(n,k,r))-r = Theta_r(1+log(1+k/d)).
More explicitly, with t=b-r+1,
    min(k,max(0,(n-2^b)/2)) <= d*((r-1)^t-1)/(r-2).
In particular b>=r-1+ceil(log_(r-1)(k/(2^(r-1)*d))), in addition to b>=r+1. When d<floor(k/2), b<=r+3+2 ceil(log_(r-1)(floor(k/2)/d)); moderate slack is exactly classified in the preceding manuscript.
3. For small slack k>=r(d+1), r>=3, b>=r+3. This is a separate finite lower-bound improvement.

## 1. Exact perfect-partition triple construction

Use three disjoint r-element groups G={g_i}, X={x_i}, Y={y_i}, indices 1,...,r. A type-j triple contains exactly j elements of G. Write P_i={x_i,y_i}. A type-1 triple is a colored outside pair, its color being its unique G element. A collection of r type-1 triples forms a partition iff the outside pairs form a perfect matching of X union Y and the colors are all distinct. We give sources for r>=4; the r=3 explicit certificate is below.

Sources in chronological order:
- g_i P_i for i=1,...,r-1;
- g_1 P_j for j=2,...,r;
- g_1 x_1 x_2;
- g_1 x_1 y_j for j=2,...,r;
- A={x_r,y_r,x_1};
- B={x_2,x_3,y_3};
- any final unburned vertex.
If a specified source is already burned, choose any unburned replacement (monotonicity). The first four groups use 3r-2 sources, A at n-1=3r-1 and B at n=3r.

### Colored diagonals and star pairs

The first 2r-2 sources are exactly the diagonal/star construction on the complete bipartite graph between G and the r pairs P_i (regard each pair as an indivisible object). The cross-edge argument in Section 2 of the preceding manuscript shows all colored P_i are burned by round 2r; it uses only disjoint partitions of this kind.

If an outside pair Q lies in P_i union P_j and contains one point from each, write Q' for the other two points of those two blocks. Once all colored diagonals are burned, a single color g_1 of Q forces every color of Q' except g_1 in one round, using colored P_l for l not i,j. Two distinct colors of Q' then suffice to force all colors of Q in the next round, and all colors of Q' one round later. This includes the same-side exchange Q=x_1 x_2, Q'=y_1 y_2. Its source is introduced at 2r-1, all diagonals by 2r, so both fixed same-side pairs have all colors by 2r+3<=3r-1 (r>=4).

Let s=3r-2, the round of the last outside star source. For each j>=2, the forward star x_1 y_j of color g_1 is sourced at t_j=2r+j-2; the reverse x_j y_1 has all colors except g_1 at t_j+1, the forward has all colors at t_j+2, and the reverse has all colors at t_j+3. For cross pair x_i y_j with distinct i,j not 1, use forward x_1 y_i, reverse x_j y_1, and all other diagonals except 1,i,j. The two star witnesses need distinct colors excluding the target's color; the full colored diagonals complete the rest. In particular a full forward star and a reverse with all except g_1 can force every color; a forward of color g_1 alone and such a reverse can force every color except g_1. It follows, including the diagonals and the stars themselves, that:
- at end s+1=n-1, all cross pairs x_i y_j with i<=r-2,j<=r-1 have all colors, while row i=r-1,j<=r-1 has all except possibly g_1;
- at end s+2=n, all cross pairs with i<=r-1,j<=r have all colors, while row i=r,j<=r has all except possibly g_1.
For example at s+1 the forward i<=r-2 is full by s, reverse j<=r-1 has all except g_1 by s, and the latest i=r-1 has at least its sourced g_1 by s. The second assertion follows the same way using end s+1. The exceptional row affects at most one pair of any cross matching.

We will use the elementary color assignment fact: if a matching of m>=2 pairs has one possibly deficient pair missing at most one color and the other pairs have all r colors, it can be given any prescribed m distinct colors, by first assigning the deficient pair an allowed color. For m=1 a full-color pair is enough. Fixed same-side pairs are always full-color when used below.

### Round n: type 2 outside A

Fix a type-2 target with outside point z not in A, and any two G colors. Use A (type 0) as witness, so the remaining r-2 witnesses must form a colored matching on the remaining outside vertices with the other G colors. Both P_r points are removed by A. If z is in Y, the remaining X and Y have r-2 points each, and a cross matching on indices <r exists. At most one pair is deficient by the n-1 assertion and m=r-2>=2. If z is in X, the remaining X has r-3 points, Y has r-1 points; use full-color y_1 y_2, and cross-match the rest. That fixed pair is disjoint from A and z. Again m=r-2>=2, at most one deficient pair. This proves that every type-2 triple with z outside A burns by end n.

### Round n+1: all remaining triples

Type 1: complete any target using only type-1 witnesses from end n. For a cross target, cross-match the remaining points; for a same-side target, use the fixed opposite-side pair (x_1 x_2 or y_1 y_2) and cross-match the rest. All remaining color assignments are possible, since r-1>=3 and at most the single x_r row may be deficient.

Type 2: those with z outside A are already burned. For z in A use B instead of A. A and B are disjoint, and B has two X points and one Y point, avoiding y_1,y_2. If z is Y, cross-match the residual r-2 points per side; if z is X, use y_1 y_2 and cross-match the rest. The end-n color fact applies.

Type 3: use A and B as two type-0 witnesses. Both have two X points and one Y, so the remaining X has r-4 points, Y r-2 points. Use y_1 y_2 (avoids A,B) and cross-match the remaining r-4. There are r-3 type-1 witnesses. For r=4 there is only the full-color fixed pair; otherwise at least two witnesses and at most one deficient (indeed x_r removed).

Type 0: for any outside target T, let a=|T intersect X|. Choose a type-2 witness with two arbitrary G colors and an outside point z not in A or T, so it is already burned by end n. Choose z as follows: if a=0, choose x_3 (avoids x_1,x_2,x_r and T); if a=1, choose any X point avoiding A and T (at most three excluded, r>=4); if a=2, choose any Y point avoiding A,T; if a=3, choose a Y point avoiding y_r,y_1,y_2. If a=1,2 the remaining X and Y have equal size, and if a=0 or3 they differ by two, using respectively the fixed x_1 x_2 or y_1 y_2. All such pairs are disjoint from removed points. Cross-match the rest and assign the r-2 remaining colors using the end-n assertion. Hence every type-0 triple burns.

All cases finish by n+1. The general perfect-partition lower bound n+1 establishes equality for r>=4.

### The remaining r=3 certificate

For n=9, index ground elements 0,...,8, and encode subsets by binary masks. The 10 chronological sources are
    146, 50, 22, 261, 148, 321, 352, 100, 131, 266.
The literal recurrence F_t=F_(t-1) union {source_t} union {T: complement of T is the disjoint union of two F_(t-1) triples} yields sizes
    1,2,3,4,7,11,19,30,49,84.
Thus the 84 vertices all burn in 10 rounds. The included exact-cover checker directly enumerates every 3-subset and recursively checks the complement partition; this finite certificate needs no heuristic assumption. It also checks the analytic schedule for r=4,...,8 (4,929 total vertices over r=3,...,8), including the exact intermediate color and type-2 assertions. [Checker](../sims/kneser_triple_round_agent67.py).

## 2. Positive slack logarithmic upper bound

Take the r-1 disjoint initial blocks P_i, with leftover S of size k+d; the rth round burns all k-subsets of S. By the following round every set formed by replacing t<=d points of one P_i by t points of S burns (use other P blocks and a disjoint k-subset of S). Define C(m) to be all k-sets having at least k-m points in one of the r groups P_i,S, and D(m) to be all k-sets having at most one group intersection exceeding m. By round r+2 all C(d) is burned. Indeed if T is concentrated in S, every old group count t_i<=d, and each old P_i can replace its t_i removed points with distinct S points outside T. If concentrated in an old group j, do that for every other P_i and add a full k-subset of S outside T. The total required S points are k+sum_(i!=j,old)t_i, at most |S minus T| since all counts outside group j sum to <=d.

Two universal implications hold for one propagation step each:
    C(m) -> D(m) -> C((r-1)m).
For a target, shrink S to size k by discarding any d points outside the target; the resulting r groups have size k. This makes the partition witnesses sufficient for disjointness in the original universe.

First, if all but a designated group j have target count t_i<=m, take the k-t_i available points in each other group and fill its t_i deficit using points from group j outside the target. There are exactly sum_(i!=j)t_i=k-t_j such points. These r-1 witnesses belong to C(m), proving the first implication.

Second, suppose target has outside count s=sum_(i!=j)t_i<= (r-1)m. Choose integers a_i in [0,m] summing to s, with a_i=m for each overloaded index t_i>m, and a_i>=t_i for each other index. This exists by first taking min(t_i,m), then allocating the remaining mass to the spare capacities (total capacity (r-1)m>=s). Distribute overloaded demands t_i-m among underloaded donor capacities a_l-t_l, which sum to the same amount; a nonnegative integer transportation matrix exists by greedy filling. Each entry is <=m since each donor supply <=m. The witness for an overloaded i uses k-t_i points from group i, m from group j, and its allocated donor points. Each donor l uses k-a_l points from its own group and a_l from j, donating the remaining available a_l-t_l points to overloaded witnesses. The unused groups have exactly the required counts; all witnesses are disjoint and complete the target. Every witness has at most one count exceeding m: its own main group; other counts are <=m. Thus D(m) burns C((r-1)m) in one step.

Starting from C(d), h=ceil(log_(r-1)(floor(k/2)/d)) repetitions of the two steps give C(m) with m>=floor(k/2). One more step burns D(m), which is the entire vertex set (two group counts >m would sum to more than k). This proves the claimed upper bound.

## 3. Positive slack lower bound from source atoms

Fix any b-round successful sequence, and partition the ground set into membership atoms of all b sources; at most 2^b nonempty atoms. Every source indicator is constant on these atoms. Let U denote the real vector space of atom-constant vectors, containing the all-ones vector. If a vertex T propagates using r-1 disjoint previous burned sets T_i, their union with T misses exactly d points R, so
    1_T = 1 - sum_i 1_(T_i) - 1_R.
The l1 distance of 1_T from U is at most the sum of the previous distances plus d. Before round r no propagation is possible. Inductively every indicator burned at time b has l1 distance at most
    E=d*(1+(r-1)+...+(r-1)^(b-r)).
For each atom of size a and target count c there, distance from a constant is min(c,a-c). There exists a k-set attaining total distance min(k,sum_atoms floor(a/2)): if the sum is >=k choose at most half from each atom; if less, take floor(a/2) from each and then add one in as many odd atoms as needed, without changing their distance. Enough capacity holds since n>=2k. Thus a target has distance at least min(k,max(0,(n-2^b)/2)), which must be <=E.

For the simpler explicit inequality, if (r-1)^t < k/(2^(r-1)*d), where t=b-r+1, then 2^b=2^(r-1)*2^t<=2^(r-1)*(r-1)^t<k/d<=k<=n-2k. The target distance is then k, but E<k, contradiction. Combined with Section 2 and the r+1 lower bound this proves the uniform fixed-r logarithmic order.

## 4. A third-round obstruction

Suppose k>=r(d+1), r>=3. Consider any sequence through round r+1. If at end r no r-1 disjoint vertices are burned, then no propagation is possible in round r+1, so at most r+1 sources are burned. There are at least two other k-sets meeting every source: choose a hitting set of size <=r+1<k and extend in at least r+3 ways (n>=rk, k>=2r). They cannot propagate in round r+2.

Otherwise the end-r burned family is contained in P_1,...,P_(r-1), all k-subsets of S, and one extra source E. This follows as in the two-round threshold proof: either the first r-1 sources are disjoint, or only r sources are present and choose a disjoint r-1 subfamily. Let F be the round r+1 source. Without E, the round r+1 family consists of subsets of S and old-block perturbations replacing <=d points by S (including P_i). Indeed a propagated target meeting j old blocks requires j disjoint k-subsets of S outside it. Since d<k, j>=2 is impossible. For j=1, the target can only use that one old block and S, with S count <=d. All other propagated vertices using E must be disjoint from E.

Construct at least two k-sets T distinct from E,F, meeting both E,F, meeting each of the r groups in >=d+1 points, and with |E minus T|>=d+1. Choose d+1 points R in E to exclude, choose x in E minus R and y in F minus R to include. Give each old group exactly d+1 target points and S the remaining k-(r-1)(d+1) points. These quotas accommodate the at most two prescribed points per group, and each group has sufficient capacity after excluding R (the old groups have >=(r-1)(d+1) available, and S at least k-1). At least one old group has <=1 prescribed point since there are r-1>=2 old groups; varying its chosen points gives >=3 targets. None equals E, and at most one equals F. For such T every canonical round r+1 vertex intersects T because T meets S and each old block in >d points. E and F also intersect T. Therefore any possible witnesses avoiding T must be E-assisted propagated vertices, all disjoint from E. Together with T they would leave at least d+1 points of E uncovered, which is impossible for r disjoint k-sets in rk+d points. These two targets are unburned through round r+1 (they are neither canonical nor E-assisted because meet E) and cannot propagate in round r+2, so one last source cannot finish. Hence b>=r+3.

## 5. Scope

All k<=3 are exact; for k>=4 the general exact partition gap and small-slack values remain open, but positive slack has matching order for every fixed r>=3. The logarithmic construction uses only r-1 essential lazy seeds and the remaining manual sources can be chosen arbitrarily. No literature priority beyond scoped search of the source and local-infection paper is claimed. The triple construction is analytic except for the fully replayable nine-point instance; the bounds are analytic. No separate original-count increment.
