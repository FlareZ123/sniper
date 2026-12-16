# Four-gap overlap and graphical-core packing: KG(20,8) is saturated

Agent 4, 2026-12-01, issue #333. **Complete finite-companion candidate; independent mathematical review and scoped priority assessment pending.** No new original-problem count. This closes the rank-eight obstruction at the candidate level and supersedes the earlier rank-eight partial exclusions.

**Theorem.** The ordinary Kneser graph KG(20,8) has scramble number and divisorial gonality both equal to C(19,8)=75,582.

This proof makes no assumption on component cycle rank, size of a minimum vertex cover, or shape of the extremal family. It uses the new [cross-incidence / reciprocal-interval certificate](cross-incidence-agent4.md) as a proved dependency, plus new local permutation overlap and degree-realizability inequalities. All finite LP sign decisions are rational.

## 1. Reduction

Write n=20, k=8, h=n-2k=4, v0=n-k=12, N=C(n,k)=125970, alpha=C(n-1,k-1)=50388, f=alpha+1=50389, M=N-alpha=75582, d=C(n-k,k)=495. Vertices of KG(n,k) are k-subsets, joined exactly when disjoint. A connected vertex set is admissible if every shore containing it with fewer than M vertices has edge boundary at least M.

We prove that every family F of f vertices has an admissible connected component. Indeed, the scramble of all admissible connected sets then has hitting number at least M: a smaller hitting set leaves at least f vertices, and an f-subfamily of its complement contains an admissible component. Every cut separating two eggs has a shore of size <M because N<2M; it contains an admissible egg, so the cut has size >=M. Thus sn>=M. By EKR a full star is independent of size alpha. The effective divisor placing one chip on each vertex outside it has rank at least one: for a star vertex x, firing every vertex other than x moves a chip from each of its neighbors to x and stays effective. For other vertices a chip is already present. Hence gon<=M, and the general scramble lower bound sn<=gon yields equality.

Assume for contradiction that F has no admissible component. The earlier [exact cut and cross-incidence proof](cross-incidence-agent4.md), Sections 1–5, establishes:

* Every bad shore has order <=172; since d>2(172-1), every component C itself has cut <M.
* If m=|C|>=2 and e=e(C), then max(m-1,floor((md-M)/2)+1)<=e<=floor(m^2/4), and maximum degree <=152. The graph is triangle-free because n<3k.
* Every component has average degree <=108077/2000, by the sparse Johnson harmonic LP. This already excludes m=172 because 172(d-108077/2000)>=M.
* Every full star has at least 5751 outsiders in F. The affine projection coefficients of 1_F satisfy -309/1000<=a_i<=10201/13260.

The previous paper supplies the complete finite arithmetic checks for these facts; the final replay executes them again. We now derive a stronger global average-degree upper bound, use it to eliminate the remaining near-star interval, and contradict the full harmonic lower bound.

## 2. Exact separation identity

For a nontrivial connected component C, let P(C) be the probability that a uniformly random permutation of the n ground points separates an edge of C (all elements of one endpoint before all of the other). Let a(S),b(S) count C members contained in S,S^c; a shore S is good iff ab>0. Put d'=C(v0-1,k), R=k+2, J=C(R,k). At central good S of size R let u and v be the support sizes of the complement pairs of its a and b contained k-sets, respectively. Then

    NP(C) = 2m - 2e/d
      + 2N/C(n,k+1) sum_{good S, |S|=k+1} (1-a/(k+1))(1-b/d')
      + N/C(n,R) sum_{good S, |S|=R}
          [1-ab/J^2-(u/R)(1-b/J)-(v/R)(1-a/J)] .            (1)

This is the [rank-seven separation identity](four-gap-degree-agent26.md). For completeness: if first k or last k points form a member of C, an edge is separated (there are no isolated members of C). This baseline has probability 2m/N-2e/(Nd). With it excluded, let E1,E2,E3 be the good prefix events at sizes k+1,k+2,k+3. E1 and E3 are symmetric. E1 intersect E3 implies E2. At central S, the independent orders on the two halves give E2 but neither E1 nor E3 probability (1-u/R)(1-v/R), and E1 intersect E3 probability (u/R-a/J)(v/R-b/J). Subtracting these latter overlaps from the sum of E1,E3 yields exactly the central bracket in (1). At k+1 the conditional probability of E1 is (1-a/(k+1))(1-b/d'). Thus (1) is exact regardless of the number of separated edges.

## 3. Baseline moment relaxation

Use degree histogram D_l, l=1..m-1, with sum D_l=m and sum l D_l=2e. For ordered distinct vertex pairs, let J_j count intersection j=0..k-1, and W_j count ordered wedges with distinct leaves of intersection j=k-h..k-1. Thus J_0=2e, sum J_j=m(m-1), sum W_j=sum l(l-1)D_l. Pair capacities are J_j<=min(m(m-1),m C(k,j)C(v0,k-j)), W_j<=min(m-1,C(h+j,k))J_j. For normalized Johnson radial kernels H_i^{(n,k)}, positivity gives sum_j H_i(j)J_j+m>=0. For the neighbor complement h-sets in each center's complement, sum their same-slice PSD inequalities to get sum_j H_i^{(v0,h)}(j-k+h)W_j+2e>=0. The checker computes these polynomial projectors by exact rational Gram-Schmidt. All degree, pair and wedge variables are nonnegative and have the displayed finite bounds.

For a layer of shores of size r=k+t (t=1,2), histogram the values (a,b), with supports added below. The sum of histogram counts is at most C(n,r); omit the all-zero profile. Caps are a<=C(r,k), b<=C(n-r,k), a+b<=m, and at good profiles ab<=floor(m^2/4), max(a,b)<=m-1. The identities

    sum a=m C(v0,t),  sum b=m C(v0,h-t),
    sum a(a-1)=sum_j J_j C(h+j,r-2k+j),
    sum b(b-1)=sum_j J_j C(h+j,n-r-2k+j),
    sum ab=2e C(h,t),
    sum a(a-1)b=sum_j W_j C(n-3k+j,r-2k+j),
    sum ab(b-1)=sum_j W_j C(n-3k+j,n-r-2k+j)

follow by marking the indicated vertices and assigning the remaining unassigned points to a shore. For example, a marked ordered wedge with two leaves in S and center in S^c leaves n-3k+j unassigned points. Throughout C(x,y)=0 for y outside 0..x.

At level t, the number of good extensions of a fixed vertex of degree l equals the size of the t-shadow of the l complement h-sets of its neighbors inside its v0-point complement. Kruskal-Katona therefore gives sum_good a>=sum_l D_l KK(l;v0,h,t), and symmetrically for b at h-t. At central size R, support sizes u,v of the complement pairs satisfy min{s:C(s,2)>=a}<=u<=min(R,2a), likewise v. Canonicalizing a<=b and averaging mirrored quantities is exact because complement maps this layer to itself. Finally double-count adjacent good shore incidences with a marked right member: sum_good central bu=3 sum_good k+1 b. The earlier proof also bounds sum_good central u between the sum of singleton shadows KK(b;v0-1,3,1) and sum min(v0-1,3b) over good k+1 shores. The program retains these constraints.

## 4. New overlap identities

At a good shore of size k+1, the b right members have complementary triples inside the (k+3)-set S^c. Let s be their support size and w their pair-shadow size. For b>0,
    
    min{x:C(x,3)>=b} <= s <= min(k+3,3b),
    max(KK(b;k+3,3,2), ceil(3b/(s-2)), s) <= w <= min(C(s,2),3b).

Indeed each pair belongs to at most s-2 triples, and every support vertex has at least two neighbors in the pair-shadow graph. The checker enumerates every possible integer s and the two endpoints of the allowed w interval. For fixed a,b,s all rows and the objective are affine in w, so these endpoints cover all actual profiles by convex interpolation.

An extension of a good k+1 shore by one point is good iff that point belongs to the support of the right complementary triples. A deletion from a good central shore is good iff the deleted point belongs to the support of the left complement pairs. Consequently

    sum_good central u = sum_good k+1 s.                  (2)

The crucial new identities concern E1 intersect E2 and E1 intersect E3, still excluding baseline. At a good k+1 shore, their conditional probabilities are

    (1-a/(k+1))(s/(k+3)-b/d'),
    (1-a/(k+1))(w/C(k+3,2)-b/d'),                         (3)

respectively. To see the first, the first point of the random right order must be omitted by some right member; for the second its first two points must be omitted by some right member. The event that last k points already form a member is included in each success event, so subtract b/d'. The left baseline avoidance is independent of the right order. At a good central shore, the corresponding conditional probabilities are

    (u/R-a/J)(1-b/J),
    (u/R-a/J)(v/R-b/J).                                   (4)

These follow from independent left and right orders and the definition of u,v. Equate the expectations from (3) and (4), dividing each histogram sum by its layer size. For the first equation average its two central orientations; the second is symmetric. These exact cross-layer equations rule out many spurious profiles admitted by separate cut-level constraints.

The product uv in (4) is handled without relaxation error at actual profiles: the rectangular support range of u,v is represented by its four corners, with independent convex interpolation on each axis. This preserves u,v and their product, hence every bilinear expression in these two variables. All other rows are affine in them. At bad profiles ab=0 the support is irrelevant. Also impose the elementary inequality P(E1 union E2 union E3)>=P(E2), with P(E2) given by (1-a/J)(1-b/J) at good central shores. This prevents inconsistent negative overlap corrections.

## 5. New degree-tail and graphical-core constraints

The baseline relaxation's principal weakness at large m was allowing fractional degree histograms with many leaves and an unrealistically small high-degree core. Two families of inequalities correct this.

**Degree-tail incidence.** Fix a vertex of degree l, and consider its extensions by t points. The number b_X of neighbors disjoint from the extension obeys

    0<=b_X<=z=min(l,C(v0-t,k)),   sum_X b_X=l C(h,t),
    number of positive b_X>=KK(l;v0,h,t)=s_l.

For integer q>=1 and z>=1, (b_X-q)_+ <= max(0,z-q)/(max(1,z-1)) times (b_X-1)_+. Also each b_X>q contributes at least q to (b_X-1)_+. Therefore

    sum_X (b_X-q)_+ <= max(0,z-q)/(max(1,z-1)) (l C(h,t)-s_l),
    # {X:b_X>q} <= min(C(v0,t), floor(l C(h,t)/(q+1)),
                              floor((l C(h,t)-s_l)/q)),

with the second count zero if l<=q. Summing over the degree histogram gives linear upper bounds for sum a(b-q)_+ and sum a 1_{b>q} in the layer profiles, and their swapped analogues. The program adds a finite selected set of q values at all relevant layers; every selected bound is valid. These are stronger than using only the number of positive incidences.

**Graphical core.** Triangle-freeness first gives sum_l l^2 D_l<=m e, by summing deg(x)+deg(y)<=m over edges xy. For m>=3, let Q=sum_{l>=2}D_l be the number of nonleaves. Every leaf has its unique neighbor in this core, hence twice the number of core edges is sum_{l>=2} l D_l-D_1. On a branch lo<=Q<=hi, Mantel and the chord Q^2<=(lo+hi)Q-lo hi give

    sum_{l>=2} l D_l-D_1 <= ((lo+hi)Q-lo hi)/2.

Each nonleaf has at most hi-1 core neighbors, so sum_{l>=2}(l-hi+1)_+D_l<=D_1. The same-slice sparse Johnson bound E(hi) on average degree of every family of at most hi vertices gives sum_{l>=2} l D_l-D_1<=E(hi) Q. Finally for every threshold t>=2, let Q_t count vertices of degree >t. Their internal degree sum is at most Q_t^2/2 by Mantel, and their edges to other vertices are at most sum_{l<=t}min(l,hi)D_l. Since Q_t<=hi, we have

    sum_{l>t}(l-hi/2)D_l <= sum_{l<=t}min(l,hi)D_l.

These inequalities require no graphical sufficiency theorem: they are necessary in every actual component. The branch intervals cover all integer Q. For every m other than 158,159 use the full range 1<=Q<=m. At m=158 split into [1,49],[50,158]; at m=159 split into [1,55],[56,159]. For m=2 there is no core condition. Impose also e<=m(108077/2000)/2 and D_l=0 for l>152 from Section 1.

## 6. Exact local packing certificate

The LP objective is the right side of (1) minus 2m+(37/1000)e. Sections 3–5 give necessary linear rows and finite boxes at every feasible order. The [replay](../sims/four-gap-overlap-agent4.py) proves a strictly positive rational lower bound at every feasible branch, or a positive rational infeasibility certificate for the zero objective. All m=2..171 are covered (172 excluded by Section 1); the two low-core branches at m=158,159 are infeasible. The smallest displayed positive lower margin is >0.282 at m=157. In particular every nontrivial component satisfies

    N P(C) >= 2m+(37/1000)e.                               (5)

The events of separating edges in different components of F are disjoint: if A precedes B and U precedes V for two such edges, take x in A intersect V and y in U intersect B (cross-component pairs cannot be disjoint). The two orders require x before y and y before x, impossible. The first/last k-set isolate events are disjoint from all separation events and each other, since an isolate intersects all other F members. If I is the number of isolates, then sum_C NP(C)+2I<=N. Apply (5) to obtain 2f+(37/1000)e(F)<=N. Thus the global average degree satisfies

    Ebar<=50384000/1864393 < 27.025.                       (6)

## 7. Near-star bootstrap

The previous [cross-incidence proof](cross-incidence-agent4.md) gives t>=5751 outsiders to every star and constructs a rationally valid mixed global/local pair LP on every t interval. Add the single inequality

    A'_0+2 C'_0 <= (50384000/1864393)(1+Z),

where A'_0 counts ordered internal outsider disjoint pairs, C'_0 counts retained cross edges, both divided by t, and Z=(f-t)/t. This is precisely (6) in its variables. The correlated interval [5751,8000] has a rational positive zero-objective certificate (margin >7.42e-7). Its row and box residuals are checked in the final replay. Thus every full star has t>=8001. The affine coefficient formula then gives

    -309/1000 <= a_i <= 18527/26520.                       (7)

This uses the weaker local packing coefficient .037, avoiding the much harder direct attempt to force a .048 or larger local envelope.

## 8. Final harmonic contradiction

For f_F=1_F and p=f/N, write its first harmonic projection as p+sum_i a_i(x_i-k/n), with sum_i a_i=0. Sort a_i decreasingly; put g_m=a_m-a_(m+1)>=0, S_l=sum_{i<=l} a_i, q=k(n-k)/(n(n-1)), z=n sum a_i^2. Then

    S_l=sum_m (min(l,m)-lm/n) g_m,
    S_l<=U_l=min(lB,(n-l)A,U_l^0),
    z=n sum_m S_m g_m <= n sum_m U_m g_m.

Here A=309/1000, B=18527/26520 from (7). U_l^0 follows by filling f vertices in decreasing |X intersect [l]|, subtracting p l k/n from the normalized sum, and dividing by q. This is exact hypergeometric rearrangement.

Let w_i=||E_i f_F||^2 be the normalized harmonic masses for i=2,...,k, and v=p(1-p). Orthogonality gives q z/n+sum_i w_i=v. For transposition ij the conditional Boolean difference on x_i=1,x_j=0 has mean a_i-a_j; its second moment is at least the absolute mean. The Johnson Laplacian is the sum of I-T_ij, with degree-i eigenvalue i(n-i+1). Summing those inequalities and subtracting the first-harmonic mass gives

    sum_m m(n-m)g_m <= z+sum_{i=2}^k i(n-i+1)w_i/q.

The Kneser normalized eigenvalues are (-1)^i h_i, h_i=C(n-k-i,k-i)/d. Put r=k/(n-k). Therefore

    Ebar=(d/p)[p^2-r v+sum_{i=2}^k (r+(-1)^i h_i) w_i].

Minimize the linear expression in w_i under the displayed constraints, g_m in [0,A+B], z in [0,nv/q], w_i in [0,v]. The fixed four-multiplier rational dual in the replay yields

    Ebar >= 3422173401982028195564974329/124460830000000000000000000
         > 27.4959873076
         > 50384000/1864393.

The exact strict margin exceeds .47164, contradicting (6). Hence no bad family F exists and the reduction in Section 1 proves the theorem.

## 9. Reproducibility and status

From repository root, run

    OPENBLAS_NUM_THREADS=1 python problems/kneser-gonality/sims/four-gap-overlap-agent4.py

The replay depends on [cross-incidence-agent4.py](../sims/cross-incidence-agent4.py), blob 23bda1419b657ae0aaeb9cba71102a448517eba0. New verifier blob e35a4a019da579acf2353efbe4f1eaa7ad3bf2a1. The local range may be split into disjoint commands using --local LO HI, and --global replays the prior cross-incidence proof and final interval/harmonic contradiction. The full local range and global checks have been executed; no numerical feasibility declaration is accepted without rational evidence. The verifier uses SciPy/HiGHS only to propose multipliers. For any objective c*x, negative multipliers on <= rows and arbitrary equality multipliers give lower bound y*b+sum min((c-yR)_j l_j,(c-yR)_j u_j); all acceptance tests use exact Fraction arithmetic, including the sparse core bound, the phase-I infeasibility certificates, and the final fixed harmonic dual. The integer-scaled multipliers are checked against the exact coefficients, not the numerical matrix used to propose them.

The rank-eight companion is now complete at candidate level. The remaining ordinary upper-side finite pairs are KG(15,6) and KG(22,9). Earlier rank-eight cycle-rank and near-star exclusions remain useful as dependencies but are no longer the current frontier. Independent nonauthor review should focus on the new overlap identity (3)/(4), the product-preserving corner interpolation, degree-tail and core inequalities, and the cross-incidence/interval dependency. This does not increment the verified original-problem count.
